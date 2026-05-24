import 'package:flutter/foundation.dart' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:{{name.snakeCase()}}/packages/styles/colors/dark_mode_colors.dart';
import 'package:{{name.snakeCase()}}/packages/styles/colors/light_mode_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'themes/dark_mode.dart';
part 'themes/light_mode.dart';
part 'themes/system_mode.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.system);

/// {@category UI}
abstract class ThemeProvider {
  static Brightness get brightness => theme.brightness;
  static ColorScheme get colorScheme => theme.colorScheme;
  static TextTheme get textTheme => theme.textTheme;
  static bool get isDark => theme.brightness == Brightness.dark;
  static bool get isLight => theme.brightness == Brightness.light;
  static ThemeMode get themeMode => themeNotifier.value;

  static ThemeData get theme => switch (themeMode) {
        ThemeMode.dark => darkTheme,
        ThemeMode.light => lightTheme,
        ThemeMode.system => systemTheme,
      };

  static Future<void> initialize() async {
    final int? index = (await SharedPreferences.getInstance()).getInt('theme');
    if (index != null && index < ThemeMode.values.length) {
      themeNotifier.value = ThemeMode.values[index];
    }
  }

  static Future<void> setTheme(ThemeMode mode) async {
    if (themeMode != ThemeMode.system && mode == themeMode) return;
    themeNotifier.value = mode;
    SystemChrome.setSystemUIOverlayStyle(
      mode == ThemeMode.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    );
    (await SharedPreferences.getInstance()).setInt('theme', mode.index);
  }

  static void listenForSystemThemeChange() {
    SchedulerBinding.instance.platformDispatcher.onPlatformBrightnessChanged = () async {
      if (themeMode == ThemeMode.system) await setTheme(ThemeMode.system);
    };
  }
}
