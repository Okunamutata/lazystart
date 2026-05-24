part of '../router.dart';

final ValueNotifier<bool?> reloadNavBar = ValueNotifier<bool?>(null);

/// Contract for every bottom-navigation tab.
///
/// Implement this class once per tab. Register tabs in [IBottomTab.tabs].
///
/// {@category Routing}
sealed class IBottomTab {
  /// The GoRouter path for this tab (e.g. `/home`).
  String get path;

  /// Human-readable label used for accessibility and restoration scope IDs.
  String get title;

  /// Zero-based position in the bottom navigation bar (left → right).
  int get shellIndex;

  /// The GoRouter [StatefulShellBranch] that owns this tab's navigation stack.
  StatefulShellBranch get shellBranch;

  /// The icon shown for this tab.
  IconData buildIcon();

  /// Returns `true` when this tab should be hidden for the current user context.
  ///
  /// Override to implement feature-flag or role-based tab visibility.
  bool shouldHide(Map<String, dynamic> context) => false;

  /// All registered tabs, keyed by [shellIndex].
  static Map<int, IBottomTab> get tabs => <int, IBottomTab>{0: HomeTab(), 1: SearchTab()};

  /// Filters [tabs] using [shouldHide] for the given [context].
  static List<IBottomTab> visibleTabs(Map<String, dynamic> context) {
    return tabs.values.where((IBottomTab tab) => !tab.shouldHide(context)).toList()
      ..sort((IBottomTab a, IBottomTab b) => a.shellIndex.compareTo(b.shellIndex));
  }

  /// Builds the tab icon widget with selection-state styling.
  Widget getIcon(bool isSelected, BuildContext context) => Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          color: isSelected ? Theme.of(context).colorScheme.primaryContainer : Colors.transparent,
          borderRadius: const BorderRadius.all(Radius.circular(24)),
        ),
        width: 64,
        height: 32,
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 20),
        child: Icon(
          buildIcon(),
          size: 24,
          color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      );
}

class HomeTab extends IBottomTab {
  @override
  String get path => HomeScreen.path;

  @override
  String get title => 'Home';

  @override
  int get shellIndex => 0;

  @override
  IconData buildIcon() => Icons.home_outlined;

  @override
  StatefulShellBranch get shellBranch => StatefulShellBranch(
        restorationScopeId: title,
        routes: <RouteBase>[
          GoRoute(
            path: HomeScreen.path,
            name: HomeScreen.name,
            builder: (BuildContext context, GoRouterState state) => const HomeScreen(),
          ),
        ],
      );
}

class SearchTab extends IBottomTab {
  @override
  String get path => SearchScreen.path;

  @override
  String get title => 'Search';

  @override
  int get shellIndex => 1;

  @override
  IconData buildIcon() => Icons.search;

  @override
  StatefulShellBranch get shellBranch => StatefulShellBranch(
        restorationScopeId: title,
        routes: <RouteBase>[
          GoRoute(
            path: SearchScreen.path,
            name: SearchScreen.name,
            builder: (BuildContext context, GoRouterState state) => const HomeScreen(),
          ),
        ],
      );
}
