part of '../theme_provider.dart';

final PlatformDispatcher _platform = WidgetsBinding.instance.platformDispatcher;

ThemeData get systemTheme {
  return switch (_platform.platformBrightness) {
    Brightness.dark => darkTheme,
    Brightness.light => lightTheme,
  };
}
