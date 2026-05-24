import 'package:flutter/material.dart';

/// {@category Routing}
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const String path = '/login';
  static const String name = 'login';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: const Center(child: Text('Login screen')),
    );
  }
}
