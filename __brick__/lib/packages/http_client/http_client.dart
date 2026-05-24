import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:async/async.dart';
import 'package:http/http.dart';
import 'package:http/io_client.dart';

export 'package:http/http.dart' show Response;

/// The sentinel thrown (not an instance) when a request fails due to no connectivity.
///
/// Catch with `on Object catch (e) { if (e == InternetConnectionError) ... }`
// ignore: non_constant_identifier_names
final Object InternetConnectionError = Object();

/// An [http.BaseClient] with optional GET-response caching and unified
/// [SocketException] → [InternetConnectionError] mapping.
///
/// {@category Core-Api}
class {{name.pascalCase()}}HttpClient extends BaseClient {
  {{name.pascalCase()}}HttpClient._(this._inner);

  factory {{name.pascalCase()}}HttpClient.nonMobile({
    SecurityContext? securityContext,
  }) {
    final HttpClient httpClient = HttpClient(context: securityContext);
    httpClient.userAgent = '{{name.pascalCase()}}/non-mobile';
    return {{name.pascalCase()}}HttpClient._(IOClient(httpClient));
  }

  factory {{name.pascalCase()}}HttpClient({
    required String appVersion,
    required String appBuildNumber,
    required bool isEmulator,
    SecurityContext? securityContext,
  }) {
    final HttpClient httpClient = HttpClient(context: securityContext);
    final String defaultAgent = httpClient.userAgent ?? 'Dart';
    final String build = 'Build $appBuildNumber${isEmulator ? '+' : ''}';
    httpClient.userAgent = '{{name.pascalCase()}}/$appVersion ($build; $defaultAgent)';
    return {{name.pascalCase()}}HttpClient._(IOClient(httpClient));
  }

  factory {{name.pascalCase()}}HttpClient.unitTest(Client inner) => {{name.pascalCase()}}HttpClient._(inner);

  final Client _inner;
  final HashMap<int, AsyncCache<Response>> _cache = HashMap<int, AsyncCache<Response>>();

  void invalidateAllCaches() => _cache.clear();

  @override
  Future<StreamedResponse> send(BaseRequest request) async {
    try {
      return await _inner.send(request);
    } on SocketException {
      throw InternetConnectionError;
    }
  }

  @override
  Future<Response> get(Uri url, {Map<String, String>? headers, Duration? cacheDuration}) async {
    try {
      if (cacheDuration == null) return super.get(url, headers: headers);

      final AsyncCache<Response> responseCache = _cache.putIfAbsent(
        url.hashCode,
        () => AsyncCache<Response>(cacheDuration),
      );

      return responseCache.fetch(() async {
        final Response response = await super.get(url, headers: headers);
        if (response.statusCode != 200) _cache[url.hashCode]?.invalidate();
        return response;
      });
    } on SocketException {
      throw InternetConnectionError;
    }
  }

  @override
  Future<Response> delete(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) {
    try {
      return super.delete(url, headers: headers, body: body, encoding: encoding);
    } on SocketException {
      throw InternetConnectionError;
    }
  }

  @override
  Future<Response> put(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) {
    try {
      return super.put(url, headers: headers, body: body, encoding: encoding);
    } on SocketException {
      throw InternetConnectionError;
    }
  }

  @override
  Future<Response> post(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) {
    try {
      return super.post(url, headers: headers, body: body, encoding: encoding);
    } on SocketException {
      throw InternetConnectionError;
    }
  }
}
