/// Thrown when an API call is attempted before an auth token has been set.
///
/// Treat this as an expected error in [RepositoryNotifier.expectedErrorList]
/// for any repository that requires authentication.
final class ApiTokenNullException implements Exception {
  const ApiTokenNullException();

  @override
  String toString() => 'ApiTokenNullException: auth token is null';
}
