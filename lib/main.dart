import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:lazystart/core/dependency_injection/di.dart' as di;
import 'package:lazystart/env.dart';
import 'package:lazystart/lazy_fruit_app.dart';
import 'package:lazystart/packages/styles/theme_provider.dart';

void main() async {
  log('$APP_NAME | env: $ENVIRONMENT');
  WidgetsFlutterBinding.ensureInitialized();
  RendererBinding.instance.ensureSemantics();

  await SystemChrome.setPreferredOrientations(<DeviceOrientation>[DeviceOrientation.portraitUp]);

  if (Platform.isIOS) {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: <SystemUiOverlay>[SystemUiOverlay.top]);
  }

  await ThemeProvider.initialize();
  ThemeProvider.listenForSystemThemeChange();

  try {
    await di.init(apiBaseUrl: API_URL);
  } catch (e) {
    log('Service locator initialisation failed: $e', name: 'main');
    rethrow;
  }

  runApp(const LazyFruitApp());
}
