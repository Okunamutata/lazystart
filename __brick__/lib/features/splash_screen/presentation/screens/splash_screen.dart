import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:{{name.snakeCase()}}/features/auth/presentation/screens/login_screen.dart';
import 'package:{{name.snakeCase()}}/widgets/footed_scroll_view.dart';

/// {@category Routing}
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String path = '/';
  static const String name = 'splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initAnimation();
    });
  }

  bool _showSwipeIcon = true;

  Completer<void> userInteractionCompleter = Completer<void>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('{{name.pascalCase()}}')),
      body: Semantics(
        identifier: SplashScreen.name,
        label: SplashScreen.name,
        child: GestureDetector(
          onHorizontalDragEnd: (DragEndDetails details) async {
            if (details.primaryVelocity != null) {
              _showSwipeIcon = false;
              setState(() {});
              await Future<void>.delayed(const Duration(seconds: 1));
              userInteractionCompleter.complete();
            }
          },
          child: SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            child: FootedScrollView(
              children: <Widget>[
                const Center(
                  child: Text('A Fruity start keeps the ai slow at bay'),
                ),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 200),
                  child: _showSwipeIcon
                      ? Icon(Icons.swipe)
                      : Icon(
                          Icons.thumb_up_alt,
                          key: ValueKey<String>('thumb_up'),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void navToLogin() {
    if (context.mounted) {
      context.pushReplacementNamed(LoginScreen.name);
    }
  }

  void initAnimation() async {
    Future.any(<Future<void>>[
      userInteractionCompleter.future,
      Future<void>.delayed(const Duration(seconds: 4)),
    ]).then((_) => navToLogin());
  }
}
