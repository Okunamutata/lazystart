import 'package:{{name.snakeCase()}}/packages/http_client/exceptions/api_token_null_exception.dart';
import 'package:{{name.snakeCase()}}/packages/http_client/http_client.dart';

/// Base API client for the {{name.pascalCase()}} backend.
///
/// Add feature-specific methods directly or create sub-clients that accept this
/// instance and call [httpClient] internally.
///
/// {@category Core-Api}
class {{name.pascalCase()}}ServerClient {
  {{name.pascalCase()}}ServerClient.nonMobile({
    required String baseUrl,
    required {{name.pascalCase()}}HttpClient httpClient,
    required String deviceOS,
    String? authToken,
  }) : this(
          baseUrl: baseUrl,
          httpClient: httpClient,
          appVersion: '-',
          appBuildNumber: '-',
          deviceOS: deviceOS,
          authToken: authToken,
        );

  {{name.pascalCase()}}ServerClient({
    required this.baseUrl,
    required this.httpClient,
    required this.appVersion,
    required this.appBuildNumber,
    required this.deviceOS,
    String? authToken,
  }) : _authToken = authToken;

  final String baseUrl;
  final {{name.pascalCase()}}HttpClient httpClient;
  final String appVersion;
  final String appBuildNumber;
  final String deviceOS;
  String? _authToken;

  String get authToken {
    if (_authToken == null) throw const ApiTokenNullException();
    return _authToken!;
  }

  void setAuthToken(String? token) => _authToken = token;

  Map<String, String> get _defaultHeaders => <String, String>{
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'X-App-Version': appVersion,
        'X-Build-Number': appBuildNumber,
        'X-Device-OS': deviceOS,
      };

  Map<String, String> get _authHeaders => <String, String>{..._defaultHeaders, 'Authorization': 'Bearer $authToken'};

  Future<Response> get(String path, {bool requiresAuth = true}) {
    return httpClient.get(Uri.parse('$baseUrl$path'), headers: requiresAuth ? _authHeaders : _defaultHeaders);
  }

  Future<Response> post(String path, {Object? body, bool requiresAuth = true}) {
    return httpClient.post(
      Uri.parse('$baseUrl$path'),
      headers: requiresAuth ? _authHeaders : _defaultHeaders,
      body: body,
    );
  }

  Future<Response> put(String path, {Object? body, bool requiresAuth = true}) {
    return httpClient.put(
      Uri.parse('$baseUrl$path'),
      headers: requiresAuth ? _authHeaders : _defaultHeaders,
      body: body,
    );
  }

  Future<Response> delete(String path, {bool requiresAuth = true}) {
    return httpClient.delete(Uri.parse('$baseUrl$path'), headers: requiresAuth ? _authHeaders : _defaultHeaders);
  }
}
