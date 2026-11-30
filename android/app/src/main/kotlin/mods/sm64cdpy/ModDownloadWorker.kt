package mods.sm64cdpy

import android.app.Notification
import android.content.Context
import android.content.pm.ServiceInfo
import androidx.core.app.NotificationCompat
import androidx.work.CoroutineWorker
import androidx.work.ForegroundInfo
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import androidx.work.workDataOf
import java.io.BufferedInputStream
import java.io.File
import java.io.FileOutputStream
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest

class ModDownloadWorker(
    context: Context,
    params: WorkerParameters
) : CoroutineWorker(context, params) {

    companion object {
        const val KEY_URL = "url"
        const val KEY_FALLBACK_URLS = "fallbackUrls"
        const val KEY_MOD_NAME = "modName"
        const val KEY_DISPLAY_TITLE = "displayTitle"
        const val KEY_FILE_NAME = "fileName"
        const val KEY_INSTALL_DESTINATION = "installDestination"
        const val KEY_SHA256 = "sha256"
        const val KEY_SIZE_BYTES = "sizeBytes"
        const val DOWNLOAD_CHANNEL_ID = "mod_download_channel"
        const val PROGRESS = "progress"
        const val OUTPUT_ZIP_PATH = "zipPath"
        const val OUTPUT_SOURCE = "downloadSource"

        /** Tras esta cantidad de reintentos de WorkManager, dejamos de reintentar. */
        private const val MAX_RETRY_ATTEMPTS = 5

        /**
         * En Android 14 (API 34) es obligatorio declarar el foregroundServiceType
         * al promover un Worker a servicio en primer plano; si se omite, el
         * sistema mata el proceso con InvalidForegroundServiceTypeException.
         */
        fun buildForegroundInfo(notificationId: Int, notification: Notification): ForegroundInfo {
            return ForegroundInfo(
                notificationId,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC
            )
        }
    }

    private val notificationId: Int by lazy {
        id.hashCode() and 0x7FFFFFFF
    }

    /** Errores permanentes del cliente; 408 y 429 permanecen transitorios. */
    private class PermanentDownloadError(message: String) : IOException(message)

    override suspend fun doWork(): Result {
        // Optional only for chains restored from app versions predating the
        // installed-library identity contract.
        try {
            InstallIdentityMetadata.fromData(inputData)
        } catch (e: IllegalArgumentException) {
            return Result.failure(workDataOf("error" to (e.message ?: "Invalid install identity")))
        }
        inputData.getString(KEY_INSTALL_DESTINATION)
        val url = inputData.getString(KEY_URL) ?: return Result.failure()
        val sources = buildList {
            add(url)
            inputData.getStringArray(KEY_FALLBACK_URLS)
                .orEmpty()
                .filter { it.startsWith("https://") && it != url }
                .distinct()
                .take(1)
                .forEach(::add)
        }
        val modName = inputData.getString(KEY_DISPLAY_TITLE)
            ?: inputData.getString(KEY_MOD_NAME)
            ?: return Result.failure()
        val fileName = inputData.getString(KEY_FILE_NAME) ?: return Result.failure()
        val expectedSha256 = inputData.getString(KEY_SHA256)
            ?.trim()
            ?.lowercase()
            ?.takeIf { it.matches(Regex("[0-9a-f]{64}")) }
        val expectedSize = inputData.getLong(KEY_SIZE_BYTES, 0L).takeIf { it > 0L }

        // Cada Worker descarga en su propio directorio. Dos assets llamados
        // "mod.zip" ya no pueden truncarse mutuamente al correr en paralelo.
        val outputFile = File(
            File(applicationContext.cacheDir, "mod_downloads/${id}"),
            fileName
        )
        outputFile.parentFile?.mkdirs()

        try {
            // OJO: antes esta llamada vivía ANTES del try/catch. Si el sistema
            // rechazaba la promoción a primer plano (p.ej. Android 14 sin el
            // foregroundServiceType correcto), la excepción no tenía ninguna
            // red de seguridad y tumbaba el proceso completo. Ahora vive
            // adentro, y además ya declaramos el tipo correcto abajo.
            setForeground(
                buildForegroundInfo(notificationId, buildNotification(modName, 0, true))
            )

            var lastError: Exception? = null
            var hadTransientError = false
            var usedSource: String? = null
            var usedSourceIndex = -1
            for ((sourceIndex, source) in sources.withIndex()) {
                try {
                    downloadFile(source, outputFile, modName)
                    validateDownloadedFile(
                        outputFile,
                        fileName,
                        expectedSha256,
                        expectedSize,
                    )
                    usedSource = source
                    usedSourceIndex = sourceIndex
                    break
                } catch (error: Exception) {
                    lastError = error
                    if (error !is PermanentDownloadError) hadTransientError = true
                    outputFile.delete()
                    if (isStopped) throw error
                }
            }
            if (usedSource == null) {
                if (hadTransientError) {
                    throw IOException("All download sources failed", lastError)
                }
                throw lastError ?: IOException("No download source was available")
            }

            if (isStopped) {
                outputFile.delete()
                outputFile.parentFile?.delete()
                return Result.failure()
            }

            setProgress(workDataOf(PROGRESS to 100))

            setForeground(
                buildForegroundInfo(notificationId, buildNotification(modName, null, null))
            )

            return Result.success(
                workDataOf(
                    OUTPUT_ZIP_PATH to outputFile.absolutePath,
                    OUTPUT_SOURCE to if (usedSourceIndex == 0) "origin" else "mirror"
                )
            )
        } catch (e: Exception) {
            outputFile.delete()
            outputFile.parentFile?.delete()
            if (isStopped) return Result.failure()

            // Reintentos con techo: sin esto, un error transitorio persistente
            // (servidor caído, DNS fallando) reintenta indefinidamente en
            // background. runAttemptCount es 0-indexed la primera vez.
            val allSourcesPermanent = e is PermanentDownloadError
            return if (allSourcesPermanent || runAttemptCount + 1 >= MAX_RETRY_ATTEMPTS) {
                val message = if (allSourcesPermanent) {
                    "Download failed: ${e.message}"
                } else {
                    "Download failed after $MAX_RETRY_ATTEMPTS attempts: ${e.message}"
                }
                Result.failure(
                    workDataOf(
                        "error" to message
                    )
                )
            } else {
                Result.retry()
            }
        }
    }

    private suspend fun downloadFile(urlStr: String, outputFile: File, modName: String) {
        var connection: HttpURLConnection? = null
        var inputStream: BufferedInputStream? = null
        var outputStream: FileOutputStream? = null
        var lastUpdateTime = 0L

        try {
            val url = URL(urlStr)
            var httpConn = url.openConnection() as HttpURLConnection
            httpConn.instanceFollowRedirects = false
            httpConn.connectTimeout = 15000
            httpConn.readTimeout = 30000
            httpConn.setRequestProperty("Accept-Encoding", "identity")

            var redirectsLeft = 5
            while (redirectsLeft > 0 && httpConn.responseCode in 300..399) {
                val redirectUrl = httpConn.getHeaderField("Location")
                httpConn.disconnect()
                if (redirectUrl == null) break
                httpConn = URL(redirectUrl).openConnection() as HttpURLConnection
                httpConn.instanceFollowRedirects = false
                httpConn.connectTimeout = 15000
                httpConn.readTimeout = 30000
                httpConn.setRequestProperty("Accept-Encoding", "identity")
                httpConn.connect()
                redirectsLeft--
            }
            connection = httpConn

            val responseCode = httpConn.responseCode
            if (responseCode in 400..499 && responseCode != 408 && responseCode != 429) {
                // 404/403/410, etc: el asset no existe o no es accesible.
                // 408 y 429 sí pueden recuperarse y conservan el retry acotado.
                // Reintentar no cambia el resultado — falla permanente.
                throw PermanentDownloadError("Server returned HTTP $responseCode for $urlStr")
            }
            if (responseCode !in 200..299) {
                throw IOException("Server returned HTTP $responseCode for $urlStr")
            }

            val contentLength = httpConn.contentLength
            val total = if (contentLength > 0) contentLength else -1
            var downloaded = 0L

            inputStream = BufferedInputStream(httpConn.inputStream)
            outputStream = FileOutputStream(outputFile)

            val buffer = ByteArray(8192)
            var bytesRead: Int

            while (inputStream.read(buffer).also { bytesRead = it } != -1) {
                if (isStopped) {
                    return
                }

                outputStream.write(buffer, 0, bytesRead)
                downloaded += bytesRead

                val now = System.currentTimeMillis()
                if (now - lastUpdateTime >= 500) {
                    lastUpdateTime = now

                    if (total > 0) {
                        val pct = (downloaded * 100 / total).toInt()
                        setProgress(workDataOf(PROGRESS to pct))
                        setForeground(
                            buildForegroundInfo(notificationId, buildNotification(modName, pct, null))
                        )
                    }
                }
            }

            outputStream.flush()

            // El servidor puede cerrar la conexión antes de tiempo (proxy,
            // timeout de red, etc.) sin que read() lance excepción — solo
            // devuelve -1 antes de lo esperado. Sin esta validación, un
            // ZIP truncado pasa como "descarga exitosa" y falla recién en
            // el ModInstallWorker con un mensaje confuso.
            if (total > 0 && downloaded != total.toLong()) {
                throw IOException(
                    "Truncated download: got $downloaded of $total bytes"
                )
            }
        } finally {
            inputStream?.close()
            outputStream?.close()
            connection?.disconnect()
        }
    }

    /** Cheap format check so an HTML/error page can fall through to R2. */
    private fun validateDownloadedFile(
        file: File,
        fileName: String,
        expectedSha256: String?,
        expectedSize: Long?,
    ) {
        if (!file.isFile || file.length() <= 0L) {
            throw PermanentDownloadError("The server returned an empty file")
        }
        if (expectedSha256 != null &&
            expectedSize != null &&
            file.length() != expectedSize
        ) {
            throw PermanentDownloadError(
                "Downloaded size ${file.length()} does not match $expectedSize"
            )
        }
        if (expectedSha256 != null &&
            sha256(file) != expectedSha256
        ) {
            throw PermanentDownloadError(
                "Downloaded SHA-256 does not match the catalogue"
            )
        }
        val extension = fileName.substringAfterLast('.', "").lowercase()
        val header = file.inputStream().use { stream ->
            ByteArray(8).also { buffer -> stream.read(buffer) }
        }
        val valid = when (extension) {
            "zip" -> header[0] == 0x50.toByte() && header[1] == 0x4B.toByte()
            "7z" -> header.sliceArray(0..5).contentEquals(
                byteArrayOf(0x37, 0x7A, 0xBC.toByte(), 0xAF.toByte(), 0x27, 0x1C)
            )
            "rar" -> header.sliceArray(0..3).contentEquals(
                byteArrayOf(0x52, 0x61, 0x72, 0x21)
            )
            "lua", "luac" -> {
                val prefix = header.toString(Charsets.US_ASCII).trimStart().lowercase()
                !prefix.startsWith("<html") && !prefix.startsWith("<!doctyp")
            }
            else -> true
        }
        if (!valid) {
            throw PermanentDownloadError("The server returned invalid .$extension content")
        }
    }

    private fun sha256(file: File): String {
        val digest = MessageDigest.getInstance("SHA-256")
        file.inputStream().use { stream ->
            val buffer = ByteArray(64 * 1024)
            while (true) {
                val read = stream.read(buffer)
                if (read < 0) break
                digest.update(buffer, 0, read)
            }
        }
        return digest.digest().joinToString("") { "%02x".format(it.toInt() and 0xff) }
    }

    override suspend fun getForegroundInfo(): ForegroundInfo {
        return buildForegroundInfo(notificationId, buildNotification(null, 0, true))
    }

    private fun buildNotification(
        modName: String?,
        progressPct: Int?,
        indeterminate: Boolean?
    ): Notification {
        val ctx = AppLanguage.context(applicationContext)
        val title = ctx.getString(R.string.notification_downloading_mod)
        val text = if (modName != null && progressPct != null) {
            ctx.getString(R.string.notification_downloading_progress, modName, progressPct)
        } else if (modName != null) {
            modName
        } else {
            ctx.getString(R.string.notification_preparing_download)
        }

        val isIndeterminate = indeterminate ?: (progressPct == null)

        val cancelIntent = WorkManager.getInstance(applicationContext)
            .createCancelPendingIntent(id)

        return NotificationCompat.Builder(applicationContext, DOWNLOAD_CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_sm64cdpy)
            .setContentTitle(title)
            .setContentText(text)
            .setOngoing(true)
            .setProgress(100, progressPct ?: 0, isIndeterminate)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setForegroundServiceBehavior(NotificationCompat.FOREGROUND_SERVICE_IMMEDIATE)
            .addAction(android.R.drawable.ic_delete, ctx.getString(R.string.notification_cancel), cancelIntent)
            .build()
    }
}
