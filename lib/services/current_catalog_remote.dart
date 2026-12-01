import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import '../core/constants/app_constants.dart';
import 'catalog_fetch_exception.dart';

/// Resolves the current-only catalogue published by sm64cdpy on R2.
///
/// The public contract is:
///
///   metadata/catalog-kotlin/v1/latest.json      (small manifest)
///   metadata/catalog-kotlin/v1/releases/<sha>/catalog.json (immutable)
///
/// The manifest is not a catalogue: it carries the URL, size and SHA-256 of
/// the immutable JSON resource. This loader verifies those bytes before the
/// generic JSON datasource is allowed to parse and persist them.
///
/// When the R2 generation has not been deployed yet (or is temporarily
/// unreachable), the legacy GitHub JSON remains a fallback. A manifest or
/// checksum that is present but invalid is never downgraded silently.
class CurrentCatalogRemote {
  CurrentCatalogRemote._();

  static const int _manifestLimit = 16 * 1024;
  static const int _catalogLimit = 32 * 1024 * 1024;
  static const Duration _timeout = Duration(seconds: 30);
  static final RegExp _hashPattern = RegExp(r'^[0-9a-f]{64}$');
  static final RegExp _catalogIdPattern = RegExp(r'^sha256:[0-9a-f]{64}$');
  static final RegExp _catalogPath = RegExp(
    r'^/catalog-kotlin/v1/releases/([0-9a-f]{64})/catalog\.json$',
  );

  /// Returns the catalogue JSON body, preferring the current R2 generation
  /// and falling back to the legacy GitHub document only when R2 is not
  /// available yet.
  static Future<String> fetch() async {
    try {
      return await _fetchCurrent();
    } on _Unavailable {
      try {
        return await _fetchLegacy();
      } on _Unavailable {
        throw const CatalogFetchException(
          'No catalogue source is currently available.',
        );
      }
    }
  }

  static Future<String> _fetchCurrent() async {
    final manifestBytes = await _getBytes(
      AppConstants.currentCatalogManifestUrl,
      limit: _manifestLimit,
      followRedirects: false,
    );
    final manifest = _decodeObject(manifestBytes, 'latest.json');
    if (manifest['schema_version'] != 1 ||
        manifest['selection_policy'] != AppConstants.currentCatalogPolicy) {
      throw const CatalogFetchException(
        'The current catalogue manifest has an unsupported contract.',
      );
    }

    final catalogId = _string(manifest['catalog_id']);
    if (!_catalogIdPattern.hasMatch(catalogId)) {
      throw const CatalogFetchException(
        'The current catalogue manifest has an invalid identity.',
      );
    }

    final declaredCount = manifest['mod_count'];
    if (declaredCount is! int || declaredCount <= 0) {
      throw const CatalogFetchException(
        'The current catalogue manifest has an invalid mod count.',
      );
    }

    final resource = manifest['json'];
    if (resource is! Map) {
      throw const CatalogFetchException(
        'The current catalogue manifest has no JSON resource.',
      );
    }
    final url = _string(resource['url']);
    final size = resource['size_bytes'];
    final expectedSha = _string(resource['sha256']).toLowerCase();
    if (url.isEmpty ||
        size is! int ||
        size <= 0 ||
        size > _catalogLimit ||
        !_hashPattern.hasMatch(expectedSha)) {
      throw const CatalogFetchException(
        'The current catalogue manifest has invalid JSON metadata.',
      );
    }
    final uri = Uri.tryParse(url);
    final pathHash = uri == null
        ? null
        : _catalogPath.firstMatch(uri.path)?.group(1);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'mods-cdn.sm64cdpy.org' ||
        (uri.hasPort && uri.port != 443) ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        pathHash != expectedSha) {
      throw const CatalogFetchException(
        'The current catalogue manifest points to an unapproved resource.',
      );
    }

    final catalogBytes = await _getBytes(
      url,
      limit: size,
      followRedirects: false,
    );
    if (catalogBytes.length != size ||
        sha256.convert(catalogBytes).toString() != expectedSha) {
      throw const CatalogFetchException(
        'The current catalogue failed its size or SHA-256 verification.',
      );
    }

    final body = _decodeString(catalogBytes, 'catalog.json');
    final decoded = _decodeObject(catalogBytes, 'catalog.json');
    if (decoded['schema_version'] != 1 ||
        decoded['selection_policy'] != AppConstants.currentCatalogPolicy ||
        decoded['catalog_id'] != catalogId ||
        decoded['mod_count'] != declaredCount) {
      throw const CatalogFetchException(
        'The current catalogue does not match its manifest.',
      );
    }
    final mods = decoded['mods'];
    if (mods is! List || mods.isEmpty) {
      throw const CatalogFetchException('The current catalogue has no mods.');
    }
    return body;
  }

  static Future<String> _fetchLegacy() async {
    final bytes = await _getBytes(
      AppConstants.legacyCatalogRemoteUrl,
      limit: _catalogLimit,
      followRedirects: true,
    );
    return _decodeString(bytes, 'legacy catalogue');
  }

  static Future<List<int>> _getBytes(
    String url, {
    required int limit,
    required bool followRedirects,
  }) async {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      throw const CatalogFetchException('The catalogue URL is invalid.');
    }

    final client = http.Client();
    try {
      final request = http.Request('GET', uri)
        ..followRedirects = followRedirects
        ..headers['Accept'] = 'application/json';
      final streamed = await client.send(request).timeout(_timeout);
      final response = await http.Response.fromStream(streamed)
          .timeout(_timeout);
      if (response.statusCode == 403 ||
          response.statusCode == 404 ||
          response.statusCode == 410 ||
          (response.statusCode >= 300 && response.statusCode < 400) ||
          response.statusCode >= 500) {
        throw _Unavailable();
      }
      if (response.statusCode != 200) {
        throw CatalogFetchException(
          'The catalogue server returned ${response.statusCode}.',
        );
      }
      final bytes = response.bodyBytes;
      if (bytes.isEmpty || bytes.length > limit) {
        throw const CatalogFetchException(
          'The downloaded catalogue has an invalid size.',
        );
      }
      return bytes;
    } on TimeoutException {
      throw _Unavailable();
    } on http.ClientException {
      throw _Unavailable();
    } on SocketException {
      throw _Unavailable();
    } finally {
      client.close();
    }
  }

  static Map<String, dynamic> _decodeObject(List<int> bytes, String label) {
    try {
      final value = jsonDecode(_decodeString(bytes, label));
      if (value is! Map) {
        throw const FormatException('Root is not an object');
      }
      return Map<String, dynamic>.from(value);
    } on FormatException {
      throw CatalogFetchException('The $label is not valid JSON.');
    }
  }

  static String _decodeString(List<int> bytes, String label) {
    try {
      return utf8.decode(bytes);
    } on FormatException {
      throw CatalogFetchException('The $label is not valid UTF-8.');
    }
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}

class _Unavailable implements Exception {
  const _Unavailable();
}
