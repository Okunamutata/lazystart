import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:{{name.snakeCase()}}/packages/go_router/router.dart';

class BottomNavScaffold extends StatelessWidget {
  const BottomNavScaffold({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final List<IBottomTab> tabs = IBottomTab.visibleTabs(<String, dynamic>{});
    return Scaffold(
      body: shell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: shell.currentIndex,
        onTap: (int index) => shell.goBranch(index, initialLocation: index == shell.currentIndex),
        items: tabs
            .map(
              (IBottomTab tab) => BottomNavigationBarItem(
                icon: tab.getIcon(tabs.indexOf(tab) == shell.currentIndex, context),
                label: tab.title,
              ),
            )
            .toList(),
      ),
    );
  }
}
