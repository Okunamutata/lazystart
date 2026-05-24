import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:{{name.snakeCase()}}/packages/http_client/http_client.dart';

/// Lightweight error handler — log locally in debug, delegate to crash reporting in release.
///
/// Override [reportError] behaviour by setting [onReport] before app startup.
///
/// {@category Core-Api}
abstract final class ErrorHandler {
  /// Hook for integrating a crash-monitoring service (Sentry, Firebase Crashlytics, etc.).
  ///
  /// Set this in `main()` before [runApp] to route unexpected errors to your backend.
  static Future<void> Function(Object error, StackTrace stackTrace)? onReport;

  /// Returns `true` if [error] is an internet connectivity failure.
  static bool isConnectivityError(Object? error) => identical(error, InternetConnectionError);

  /// Logs [error] in debug mode and invokes [onReport] in release.
  ///
  /// Safe to call from anywhere — never throws.
  static Future<void> reportError(Object error, StackTrace stackTrace) async {
    if (isConnectivityError(error)) return;

    log('Error: $error', error: error, stackTrace: stackTrace);

    if (kDebugMode) return;

    try {
      await onReport?.call(error, stackTrace);
    } catch (_) {}
  }
}
