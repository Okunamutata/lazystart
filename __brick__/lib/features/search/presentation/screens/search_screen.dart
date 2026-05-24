import 'package:flutter/material.dart';

/// {@category Routing}
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  static const String path = '/$name';
  static const String name = 'search';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Center(
        child: Text('{{name.pascalCase()}} Search'),
      ),
    );
  }
}
