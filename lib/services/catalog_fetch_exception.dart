/// A remote catalogue fetch failed in a way the UI can explain to the user.
///
/// It deliberately carries a message instead of a raw exception so the
/// datasource can keep returning `FetchResult.error(...)` without exposing
/// stack traces or implementation details.
class CatalogFetchException implements Exception {
  const CatalogFetchException(this.message);

  final String message;

  @override
  String toString() => message;
}
