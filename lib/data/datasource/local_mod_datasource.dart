import 'package:flutter/foundation.dart';

import '../../core/constants/app_constants.dart';
import '../../services/current_catalog_remote.dart';
import '../models/mod_model.dart';
import 'remote_json_datasource.dart';

class LocalModDatasource {
  final RemoteJsonDatasource<ModModel> _impl = RemoteJsonDatasource<ModModel>(
    remoteUrl: AppConstants.legacyCatalogRemoteUrl,
    remoteBodyLoader: CurrentCatalogRemote.fetch,
    assetPath: AppConstants.dbAssetPath,
    localFileName: 'database_sm64coopdx.json',
    jsonKey: 'mods',
    fromJson: (id, json) => ModModel.fromJson(id, json),
    parseJson: listOrMapJsonParser,
    getFetchInfo: flexibleFetchInfo,
    minimumRelativeItemCount: 0.75,
    validateJson: _validateModDatabase,
  );

  Future<List<ModModel>> getAll() => _impl.getAll();
  Future<FetchResult> fetchRemote() => _impl.fetchRemote();
  Future<bool> hasLocalDb() => _impl.hasLocalDb();
  Future<void> deleteLocalDb() => _impl.deleteLocalDb();
  void invalidateCache() => _impl.invalidateCache();
}

void _validateModDatabase(Map<String, dynamic> decoded) {
  final schemaVersion = (decoded['schema_version'] as num?)?.toInt() ?? 1;
  final selectionPolicy = decoded['selection_policy']?.toString();
  final currentV1 = selectionPolicy == AppConstants.currentCatalogPolicy;
  if (selectionPolicy != null && selectionPolicy.isNotEmpty && !currentV1) {
    throw const FormatException('Unsupported catalogue policy');
  }
  if (schemaVersion >= 2 && decoded['catalog_status'] != 'complete') {
    throw const FormatException('Catalog generation is incomplete');
  }
  if ((schemaVersion >= 2 || currentV1) &&
      !_catalogIdPattern.hasMatch(decoded['catalog_id']?.toString() ?? '')) {
    throw const FormatException('Invalid catalog identity');
  }
  if (currentV1 && schemaVersion != 1) {
    throw const FormatException('Unsupported current catalogue schema');
  }
  final translationMetadata = decoded['translation_metadata'];
  if (translationMetadata != null) {
    if (translationMetadata is! Map ||
        translationMetadata['source_language'] != 'en' ||
        translationMetadata['target_locales'] is! List ||
        (translationMetadata['target_locales'] as List).any(
          (locale) => locale is! String || locale.trim().isEmpty,
        )) {
      throw const FormatException('Invalid translation metadata');
    }
  }
  final mods = decoded['mods'];
  if (mods is! List && mods is! Map<String, dynamic>) {
    throw const FormatException('mods must be a list or object');
  }
  final values = mods is List ? mods : mods.values.toList(growable: false);
  final declaredCount = decoded['mod_count'];
  if (currentV1 &&
      (declaredCount is! num || declaredCount.toInt() != values.length)) {
    throw const FormatException('Invalid mod count');
  }
  final ids = <String>{};
  for (final value in values) {
    if (value is! Map) throw const FormatException('Invalid mod entry');
    final id = (value['id'] ?? value['slug'] ?? '').toString().trim();
    final name = (value['name'] ?? value['title'] ?? '').toString().trim();
    if (id.isEmpty || name.isEmpty || !ids.add(id)) {
      throw const FormatException('Missing or duplicate mod identity');
    }
    final translations = value['description_translations'];
    if (translations != null && translations is! Map) {
      throw const FormatException('description_translations must be an object');
    }
    if (translations is Map &&
        translations.entries.any(
          (entry) =>
              entry.key is! String ||
              (entry.key as String).trim().isEmpty ||
              entry.value is! String,
        )) {
      throw const FormatException('Invalid description translation');
    }
    final descriptionHash = value['description_source_hash'];
    if (descriptionHash != null &&
        !RegExp(r'^sha256:[0-9a-f]{64}$')
            .hasMatch(descriptionHash.toString())) {
      throw const FormatException('Invalid description source identity');
    }
    final versions = value['versions'];
    if (versions != null && versions is! List) {
      throw const FormatException('versions must be a list');
    }
    if (currentV1 && (versions is! List || versions.length != 1)) {
      throw const FormatException(
        'Current catalogues require exactly one version per mod',
      );
    }
    final versionIds = <String>{};
    for (final version in versions as List? ?? const <dynamic>[]) {
      if (version is! Map) throw const FormatException('Invalid version');
      final versionId = version['version_id']?.toString().trim() ?? '';
      if ((currentV1 || schemaVersion >= 2) &&
          (versionId.isEmpty || !versionIds.add(versionId))) {
        throw const FormatException('Missing or duplicate version identity');
      }
      final files = version['files'];
      if (files != null && files is! List) {
        throw const FormatException('files must be a list');
      }
      if (version['resolved'] == true && (files is! List || files.isEmpty)) {
        throw const FormatException('Resolved version has no files');
      }
      if (currentV1 && (files is! List || files.isEmpty)) {
        throw const FormatException('Current version has no files');
      }
      final fileIds = <String>{};
      var explicitRecommended = 0;
      var hasSemanticMetadata = false;
      for (final file in files as List? ?? const <dynamic>[]) {
        if (file is! Map) {
          throw const FormatException('Invalid downloadable file');
        }
        final fileUrl = _fileDownloadUrl(file);
        if (fileUrl.isEmpty) {
          throw const FormatException('Invalid downloadable file');
        }
        final fileId = file['file_id']?.toString().trim() ?? '';
        if ((currentV1 || schemaVersion >= 2) &&
            (fileId.isEmpty || !fileIds.add(fileId))) {
          throw const FormatException('Missing or duplicate file identity');
        }
        if (currentV1) {
          _validateCurrentFile(file, fileUrl);
        }
        final role = file['role'];
        final recommended = file['recommended'];
        final requiresPrimary = file['requires_primary'];
        if (role != null || recommended != null || requiresPrimary != null) {
          hasSemanticMetadata = true;
          if (!const <String>{
                'primary',
                'lite',
                'api',
                'textures',
                'voices',
                'optional',
              }.contains(role) ||
              recommended is! bool ||
              requiresPrimary is! bool ||
              (file['display_name']?.toString().trim().isEmpty ?? true)) {
            throw const FormatException('Invalid artifact metadata');
          }
          if (recommended) explicitRecommended++;
          if ((recommended && (role != 'primary' || requiresPrimary)) ||
              (!recommended && role == 'primary')) {
            throw const FormatException('Invalid primary artifact metadata');
          }
          if (file['version_consistency'] == 'mismatch') {
            throw const FormatException('Cross-version artifact rejected');
          }
        }
      }
      if (hasSemanticMetadata && explicitRecommended != 1) {
        throw const FormatException(
          'Resolved artifacts require exactly one recommended file',
        );
      }
    }
  }
}

