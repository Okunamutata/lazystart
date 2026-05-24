import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:{{name.snakeCase()}}/packages/go_router/router.dart';
import 'package:{{name.snakeCase()}}/packages/styles/theme_provider.dart';

/// Root widget of the application.
///
/// {@category App Architecture}
class {{name.pascalCase()}}App extends StatefulWidget {
  const {{name.pascalCase()}}App({super.key});

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey(debugLabel: 'rootNavigatorKey');
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  State<{{name.pascalCase()}}App> createState() => _{{name.pascalCase()}}AppState();
}

class _{{name.pascalCase()}}AppState extends State<{{name.pascalCase()}}App> with WidgetsBindingObserver {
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
          scaffoldMessengerKey: {{name.pascalCase()}}App.scaffoldMessengerKey,
          locale: PlatformDispatcher.instance.locale,
          key: const Key('{{name.snakeCase()}}_app'),
          title: '{{name.pascalCase()}}',
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
