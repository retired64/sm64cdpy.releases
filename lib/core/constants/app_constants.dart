class AppConstants {
  AppConstants._();

  static const String dbAssetPath = 'assets/db/database_sm64coopdx.json';

  /// Current-only catalogue published by sm64cdpy on Cloudflare R2.
  ///
  /// The manifest is small and points to an immutable catalogue JSON by
  /// URL, size and SHA-256. The legacy GitHub JSON remains the fallback so
  /// this app keeps working while the R2 generation is rolled out.
  static const String currentCatalogManifestUrl =
      'https://mods-cdn.sm64cdpy.org/catalog-kotlin/v1/latest.json';
  static const String legacyCatalogRemoteUrl =
      'https://raw.githubusercontent.com/retired64/sm64cdpy.releases/main/db/database_sm64coopdx.json';
  static const String currentCatalogPolicy = 'current-mods-v1';

  static const String vipModsAssetPath = 'assets/db/vip.json';
  static const String dynosAssetPath = 'assets/db/dynos.json';
  static const String touchControlsAssetPath = 'assets/db/touch_controls.json';
  static const String ommRebirthAssetPath = 'assets/db/omm.json';
  static const String render96AssetPath = 'assets/db/render96.json';
  static const String settingsBoxKey = 'settings';
  static const String installationLibraryBoxKey = 'installation_library_v1';

  static const int pageSize = 6;
  static const int descriptionMaxLen = 200;
  static const int descriptionMaxLines = 3;
  static const int titleMaxLines = 2;

  static const String appName = 'SM64CDPY';

  // ── External URLs ────────────────────────────────────────────────────────
  static const String githubReleasesUrl =
      'https://github.com/retired64/sm64cdpy.releases/releases';
  static const String githubReleasesLatestUrl =
      'https://github.com/retired64/sm64cdpy.releases/releases/latest';
  static const String dataSourceUrl = 'https://mods.sm64coopdx.com';
  static const String officialweb = 'https://sm64coopdx.com';
  static const String appWebsiteUrl = 'https://sm64cdpy.org/';

  // ── Remote JSON URLs for extra sections ──────────────────────────────────
  static const String vipModsRemoteUrl =
      'https://raw.githubusercontent.com/retired64/sm64cdpy.releases/main/db/vip.json';
  static const String dynosRemoteUrl =
      'https://raw.githubusercontent.com/retired64/sm64cdpy.releases/main/db/dynos.json';
  static const String touchControlsRemoteUrl =
      'https://raw.githubusercontent.com/retired64/sm64cdpy.releases/main/db/touch_controls.json';
  static const String ommRebirthRemoteUrl =
      'https://raw.githubusercontent.com/retired64/sm64cdpy.releases/main/db/omm.json';

  // ── Social Links ─────────────────────────────────────────────────────────
  static const String youtubeUrl = 'https://www.youtube.com/@retired64';
  static const String discordUrl = 'https://discord.com/invite/thuhUH2WNX';
  static const String discordPort = 'https://discord.gg/TJVKHS4';
  static const String discordPortAndroid = 'https://discord.gg/ePsHjqF3Qr';
  static const String githubUrl = 'https://github.com/retired64';

  // ── Links Resource ────────────────────────────────────────────────────────
  static const String wikiUrl = 'https://github.com/ManIsCat2/sm64coopdx/wiki';
  static const String toolsAndAddonsUrl =
      'https://github.com/coop-deluxe/sm64coopdx/tree/main/docs/lua';
  static const String maniscat2Github =
      'https://github.com/ManIsCat2/sm64coopdx';

  static const String androidGameReleasesUrl =
      'https://github.com/ManIsCat2/sm64coopdx/releases';
  // ── Mod Installer ───────────────────────────────────────────────────────
  /// Clave en SharedPreferences para el estado de auto-instalación.
  static const String autoInstallModsKey = 'auto_install_mods';

  /// Orden preferido de fuentes para descargas del catálogo general.
  /// SharedPreferences es la autoridad porque también lo lee el overlay.
  static const String downloadSourcePreferenceKey =
      'download_source_preference';

  /// Clave en SharedPreferences para el set de IDs de mods favoritos (JSON).
  static const String favouritesKey = 'favourites';

  /// Clave en SharedPreferences para la URI del directorio de mods seleccionado.
  static const String modsDirectoryUriKey = 'mods_directory_uri';

  /// Clave en SharedPreferences para la URI del directorio dynos seleccionado.
  static const String dynosDirectoryUriKey = 'dynos_directory_uri';

  /// Clave en SharedPreferences para el locale forzado por el usuario
  /// (réplica del valor guardado en Hive, para que el overlay engine
  /// pueda leerlo sin inicializar Hive desde su propio isolate).
  static const String appLocaleKey = 'app_locale';
}