final RegExp _catalogIdPattern = RegExp(r'^sha256:[0-9a-f]{64}$');
final RegExp _sha256Pattern = RegExp(r'^[0-9a-f]{64}$');

String _fileDownloadUrl(Map file) {
  final value = file['download_url'] ?? file['url'];
  return value?.toString().trim() ?? '';
}

void _validateCurrentFile(Map file, String fileUrl) {
  final uri = Uri.tryParse(fileUrl);
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.host != 'mods-cdn.sm64cdpy.org' ||
      (uri.hasPort && uri.port != 443) ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      !uri.path.startsWith('/mods/') ||
      !uri.path.contains('/current-v1-')) {
    throw const FormatException(
      'Current artefacts must use the managed R2 location',
    );
  }
  final size = file['size_bytes'];
  if (size is! num || size <= 0 || size.toInt() != size) {
    throw const FormatException('Invalid current artefact size');
  }
  final hash = file['sha256']?.toString().trim().toLowerCase() ?? '';
  if (!_sha256Pattern.hasMatch(hash)) {
    throw const FormatException('Invalid current artefact hash');
  }
}

/// Internal hook used by tests; production validates through the datasource.
@visibleForTesting
void validateModDatabaseForTesting(Map<String, dynamic> decoded) {
  _validateModDatabase(decoded);
}
