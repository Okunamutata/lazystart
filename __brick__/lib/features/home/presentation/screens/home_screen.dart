import 'package:flutter/material.dart';

/// {@category Routing}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String path = '/$name';
  static const String name = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Welcome to {{name.pascalCase()}}')),
    );
  }
}
