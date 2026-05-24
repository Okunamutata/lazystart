import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lazystart/packages/go_router/router.dart';
import 'package:lazystart/packages/styles/theme_provider.dart';

/// Root widget of the application.
///
/// {@category App Architecture}
class LazyFruitApp extends StatefulWidget {
  const LazyFruitApp({super.key});

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey(debugLabel: 'rootNavigatorKey');
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  State<LazyFruitApp> createState() => _LazyFruitAppState();
}

class _LazyFruitAppState extends State<LazyFruitApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      ThemeProvider.brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
    );
    return const _ThemedApp();
  }
}

class _ThemedApp extends StatelessWidget {
  const _ThemedApp();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (BuildContext context, ThemeMode themeMode, _) {
        return MaterialApp.router(
          routerConfig: router,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeMode,
          scaffoldMessengerKey: LazyFruitApp.scaffoldMessengerKey,
          locale: PlatformDispatcher.instance.locale,
          key: const Key('lazy_fruit_app'),
          title: 'LazyFruit',
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
