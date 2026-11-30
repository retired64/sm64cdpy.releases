package mods.sm64cdpy

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.documentfile.provider.DocumentFile
import androidx.lifecycle.Observer
import androidx.work.Constraints
import androidx.work.ExistingWorkPolicy
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.OutOfQuotaPolicy
import androidx.work.WorkInfo
import androidx.work.WorkManager
import androidx.work.workDataOf
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import java.io.*
import java.util.UUID
import kotlin.concurrent.thread
import kotlinx.coroutines.runBlocking

/**
 * Plugin nativo para gestionar la carpeta de mods mediante Storage Access Framework (SAF).
 *
 * Flujo:
 *  1. Usuario va a Settings  "Seleccionar carpeta de mods"
 *  2. Se abre el explorador de archivos del sistema (ACTION_OPEN_DOCUMENT_TREE)
 *  3. El usuario selecciona la carpeta destino (ej: /storage/emulated/0/...)
 *  4. La URI se persiste con takePersistableUriPermission
 *  5. Futuras descargas se instalan automáticamente en esa carpeta
 *
 * Background install (WorkManager):
 *  - installModBackground(): encola un OneTimeWorkRequest con ModInstallWorker
 *  - El worker ejecuta la extracción con foreground service y notificación
 *  - El progreso se reporta via EventChannel "mod_install_events"
 */
class ModInstallerPlugin : FlutterPlugin, MethodCallHandler, ActivityAware {

    companion object {
        const val CHANNEL = "mods.sm64cdpy/mod_installer"
        const val EVENT_CHANNEL = "mods.sm64cdpy/mod_install_events"
        const val PREF_NAME = "mod_installer_prefs"
        const val KEY_TREE_URI = "tree_uri"
        const val KEY_DYNOS_TREE_URI = "dynos_tree_uri"
        const val KEY_TREE_PERMISSION_REVOKED = "tree_permission_revoked"
        const val KEY_DYNOS_TREE_PERMISSION_REVOKED = "dynos_tree_permission_revoked"
        const val REQUEST_CODE_TREE = 9001
        const val REQUEST_CODE_DYNOS_TREE = 9003
        const val REQUEST_CODE_NOTIFICATION_PERMISSION = 9002
        const val UNIQUE_WORK_PREFIX = "mod_install_"
    }

    private lateinit var channel: MethodChannel
    private lateinit var applicationContext: Context
    private var eventChannel: EventChannel? = null
    private val eventSinks = mutableListOf<EventChannel.EventSink>()
    private var activity: Activity? = null
    private var pendingModPickerResult: Result? = null
    private var pendingDynosPickerResult: Result? = null
    private var pendingPermissionResult: Result? = null
    private var pendingGamePickerResult: Result? = null
    private var pendingGamePickerKind = "connection"

    // WorkManager may emit null when REPLACE prunes the previous row for the
    // same unique work. The observer type must therefore be nullable; a
    // non-null Kotlin lambda crashes before its own null check can execute.
    private val workObservers = mutableMapOf<UUID, Observer<WorkInfo?>>()

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, CHANNEL)
        channel.setMethodCallHandler(this)

        eventChannel = EventChannel(binding.binaryMessenger, EVENT_CHANNEL)
        eventChannel!!.setStreamHandler(object : EventChannel.StreamHandler {
            override fun onListen(args: Any?, sink: EventChannel.EventSink) {
                eventSinks.add(sink)
            }

            override fun onCancel(args: Any?) {
                // onCancel does not provide the sink — dead sinks are
                // pruned during sendEvent() when they throw on success()
            }
        })
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
        pendingGamePickerResult?.error("access", "access", null)
        pendingGamePickerResult = null
        eventChannel?.setStreamHandler(null)
        eventChannel = null
        eventSinks.clear()
        cleanupObservers()
    }

    // ── ActivityAware ───────────────────────────────────────────────────────

    private var pendingStoragePermission: Result? = null
    private val storagePermissionRequest = 7301

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
        binding.addActivityResultListener { requestCode, resultCode, data ->
            if (requestCode == REQUEST_CODE_TREE) {
                handleTreeResult(resultCode, data)
                true
            } else if (requestCode == 9004) {
                handleGamePicker(resultCode, data)
                true
            } else if (requestCode == REQUEST_CODE_DYNOS_TREE) {
                handleDynosTreeResult(resultCode, data)
                true
            } else {
                false
            }
        }
        binding.addRequestPermissionsResultListener { requestCode, _, grantResults ->
            if (requestCode == REQUEST_CODE_NOTIFICATION_PERMISSION) {
                val result = pendingPermissionResult ?: return@addRequestPermissionsResultListener false
                pendingPermissionResult = null
                val granted = grantResults.isNotEmpty() &&
                        grantResults[0] == PackageManager.PERMISSION_GRANTED
                result.success(granted)
                return@addRequestPermissionsResultListener true
            }
            if (requestCode == storagePermissionRequest) {
                pendingStoragePermission?.success(SafZipExtractor.hasAllFilesAccess(applicationContext))
                pendingStoragePermission = null
                return@addRequestPermissionsResultListener true
            }
            false
        }
    }

    override fun onDetachedFromActivity() {
        pendingStoragePermission?.error("NO_ACTIVITY", "Activity detached", null)
        pendingStoragePermission = null
        pendingGamePickerResult?.error("access", "access", null)
        pendingGamePickerResult = null
        cleanupObservers()
        activity = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        onAttachedToActivity(binding)
    }

    override fun onDetachedFromActivityForConfigChanges() {
        // El engine y el plugin sobreviven a la rotación. Los observers son
        // observeForever y no dependen de la Activity vieja; eliminarlos aquí
        // cortaría el EventChannel hasta el siguiente reinicio/reconcile.
        activity = null
    }

    // ── MethodCallHandler ───────────────────────────────────────────────────

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "selectGameUserFolder" -> selectGameUserFolder(result, "activation")
            "connectGameFolder" -> selectGameUserFolder(result)
            "getGameFolder" -> gameTask(result) { GameFolderStore.snapshot(applicationContext) }
            "disconnectGameFolder" -> gameTask(result) { GameFolderStore.disconnect(applicationContext); GameFolderStore.snapshot(applicationContext) }
            "dismissGameFolderGuide" -> gameTask(result) { getPrefs().edit().putBoolean("game_setup_dismissed", true).commit(); GameFolderStore.snapshot(applicationContext) }
            "getGameModActivation" -> gameTask(result) { GameModActivationStore.snapshot(applicationContext) }
            "setGameModActivation" -> gameTask(result) {
                GameModActivationStore.set(applicationContext,
                    call.argument<String>("name") ?: error("invalid"),
                    call.argument<Boolean>("enabled") ?: error("invalid"),
                    call.argument<String>("kind") ?: "lua")
            }
            "clearGameUserFolder" -> gameTask(result) {
                GameModActivationStore.clear(applicationContext)
                GameModActivationStore.snapshot(applicationContext)
            }
            "restoreGameModConfig" -> gameTask(result) { GameModActivationStore.restore(applicationContext) }
            "getGameSave" -> gameTask(result) { GameSaveStore.snapshot(applicationContext) }
            "changeGameSave" -> gameTask(result) { GameSaveStore.mutate(applicationContext, call.arguments as? Map<*, *> ?: error("invalid")) }
            "getCachedPlayerProfile" -> gameTask(result) { PlayerProfileCache.read(applicationContext) }
            "getPlayerPalettes" -> gameTask(result) { GameModActivationStore.playerPalettes(applicationContext) }
            "getPlayerProfile" -> gameTask(result) { GameModActivationStore.playerSnapshot(applicationContext, includePalettes = false) }
            "restorePlayerConfig" -> gameTask(result) {
                GameModActivationStore.restore(applicationContext)
                GameModActivationStore.playerSnapshot(applicationContext)
            }
            "applyPlayerProfile" -> gameTask(result) {
                val colors = call.argument<List<Number>>("colors")?.map { it.toInt() } ?: error("invalid")
                GameModActivationStore.applyPlayer(
                    applicationContext,
                    call.argument<String>("name") ?: error("invalid"),
                    call.argument<Int>("model") ?: error("invalid"),
                    colors,
                    call.argument<String>("revision") ?: error("invalid"),
                )
            }
            "savePlayerPalette" -> gameTask(result) {
                val colors = call.argument<List<Number>>("colors")?.map { it.toInt() } ?: error("invalid")
                GameModActivationStore.savePlayerPalette(
                    applicationContext,
                    call.argument<String>("name") ?: error("invalid"),
                    colors,
                    call.argument<Boolean>("overwrite") ?: false,
                )
            }
            "deletePlayerPalette" -> gameTask(result) {
                GameModActivationStore.deletePlayerPalette(
                    applicationContext,
                    call.argument<String>("id") ?: error("invalid"),
                )
            }
            "openDirectoryPicker" -> selectGameUserFolder(result, "mods")
            "getSavedDirectoryUri" -> getSavedDirectoryUri(result)
            "installMod" -> installMod(call, result)
            "installModToDynosFolder" -> installModToDynosFolder(call, result)
            "installModBackground" -> installModBackground(call, result)
            "downloadAndInstallMod" -> downloadAndInstallMod(call, result)
            "cancelModOperation" -> cancelModOperation(call, result)
            "reconcileBackgroundOperations" -> reconcileBackgroundOperations(call, result)
            "getInstallationLibrary" -> getInstallationLibrary(result)
            "discoverInstallationLibrary" -> discoverInstallationLibrary(call, result)
            "verifyInstallationLibrary" -> verifyInstallationLibrary(call, result)
            "clearInstallationHistory" -> clearInstallationHistory(result)
            "forgetInstallationContent" -> forgetInstallationContent(call, result)
            "removeInstallationHistoryEvent" -> removeInstallationHistoryEvent(call, result)
            "isDirectorySelected" -> isDirectorySelected(result)
            "clearDirectorySelection" -> disconnectFolders(result)
            "hasAllFilesAccess" -> result.success(SafZipExtractor.hasAllFilesAccess(applicationContext))
            "supportsAllFilesAccess" -> result.success(Build.VERSION.SDK_INT != 29)
            "requestAllFilesAccess" -> requestAllFilesAccess(result)
            "hasNotificationPermission" -> hasNotificationPermission(result)
            "requestNotificationPermission" -> requestNotificationPermission(result)
            "shouldShowNotificationRationale" -> shouldShowNotificationRationale(result)
            "copyFileToModsFolder" -> copyFileToModsFolder(call, result)
            "openDynosPicker" -> selectGameUserFolder(result, "dynos")
            "getSavedDynosUri" -> getSavedDynosUri(result)
            "isDynosDirectorySelected" -> isDynosDirectorySelected(result)
            "copyFileToDynosFolder" -> copyFileToDynosFolder(call, result)
            "clearDynosSelection" -> disconnectFolders(result)
            else -> result.notImplemented()
        }
    }

    private fun disconnectFolders(result: Result) {
        thread(name = "game-folder-disconnect") {
            try {
                GameFolderStore.disconnect(applicationContext)
                Handler(Looper.getMainLooper()).post { result.success(true) }
            } catch (error: Exception) {
                Handler(Looper.getMainLooper()).post { result.error(if (error.message == "installing") "installing" else "access", "access", null) }
            }
        }
    }

    private fun gameTask(result: Result, action: () -> Map<String, Any?>) {
        thread(name = "game-mod-configuration") {
            try {
                val value = action()
                Handler(Looper.getMainLooper()).post { result.success(value) }
            } catch (error: Exception) {
                val code = error.message?.takeIf { it in setOf("access", "missing", "folder", "mismatch", "limit", "format", "invalid", "header", "active_header", "conflict", "write", "verify", "installing", "size", "exists") } ?: "access"
                Handler(Looper.getMainLooper()).post { result.error(code, code, null) }
            }
        }
    }

    private fun selectGameUserFolder(result: Result, kind: String = "connection") {
        val owner = activity
        if (owner == null || pendingGamePickerResult != null) {
            result.error("access", "access", null)
            return
        }
        pendingGamePickerResult = result
        pendingGamePickerKind = kind
        try {
            owner.startActivityForResult(Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or Intent.FLAG_GRANT_PREFIX_URI_PERMISSION)
            }, 9004)
        } catch (_: Exception) {
            pendingGamePickerResult = null
            result.error("access", "access", null)
        }
    }

    private fun handleGamePicker(resultCode: Int, data: Intent?) {
        val result = pendingGamePickerResult ?: return
        pendingGamePickerResult = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) { result.success(null); return }
        val flags = data?.flags ?: 0
        val kind = pendingGamePickerKind
        thread(name = "game-folder-connect") {
            try {
                GameFolderStore.connect(applicationContext, uri, flags)
                val value: Any? = when (kind) {
                    "mods" -> applicationContext.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE).getString(KEY_TREE_URI, null)
                    "dynos" -> applicationContext.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE).getString(KEY_DYNOS_TREE_URI, null)
                    "activation" -> GameModActivationStore.snapshot(applicationContext)
                    else -> GameFolderStore.snapshot(applicationContext)
                }
                Handler(Looper.getMainLooper()).post { result.success(value) }
            } catch (error: Exception) {
                val code = error.message?.takeIf { it in setOf("folder", "installing") } ?: "access"
                Handler(Looper.getMainLooper()).post { result.error(code, code, null) }
            }
        }
    }

    // ── Métodos expuestos ──────────────────────────────────────────────────

    private fun getInstallationLibrary(result: Result) {
        try {
            result.success(readInstallationLibrarySnapshot())
        } catch (error: Exception) {
            result.error("LIBRARY_READ_ERROR", error.message, null)
        }
    }

    private fun discoverInstallationLibrary(call: MethodCall, result: Result) {
        val force = call.argument<Boolean>("force") == true
        thread(name = "installation-library-discovery") {
            try {
                val discovery = InstallationDiscoveryScanner.scan(applicationContext, force)
                val receipts = InstallationReceiptStore.readSnapshot(applicationContext)
                val snapshot = InstallationDiscoveryScanner.attachToSnapshot(receipts, discovery)
                Handler(Looper.getMainLooper()).post { result.success(snapshot) }
            } catch (error: Exception) {
                Handler(Looper.getMainLooper()).post {
                    result.error("LIBRARY_DISCOVERY_ERROR", error.message, null)
                }
            }
        }
    }

    private fun readInstallationLibrarySnapshot(): Map<String, Any?> =
        InstallationReceiptStore.readSnapshot(applicationContext).filterKeys { it != "ownershipReceipts" }

    private fun clearInstallationHistory(result: Result) {
        try {
            InstallationReceiptStore.clearHistory(applicationContext)
            result.success(true)
        } catch (error: Exception) {
            result.error("LIBRARY_CLEAR_ERROR", error.message, null)
        }
    }

    private fun forgetInstallationContent(call: MethodCall, result: Result) {
        val contentKey = call.argument<String>("contentKey")
        if (contentKey.isNullOrBlank()) {
            result.error("LIBRARY_FORGET_ERROR", "Missing contentKey", null)
            return
        }
        try {
            result.success(InstallationReceiptStore.forgetContent(applicationContext, contentKey))
        } catch (error: Exception) {
            result.error("LIBRARY_FORGET_ERROR", error.message, null)
        }
    }

    private fun removeInstallationHistoryEvent(call: MethodCall, result: Result) {
        val workerId = call.argument<String>("installWorkerId")
        if (workerId.isNullOrBlank()) {
            result.error("LIBRARY_HISTORY_REMOVE_ERROR", "Missing installWorkerId", null)
            return
        }
        try {
            result.success(
                InstallationReceiptStore.removeHistoryEvent(applicationContext, workerId)
            )
        } catch (error: Exception) {
            result.error("LIBRARY_HISTORY_REMOVE_ERROR", error.message, null)
        }
    }

    private fun verifyInstallationLibrary(call: MethodCall, result: Result) {
        val requestedKeys = call.argument<List<String>>("artifactKeys")?.toSet()
        thread(name = "installation-library-verifier") {
            try {
                val snapshot = InstallationReceiptStore.readSnapshot(applicationContext)
                @Suppress("UNCHECKED_CAST")
                val receipts = snapshot["receipts"] as? List<Map<String, Any?>> ?: emptyList()
                val verification = InstallationSafVerifier.verify(
                    applicationContext,
                    receipts,
                    requestedKeys
                )
                Handler(Looper.getMainLooper()).post { result.success(verification) }
            } catch (error: Exception) {
                Handler(Looper.getMainLooper()).post {
                    result.error("LIBRARY_VERIFY_ERROR", error.message, null)
                }
            }
        }
    }

    /**
     * Abre el picker de directorios del sistema (ACTION_OPEN_DOCUMENT_TREE).
     */
    private fun openDirectoryPicker(result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        pendingModPickerResult = result

        try {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                addFlags(
                    Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PREFIX_URI_PERMISSION
                )
            }
            act.startActivityForResult(intent, REQUEST_CODE_TREE)
        } catch (e: Exception) {
            pendingModPickerResult = null
            result.error("PICKER_ERROR", "Failed to open directory picker: ${e.message}", null)
        }
    }

    /**
     * Devuelve la URI del directorio guardado, o null si nunca se seleccionó.
     */
    private fun getSavedDirectoryUri(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_TREE_URI, null)
        if (uriString != null) {
            val uri = Uri.parse(uriString)
            if (isTreeAccessible(uri)) {
                result.success(uriString)
            } else {
                markTreePermissionRevoked(prefs, "mods")
                result.success(null)
            }
        } else {
            result.success(null)
        }
    }

    /**
     * Verifica si ya hay un directorio seleccionado.
     */
    private fun isDirectorySelected(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_TREE_URI, null)
        if (uriString != null) {
            val uri = Uri.parse(uriString)
            result.success(isTreeAccessible(uri))
        } else {
            result.success(false)
        }
    }

    /**
     * Limpia la selección de directorio (revoca permisos).
     */
    private fun clearDirectorySelection(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_TREE_URI, null)
        if (uriString != null) {
            try {
                val uri = Uri.parse(uriString)
                val flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or
                        Intent.FLAG_GRANT_WRITE_URI_PERMISSION
                activity?.contentResolver?.releasePersistableUriPermission(uri, flags)
            } catch (_: Exception) { }
        }
        prefs.edit()
            .remove(KEY_TREE_URI)
            .remove(KEY_TREE_PERMISSION_REVOKED)
            .apply()
        result.success(true)
    }

    /**
     * Checks if POST_NOTIFICATIONS permission is granted.
     * Always returns true on Android < 13.
     */
    private fun requestAllFilesAccess(result: Result) {
        val owner = activity ?: run { result.error("NO_ACTIVITY", "Activity unavailable", null); return }
        if (SafZipExtractor.hasAllFilesAccess(owner)) { result.success(true); return }
        // Scoped Android 10 stays on SAF; do not request an ineffective legacy grant.
        if (Build.VERSION.SDK_INT == 29) { result.success(false); return }
        if (pendingStoragePermission != null) { result.error("BUSY", "Permission request pending", null); return }
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                val intent = Intent(android.provider.Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                    Uri.parse("package:${owner.packageName}"))
                try { owner.startActivity(intent) } catch (_: android.content.ActivityNotFoundException) {
                    owner.startActivity(Intent(android.provider.Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
                }
                // Opening Settings does not mean permission has been granted.
                result.success(false)
            } else {
                pendingStoragePermission = result
                ActivityCompat.requestPermissions(owner, arrayOf(Manifest.permission.WRITE_EXTERNAL_STORAGE), storagePermissionRequest)
            }
        } catch (error: Exception) {
            pendingStoragePermission = null
            result.error("SETTINGS_ERROR", "Could not open storage permission settings", null)
        }
    }

    private fun hasNotificationPermission(result: Result) {
        val act = activity
        if (act == null) {
            result.success(false)
            return
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            result.success(true)
            return
        }
        val granted = ContextCompat.checkSelfPermission(
            act, Manifest.permission.POST_NOTIFICATIONS
        ) == PackageManager.PERMISSION_GRANTED
        result.success(granted)
    }

    /**
     * Checks if we should show a rationale explaining why notifications are needed.
     */
    private fun shouldShowNotificationRationale(result: Result) {
        val act = activity
        if (act == null) {
            result.success(false)
            return
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            result.success(false)
            return
        }
        val showRationale = ActivityCompat.shouldShowRequestPermissionRationale(
            act, Manifest.permission.POST_NOTIFICATIONS
        )
        result.success(showRationale)
    }

    /**
     * Requests POST_NOTIFICATIONS permission via system dialog.
     * On Android < 13, returns true immediately (no dialog needed).
     */
    private fun requestNotificationPermission(result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            result.success(true)
            return
        }
        pendingPermissionResult = result
        ActivityCompat.requestPermissions(
            act,
            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
            REQUEST_CODE_NOTIFICATION_PERMISSION
        )
    }

    /**
     * Copies a local file into the SAF mods folder tree.
     * Used when auto-install is OFF — just place the ZIP in the mods folder
     * without extracting it, so the user can manage it manually later.
     */
    private fun copyFileToModsFolder(call: MethodCall, result: Result) = copyLooseFile(call, result, false)

    private fun copyLooseFile(call: MethodCall, result: Result, dynos: Boolean) {
        val sourcePath = call.argument<String>("sourcePath")
        val name = call.argument<String>("targetName")
        val uri = getPrefs().getString(if (dynos) KEY_DYNOS_TREE_URI else KEY_TREE_URI, null)
        if (sourcePath == null || name == null || uri == null) {
            result.error("INVALID_ARGS", "Select the destination folder first", null); return
        }
        thread(name = "manual-mod-copy") {
            synchronized(InstallationSafAccessCoordinator.lock) {
                val journal = SafZipExtractor.WriteJournal()
                var root: DocumentFile? = null
                try {
                    root = GameFolderAccess.resolve(applicationContext, Uri.parse(uri))
                        ?: throw SecurityException("Selected folder unavailable")
                    val source = File(sourcePath)
                    require(source.isFile) { "Source file missing" }
                    checkNotNull(SafZipExtractor.copyFileToTree(source, root, applicationContext, journal, name))
                    InstallationDiscoveryScanner.invalidate(applicationContext)
                    source.delete()
                    Handler(Looper.getMainLooper()).post { result.success(true) }
                } catch (error: Exception) {
                    root?.let { journal.rollback(it) }
                    InstallationDiscoveryScanner.invalidate(applicationContext)
                    Handler(Looper.getMainLooper()).post { result.error("COPY_ERROR", error.message, null) }
                }
            }
        }
    }

    /**
     * Instala un mod: descomprime un ZIP en un subdirectorio dentro del árbol SAF.
     * (Método original — ejecución sincrónica en hilo nativo.)
     */
    private fun installMod(call: MethodCall, result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        val prefs = getPrefs()
        val treeUriString = prefs.getString(KEY_TREE_URI, null)
        if (treeUriString == null) {
            result.error("NO_DIRECTORY", "No mods directory selected. Please select one in Settings first.", null)
            return
        }

        val treeUri = Uri.parse(treeUriString)
        if (!isTreeAccessible(treeUri)) {
            markTreePermissionRevoked(prefs, "mods")
            result.error(
                "DIR_NOT_ACCESSIBLE",
                "The selected directory is no longer accessible. Please select it again in Settings.",
                null
            )
            return
        }

        val zipPath = call.argument<String>("zipPath")
        val modName = call.argument<String>("modName")

        if (zipPath == null || modName == null) {
            result.error("INVALID_ARGS", "zipPath and modName are required", null)
            return
        }

        val zipFile = java.io.File(zipPath)
        if (!zipFile.exists()) {
            result.error("FILE_NOT_FOUND", "ZIP file not found at: $zipPath", null)
            return
        }

        Thread {
            synchronized(InstallationSafAccessCoordinator.lock) {
            val journal = SafZipExtractor.WriteJournal()
            var rollbackRoot: DocumentFile? = null
            try {
                val treeDoc = GameFolderAccess.resolve(act, treeUri)
                if (treeDoc == null) {
                    act.runOnUiThread {
                        result.error("TREE_ERROR", "Could not access the selected directory tree.", null)
                    }
                    return@Thread
                }

                rollbackRoot = treeDoc
                val manifest = runBlocking {
                    if (SafZipExtractor.isSevenZipFile(zipFile))
                        SafZipExtractor.extractSevenZToTree(zipFile, treeDoc, act, journal = journal)
                    else SafZipExtractor.extractZipToTree(zipFile, treeDoc, act, journal)
                }
                check(manifest.fileCount > 0) { "No files extracted" }
                InstallationDiscoveryScanner.invalidate(applicationContext)
                val topDir = SafZipExtractor.detectTopLevelDir(zipFile)
                val displayDir = topDir ?: modName
                zipFile.delete()

                act.runOnUiThread {
                    result.success(mapOf(
                        "success" to true,
                        "targetDir" to displayDir,
                        "fileCount" to manifest.fileCount
                    ))
                }
            } catch (e: Exception) {
                rollbackRoot?.let { journal.rollback(it) }
                InstallationDiscoveryScanner.invalidate(applicationContext)
                act.runOnUiThread {
                    result.error("INSTALL_ERROR", e.message ?: "Unknown error during installation", null)
                }
            }
            }
        }.start()
    }

    /**
     * Instala un mod (extrae el ZIP) directamente en la carpeta DynOS
     * seleccionada por el usuario. Clon de installMod() pero leyendo
     * KEY_DYNOS_TREE_URI en vez de KEY_TREE_URI.
     */
    private fun installModToDynosFolder(call: MethodCall, result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        val prefs = getPrefs()
        val treeUriString = prefs.getString(KEY_DYNOS_TREE_URI, null)
        if (treeUriString == null) {
            result.error("NO_DIRECTORY", "No DynOS directory selected. Please select one in Settings first.", null)
            return
        }

        val treeUri = Uri.parse(treeUriString)
        if (!isTreeAccessible(treeUri)) {
            markTreePermissionRevoked(prefs, "dynos")
            result.error(
                "DIR_NOT_ACCESSIBLE",
                "The selected DynOS directory is no longer accessible. Please select it again in Settings.",
                null
            )
            return
        }

        val zipPath = call.argument<String>("zipPath")
        val modName = call.argument<String>("modName")

        if (zipPath == null || modName == null) {
            result.error("INVALID_ARGS", "zipPath and modName are required", null)
            return
        }

        val zipFile = java.io.File(zipPath)
        if (!zipFile.exists()) {
            result.error("FILE_NOT_FOUND", "ZIP file not found at: $zipPath", null)
            return
        }

        Thread {
            synchronized(InstallationSafAccessCoordinator.lock) {
            val journal = SafZipExtractor.WriteJournal()
            var rollbackRoot: DocumentFile? = null
            try {
                val treeDoc = GameFolderAccess.resolve(act, treeUri)
                if (treeDoc == null) {
                    act.runOnUiThread {
                        result.error("TREE_ERROR", "Could not access the selected DynOS directory tree.", null)
                    }
                    return@Thread
                }

                rollbackRoot = treeDoc
                val manifest = runBlocking {
                    if (SafZipExtractor.isSevenZipFile(zipFile))
                        SafZipExtractor.extractSevenZToTree(zipFile, treeDoc, act, journal = journal)
                    else SafZipExtractor.extractZipToTree(zipFile, treeDoc, act, journal)
                }
                check(manifest.fileCount > 0) { "No files extracted" }
                InstallationDiscoveryScanner.invalidate(applicationContext)
                val topDir = SafZipExtractor.detectTopLevelDir(zipFile)
                val displayDir = topDir ?: modName
                zipFile.delete()

                act.runOnUiThread {
                    result.success(mapOf(
                        "success" to true,
                        "targetDir" to displayDir,
                        "fileCount" to manifest.fileCount
                    ))
                }
            } catch (e: Exception) {
                rollbackRoot?.let { journal.rollback(it) }
                InstallationDiscoveryScanner.invalidate(applicationContext)
                act.runOnUiThread {
                    result.error("INSTALL_ERROR", e.message ?: "Unknown error during installation", null)
                }
            }
            }
        }.start()
    }

    /**
     * Instalación en segundo plano via WorkManager (NO BLOQUEA la UI).
     *
     * Encola un OneTimeWorkRequest con ModInstallWorker que ejecuta la extracción
     * con foreground service + notificación. El progreso se reporta via EventChannel.
     *
     * Retorna inmediatamente el workId (UUID string).
     */
    private fun installModBackground(call: MethodCall, result: Result) {
        synchronized(InstallationSafAccessCoordinator.selectionLock) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        val prefs = getPrefs()
        val treeUriString = prefs.getString(KEY_TREE_URI, null)
        if (treeUriString == null) {
            result.error("NO_DIRECTORY", "No mods directory selected. Please select one in Settings first.", null)
            return
        }

        val treeUri = Uri.parse(treeUriString)
        if (!isTreeAccessible(treeUri)) {
            markTreePermissionRevoked(prefs, "mods")
            result.error(
                "DIR_NOT_ACCESSIBLE",
                "The selected directory is no longer accessible. Please select it again in Settings.",
                null
            )
            return
        }

        val zipPath = call.argument<String>("zipPath")
        val modName = call.argument<String>("modName")

        if (zipPath == null || modName == null) {
            result.error("INVALID_ARGS", "zipPath and modName are required", null)
            return
        }

        val zipFile = java.io.File(zipPath)
        if (!zipFile.exists()) {
            result.error("FILE_NOT_FOUND", "ZIP file not found at: $zipPath", null)
            return
        }

        val workName = UNIQUE_WORK_PREFIX + modName

        val inputData = workDataOf(
            ModInstallWorker.KEY_ZIP_PATH to zipPath,
            ModInstallWorker.KEY_MOD_NAME to modName,
            ModInstallWorker.KEY_TREE_URI to treeUriString
        )

        val request = OneTimeWorkRequestBuilder<ModInstallWorker>()
            .setInputData(inputData)
            .setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)
            .addTag(workName)
            .build()

        val workId = request.id

        val observer = Observer<WorkInfo?> { workInfo ->
            if (workInfo != null) {
                val eventData = mutableMapOf<String, Any?>(
                    "workId" to workId.toString(),
                    "modName" to modName,
                    "state" to workInfo.state.name
                )

                val progress = workInfo.progress
                eventData["current"] = progress.getInt(
                    ModInstallWorker.PROGRESS_CURRENT, 0
                )
                eventData["total"] = progress.getInt(
                    ModInstallWorker.PROGRESS_TOTAL, 0
                )

                if (workInfo.state == WorkInfo.State.SUCCEEDED) {
                    val output = workInfo.outputData
                    eventData["type"] = "completed"
                    eventData["fileCount"] = output.getInt(
                        ModInstallWorker.OUTPUT_FILE_COUNT, 0
                    )
                    eventData["targetDir"] = output.getString(
                        ModInstallWorker.OUTPUT_TARGET_DIR
                    ) ?: modName
                } else if (workInfo.state == WorkInfo.State.FAILED) {
                    eventData["type"] = "error"
                    eventData["error"] = workInfo.outputData.getString("error")
                        ?: "Installation failed"
                } else if (workInfo.state == WorkInfo.State.RUNNING) {
                    eventData["type"] = "progress"
                } else {
                    eventData["type"] = "pending"
                }

                sendEvent(eventData)

                if (workInfo.state.isFinished) {
                    val obs = workObservers.remove(workId)
                    if (obs != null) {
                        WorkManager.getInstance(act)
                            .getWorkInfoByIdLiveData(workId)
                            .removeObserver(obs)
                    }
                }
            }
        }

        workObservers[workId] = observer
        WorkManager.getInstance(act)
            .getWorkInfoByIdLiveData(workId)
            .observeForever(observer)

        WorkManager.getInstance(act).enqueue(request)

        result.success(workId.toString())
        }
    }

    /**
     * Descarga e instalación en cadena via WorkManager.
     *
     * Encadena ModDownloadWorker → ModInstallWorker.
     * El ZIP descargado se pasa como input al worker de instalación.
     * Ambos workers muestran foreground notifications con cancel button.
     *
     * Retorna inmediatamente un mapa con downloadWorkId e installWorkId.
     */
    private fun downloadAndInstallMod(call: MethodCall, result: Result) {
        synchronized(InstallationSafAccessCoordinator.selectionLock) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        val prefs = getPrefs()
        val destination = call.argument<String>("installDestination") ?: "mods"
        val treeUriPrefKey = if (destination == "dynos") KEY_DYNOS_TREE_URI else KEY_TREE_URI
        val destLabel = if (destination == "dynos") "DynOS" else "mods"

        val treeUriString = prefs.getString(treeUriPrefKey, null)
        if (treeUriString == null) {
            result.error("NO_DIRECTORY", "No $destLabel directory selected. Please select one in Settings first.", null)
            return
        }

        val treeUri = Uri.parse(treeUriString)
        if (!isTreeAccessible(treeUri)) {
            prefs.edit().remove(treeUriPrefKey).apply()
            result.error(
                "DIR_NOT_ACCESSIBLE",
                "The selected $destLabel directory is no longer accessible. Please select it again in Settings.",
                null
            )
            return
        }

        val url = call.argument<String>("url")
        val fallbackUrls = call.argument<List<String>>("fallbackUrls")
            .orEmpty()
            .map { it.trim() }
            .filter { it.startsWith("https://") && it != url }
            .distinct()
            .take(1)
        val requestedModName = call.argument<String>("modName")
        val displayTitle = call.argument<String>("displayTitle") ?: requestedModName
        val notificationTitle = call.argument<String>("notificationTitle") ?: displayTitle
        val fileName = call.argument<String>("fileName")
        val expectedSha256 = call.argument<String>("sha256")
            ?.trim()
            ?.lowercase()
            ?.takeIf { it.matches(Regex("[0-9a-f]{64}")) }
        val expectedSize = call.argument<Number>("sizeBytes")
            ?.toLong()
            ?.takeIf { it > 0L }

        if (url == null || requestedModName == null || fileName == null) {
            result.error("INVALID_ARGS", "url, modName and fileName are required", null)
            return
        }

        val identityMetadata = try {
            InstallIdentityMetadata.fromMap(call.arguments as? Map<*, *> ?: emptyMap<Any?, Any?>())
        } catch (e: IllegalArgumentException) {
            result.error("INVALID_IDENTITY", e.message, null)
            return
        }
        val modName = identityMetadata?.operationKey ?: requestedModName
        if (identityMetadata != null && requestedModName != modName) {
            result.error("INVALID_IDENTITY", "modName must match operationKey", null)
            return
        }

        val chainName = "mod_chain_$modName"

        val downloadRequest = OneTimeWorkRequestBuilder<ModDownloadWorker>()
            .setInputData(workDataOf(
                ModDownloadWorker.KEY_URL to url,
                ModDownloadWorker.KEY_FALLBACK_URLS to fallbackUrls.toTypedArray(),
                ModDownloadWorker.KEY_MOD_NAME to modName,
                ModDownloadWorker.KEY_DISPLAY_TITLE to displayTitle,
                ModDownloadWorker.KEY_FILE_NAME to fileName,
                ModDownloadWorker.KEY_INSTALL_DESTINATION to destination,
                *buildList<Pair<String, Any?>> {
                    if (expectedSha256 != null) {
                        add(ModDownloadWorker.KEY_SHA256 to expectedSha256)
                    }
                    if (expectedSize != null) {
                        add(ModDownloadWorker.KEY_SIZE_BYTES to expectedSize)
                    }
                }.toTypedArray(),
                *(identityMetadata?.toWorkDataPairs() ?: emptyArray())
            ))
            // Antes no había Constraints: sin internet, el Worker arrancaba
            // igual, fallaba al conectar, y consumía uno de sus reintentos
            // limitados en vano. Con esto, WorkManager directamente espera
            // a que haya red antes de arrancar — no gasta reintentos en
            // fallos que sabemos de antemano que van a ocurrir.
            .setConstraints(
                Constraints.Builder()
                    .setRequiredNetworkType(NetworkType.CONNECTED)
                    .build()
            )
            .setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)
            .addTag("mod_dl_$modName")
            .addTag(chainName)
            .build()

        val installRequest = OneTimeWorkRequestBuilder<ModInstallWorker>()
            .setInputData(workDataOf(
                ModInstallWorker.KEY_MOD_NAME to modName,
                ModInstallWorker.KEY_DISPLAY_TITLE to displayTitle,
                ModInstallWorker.KEY_NOTIFICATION_TITLE to notificationTitle,
                ModInstallWorker.KEY_TREE_URI to treeUriString,
                ModInstallWorker.KEY_INSTALL_DESTINATION to destination,
                *(identityMetadata?.toWorkDataPairs() ?: emptyArray())
            ))
            .setExpedited(OutOfQuotaPolicy.RUN_AS_NON_EXPEDITED_WORK_REQUEST)
            .addTag("mod_install_$modName")
            .addTag(chainName)
            .build()

        val downloadId = downloadRequest.id
        val installId = installRequest.id

        val dlObserver = Observer<WorkInfo?> { workInfo ->
            if (workInfo != null) {
                val eventData = mutableMapOf<String, Any?>(
                    "workId" to downloadId.toString(),
                    "modName" to modName,
                    "phase" to "downloading",
                    "state" to workInfo.state.name
                )
                identityMetadata?.addToEvent(eventData)
                eventData["displayTitle"] = displayTitle
                eventData["installDestination"] = destination

                val progress = workInfo.progress
                eventData["progress"] = progress.getInt(ModDownloadWorker.PROGRESS, 0)

                if (workInfo.state == WorkInfo.State.SUCCEEDED) {
                    eventData["type"] = "download_completed"
                    eventData["downloadSource"] = workInfo.outputData.getString(
                        ModDownloadWorker.OUTPUT_SOURCE
                    ) ?: "origin"
                } else if (workInfo.state == WorkInfo.State.FAILED) {
                    eventData["type"] = "error"
                    eventData["error"] = workInfo.outputData.getString("error")
                        ?: "Download failed"
                } else if (workInfo.state == WorkInfo.State.CANCELLED) {
                    eventData["type"] = "cancelled"
                } else if (workInfo.state == WorkInfo.State.RUNNING) {
                    eventData["type"] = "download_progress"
                } else {
                    eventData["type"] = "pending"
                }

                sendEvent(eventData)

                if (workInfo.state.isFinished) {
                    val obs = workObservers.remove(downloadId)
                    if (obs != null) {
                        WorkManager.getInstance(act)
                            .getWorkInfoByIdLiveData(downloadId)
                            .removeObserver(obs)
                    }
                }
            }
        }

        val instObserver = Observer<WorkInfo?> { workInfo ->
            if (workInfo != null) {
                val eventData = mutableMapOf<String, Any?>(
                    "workId" to installId.toString(),
                    "modName" to modName,
                    "phase" to "installing",
                    "state" to workInfo.state.name
                )
                identityMetadata?.addToEvent(eventData)
                eventData["displayTitle"] = displayTitle
                eventData["installDestination"] = destination

                val progress = workInfo.progress
                eventData["current"] = progress.getInt(
                    ModInstallWorker.PROGRESS_CURRENT, 0
                )
                eventData["total"] = progress.getInt(
                    ModInstallWorker.PROGRESS_TOTAL, 0
                )

                if (workInfo.state == WorkInfo.State.SUCCEEDED) {
                    val output = workInfo.outputData
                    eventData["type"] = "install_completed"
                    eventData["fileCount"] = output.getInt(
                        ModInstallWorker.OUTPUT_FILE_COUNT, 0
                    )
                    eventData["targetDir"] = output.getString(
                        ModInstallWorker.OUTPUT_TARGET_DIR
                    ) ?: modName
                } else if (workInfo.state == WorkInfo.State.FAILED) {
                    eventData["type"] = "error"
                    eventData["error"] =
                        workInfo.outputData.getString("error")
                            ?: "Installation failed"
                } else if (workInfo.state == WorkInfo.State.CANCELLED) {
                    eventData["type"] = "cancelled"
                } else if (workInfo.state == WorkInfo.State.RUNNING) {
                    eventData["type"] = "install_progress"
                } else {
                    eventData["type"] = "pending"
                }

                sendEvent(eventData)

                if (workInfo.state.isFinished) {
                    val obs = workObservers.remove(installId)
                    if (obs != null) {
                        WorkManager.getInstance(act)
                            .getWorkInfoByIdLiveData(installId)
                            .removeObserver(obs)
                    }
                }
            }
        }

        workObservers[downloadId] = dlObserver
        workObservers[installId] = instObserver

        WorkManager.getInstance(act)
            .getWorkInfoByIdLiveData(downloadId)
            .observeForever(dlObserver)

        WorkManager.getInstance(act)
            .getWorkInfoByIdLiveData(installId)
            .observeForever(instObserver)

        // beginUniqueWork + REPLACE: si el usuario dispara la instalación del
        // mismo mod dos veces (doble tap, o un flujo de "actualizar" mientras
        // la instalación anterior seguía corriendo), la cadena vieja se
        // cancela y arranca una limpia — en vez de dos cadenas escribiendo
        // en paralelo sobre la misma carpeta SAF, que es una receta para
        // archivos a medio escribir o corrupción silenciosa.
        WorkManager.getInstance(act)
            .beginUniqueWork(chainName, ExistingWorkPolicy.REPLACE, downloadRequest)
            .then(installRequest)
            .enqueue()

        result.success(mapOf(
            "downloadWorkId" to downloadId.toString(),
            "installWorkId" to installId.toString()
        ))
        }
    }

    /**
     * Cancela todas las operaciones asociadas a un mod por nombre.
     */
    private fun cancelModOperation(call: MethodCall, result: Result) {
        val modName = call.argument<String>("modName")
        if (modName == null) {
            result.error("INVALID_ARGS", "modName is required", null)
            return
        }

        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        val wm = WorkManager.getInstance(act)
        thread(name = "cancel-mod-$modName") {
            try {
                // Operation.result solo termina cuando WorkManager confirma que
                // la cancelación fue escrita en su base de datos. Flutter ya no
                // anuncia "cancelado" por el mero hecho de enviar la orden.
                wm.cancelAllWorkByTag("mod_dl_$modName").result.get()
                wm.cancelAllWorkByTag("mod_install_$modName").result.get()
                wm.cancelAllWorkByTag("mod_chain_$modName").result.get()
                act.runOnUiThread { result.success(true) }
            } catch (e: Exception) {
                act.runOnUiThread {
                    result.error("CANCEL_FAILED", e.message ?: "Cancellation failed", null)
                }
            }
        }
    }

    /**
     * Reconstruye el puente EventChannel <-> WorkManager después de recrear
     * el engine. SharedPreferences de Flutter conserva la identidad y los dos
     * UUID; WorkManager sigue siendo la autoridad sobre el estado real.
     */
    private data class ReconciledOperation(
        val id: UUID,
        val modName: String,
        val phase: String,
        val identity: InstallIdentityMetadata?,
        val displayTitle: String?,
        val destination: String?
    )

    private fun reconcileBackgroundOperations(call: MethodCall, result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }
        val operations = call.argument<List<Map<String, Any?>>>("operations") ?: emptyList()
        val wm = WorkManager.getInstance(act)

        thread(name = "reconcile-mod-workers") {
            try {
                val snapshots = mutableListOf<Map<String, Any?>>()
                val observed = mutableListOf<ReconciledOperation>()

                for (operation in operations) {
                    val modName = operation["modName"] as? String ?: continue
                    val identity = try {
                        InstallIdentityMetadata.fromMap(operation)
                    } catch (e: IllegalArgumentException) {
                        Log.w("ModInstall", "Ignoring invalid reconciled identity", e)
                        null
                    }
                    val displayTitle = operation["displayTitle"] as? String
                    val destination = operation["installDestination"] as? String
                    for (phase in listOf("downloading", "installing")) {
                        val idValue = operation[
                            if (phase == "downloading") "downloadWorkId" else "installWorkId"
                        ] as? String
                            ?: continue
                        val id = try { UUID.fromString(idValue) } catch (_: Exception) { continue }
                        val info = wm.getWorkInfoById(id).get() ?: continue
                        snapshots.add(workInfoSnapshot(id, info))
                        if (!info.state.isFinished) {
                            observed.add(
                                ReconciledOperation(
                                    id,
                                    modName,
                                    phase,
                                    identity,
                                    displayTitle,
                                    destination
                                )
                            )
                        }
                    }
                }

                act.runOnUiThread {
                    for (operation in observed) {
                        observeReconciledWork(
                            wm,
                            operation.id,
                            operation.modName,
                            operation.phase,
                            operation.identity,
                            operation.displayTitle,
                            operation.destination
                        )
                    }
                    result.success(snapshots)
                }
            } catch (e: Exception) {
                act.runOnUiThread {
                    result.error("RECONCILE_FAILED", e.message ?: "Reconciliation failed", null)
                }
            }
        }
    }

    private fun workInfoSnapshot(id: UUID, info: WorkInfo): Map<String, Any?> {
        return mapOf(
            "workId" to id.toString(),
            "state" to info.state.name,
            "progress" to info.progress.getInt(ModDownloadWorker.PROGRESS, 0),
            "current" to info.progress.getInt(ModInstallWorker.PROGRESS_CURRENT, 0),
            "total" to info.progress.getInt(ModInstallWorker.PROGRESS_TOTAL, 0),
            "fileCount" to info.outputData.getInt(ModInstallWorker.OUTPUT_FILE_COUNT, 0),
            "targetDir" to info.outputData.getString(ModInstallWorker.OUTPUT_TARGET_DIR),
            "error" to info.outputData.getString("error")
        )
    }

    private fun observeReconciledWork(
        wm: WorkManager,
        workId: UUID,
        modName: String,
        phase: String,
        identity: InstallIdentityMetadata?,
        displayTitle: String?,
        destination: String?
    ) {
        if (workObservers.containsKey(workId)) return
        val observer = Observer<WorkInfo?> { info ->
            if (info == null) return@Observer
            val eventData = mutableMapOf<String, Any?>(
                "workId" to workId.toString(),
                "modName" to modName,
                "phase" to phase,
                "state" to info.state.name
            )
            identity?.addToEvent(eventData)
            displayTitle?.let { eventData["displayTitle"] = it }
            destination?.let { eventData["installDestination"] = it }
            if (phase == "downloading") {
                eventData["progress"] = info.progress.getInt(ModDownloadWorker.PROGRESS, 0)
                eventData["type"] = when (info.state) {
                    WorkInfo.State.SUCCEEDED -> "download_completed"
                    WorkInfo.State.FAILED -> "error"
                    WorkInfo.State.CANCELLED -> "cancelled"
                    WorkInfo.State.RUNNING -> "download_progress"
                    else -> "pending"
                }
                if (info.state == WorkInfo.State.FAILED) {
                    eventData["error"] = info.outputData.getString("error") ?: "Download failed"
                }
            } else {
                eventData["current"] = info.progress.getInt(ModInstallWorker.PROGRESS_CURRENT, 0)
                eventData["total"] = info.progress.getInt(ModInstallWorker.PROGRESS_TOTAL, 0)
                eventData["type"] = when (info.state) {
                    WorkInfo.State.SUCCEEDED -> "install_completed"
                    WorkInfo.State.FAILED -> "error"
                    WorkInfo.State.CANCELLED -> "cancelled"
                    WorkInfo.State.RUNNING -> "install_progress"
                    else -> "pending"
                }
                if (info.state == WorkInfo.State.SUCCEEDED) {
                    eventData["fileCount"] = info.outputData.getInt(ModInstallWorker.OUTPUT_FILE_COUNT, 0)
                    eventData["targetDir"] = info.outputData.getString(ModInstallWorker.OUTPUT_TARGET_DIR) ?: modName
                } else if (info.state == WorkInfo.State.FAILED) {
                    eventData["error"] = info.outputData.getString("error") ?: "Installation failed"
                }
            }
            sendEvent(eventData)
            if (info.state.isFinished) {
                workObservers.remove(workId)?.let {
                    wm.getWorkInfoByIdLiveData(workId).removeObserver(it)
                }
            }
        }
        workObservers[workId] = observer
        wm.getWorkInfoByIdLiveData(workId).observeForever(observer)
    }

    // ── Métodos DynOS ───────────────────────────────────────────────────────

    /**
     * Abre el picker de directorios del sistema para la carpeta de dynos.
     */
    private fun openDynosPicker(result: Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity not available", null)
            return
        }

        pendingDynosPickerResult = result

        try {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
                addFlags(
                    Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION or
                    Intent.FLAG_GRANT_PREFIX_URI_PERMISSION
                )
            }
            act.startActivityForResult(intent, REQUEST_CODE_DYNOS_TREE)
        } catch (e: Exception) {
            pendingDynosPickerResult = null
            result.error("PICKER_ERROR", "Failed to open DynOS directory picker: ${e.message}", null)
        }
    }

    /**
     * Devuelve la URI del directorio dynos guardado, o null.
     */
    private fun getSavedDynosUri(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_DYNOS_TREE_URI, null)
        if (uriString != null) {
            val uri = Uri.parse(uriString)
            if (isTreeAccessible(uri)) {
                result.success(uriString)
            } else {
                markTreePermissionRevoked(prefs, "dynos")
                result.success(null)
            }
        } else {
            result.success(null)
        }
    }

    /**
     * Verifica si ya hay un directorio dynos seleccionado.
     */
    private fun isDynosDirectorySelected(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_DYNOS_TREE_URI, null)
        if (uriString != null) {
            val uri = Uri.parse(uriString)
            result.success(isTreeAccessible(uri))
        } else {
            result.success(false)
        }
    }

    /**
     * Copia un archivo local al directorio SAF de dynos.
     */
    private fun copyFileToDynosFolder(call: MethodCall, result: Result) = copyLooseFile(call, result, true)

    /**
     * Limpia la selección de directorio dynos (revoca permisos).
     */
    private fun clearDynosSelection(result: Result) {
        val prefs = getPrefs()
        val uriString = prefs.getString(KEY_DYNOS_TREE_URI, null)
        if (uriString != null) {
            try {
                val uri = Uri.parse(uriString)
                val flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or
                        Intent.FLAG_GRANT_WRITE_URI_PERMISSION
                activity?.contentResolver?.releasePersistableUriPermission(uri, flags)
            } catch (_: Exception) { }
        }
        prefs.edit()
            .remove(KEY_DYNOS_TREE_URI)
            .remove(KEY_DYNOS_TREE_PERMISSION_REVOKED)
            .apply()
        result.success(true)
    }

    /**
     * Procesa el resultado del picker de directorios dynos.
     */
    private fun handleDynosTreeResult(resultCode: Int, data: Intent?) {
        val result = pendingDynosPickerResult ?: return
        pendingDynosPickerResult = null

        if (resultCode != Activity.RESULT_OK || data?.data == null) {
            result.success(null)
            return
        }

        val treeUri = data.data!!

        try {
            val takeFlags = Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            activity?.contentResolver?.takePersistableUriPermission(treeUri, takeFlags)

            getPrefs().edit()
                .putString(KEY_DYNOS_TREE_URI, treeUri.toString())
                .remove(KEY_DYNOS_TREE_PERMISSION_REVOKED)
                .apply()

            result.success(treeUri.toString())
        } catch (e: Exception) {
            result.error("PERSIST_ERROR", "Failed to persist DynOS directory permission: ${e.message}", null)
        }
    }

    // ── EventChannel helper ────────────────────────────────────────────────

    private fun sendEvent(data: Map<String, Any?>) {
        val dead = mutableListOf<EventChannel.EventSink>()
        for (sink in eventSinks) {
            try {
                sink.success(data)
            } catch (_: Exception) {
                dead.add(sink)
            }
        }
        eventSinks.removeAll(dead)
    }

    private fun cleanupObservers() {
        val wm = activity?.let { WorkManager.getInstance(it) } ?: return
        for ((workId, observer) in workObservers) {
            try {
                wm.getWorkInfoByIdLiveData(workId).removeObserver(observer)
            } catch (_: Exception) { }
        }
        workObservers.clear()
    }

    // ── Internals ───────────────────────────────────────────────────────────

    private fun getPrefs(): SharedPreferences {
        return applicationContext.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
    }

    private fun markTreePermissionRevoked(prefs: SharedPreferences, destination: String) {
        val (uriKey, markerKey) = if (destination == "dynos") {
            KEY_DYNOS_TREE_URI to KEY_DYNOS_TREE_PERMISSION_REVOKED
        } else {
            KEY_TREE_URI to KEY_TREE_PERMISSION_REVOKED
        }
        prefs.edit().remove(uriKey).putBoolean(markerKey, true).apply()
    }

    /**
     * Procesa el resultado del picker de directorios.
     */
    private fun handleTreeResult(resultCode: Int, data: Intent?) {
        val result = pendingModPickerResult ?: return
        pendingModPickerResult = null

        if (resultCode != Activity.RESULT_OK || data?.data == null) {
            result.success(null)
            return
        }

        val treeUri = data.data!!

        try {
            val takeFlags = Intent.FLAG_GRANT_READ_URI_PERMISSION or
                    Intent.FLAG_GRANT_WRITE_URI_PERMISSION
            activity?.contentResolver?.takePersistableUriPermission(treeUri, takeFlags)

            getPrefs().edit()
                .putString(KEY_TREE_URI, treeUri.toString())
                .remove(KEY_TREE_PERMISSION_REVOKED)
                .apply()

            val doc = GameFolderAccess.resolve(activity!!, treeUri)
            val displayName = doc?.name ?: treeUri.lastPathSegment ?: "Unknown"

            result.success(treeUri.toString())
        } catch (e: Exception) {
            result.error("PERSIST_ERROR", "Failed to persist directory permission: ${e.message}", null)
        }
    }

    /**
     * Verifica si el árbol en [treeUri] sigue siendo accesible.
     */
    private fun isTreeAccessible(treeUri: Uri): Boolean {
        return try {
            val doc = GameFolderAccess.resolve(applicationContext, treeUri)
            doc != null && doc.name != "user" && doc.exists() && doc.canWrite() && GameFolderAccess.hasGrant(applicationContext, treeUri, write = true)
        } catch (_: Exception) {
            false
        }
    }

}
