import 'package:flutter/material.dart';

import 'data/sample_data.dart';
import 'repositories/zoo_repository.dart';
import 'screens/alerts_screen.dart';
import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'screens/pledges_screen.dart';
import 'screens/stories_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/async_state_view.dart';

/// Root Material 3 shell for ZooTrail with accessibility, consistent back
/// navigation, and loading/empty/offline/error state views.
class ZooTrailApp extends StatefulWidget {
  const ZooTrailApp({
    super.key,
    this.repository = const LocalZooRepository(),
  });

  final ZooRepository repository;

  @override
  State<ZooTrailApp> createState() => _ZooTrailAppState();
}

class _ZooTrailAppState extends State<ZooTrailApp> {
  int _selectedIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;
  ViewStateMode _viewState = ViewStateMode.ready;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        repository: widget.repository,
        onOpenMap: () => _selectTab(1),
        onOpenAlerts: () => _selectTab(2),
        onOpenStories: () => _selectTab(3),
        onOpenPledges: () => _selectTab(4),
      ),
      MapScreen(repository: widget.repository),
      AlertsScreen(repository: widget.repository),
      StoriesScreen(repository: widget.repository),
      PledgesScreen(repository: widget.repository),
    ];

    const titles = [
      'Explore',
      'Map',
      'Feeding Times',
      'Stories',
      'Conservation',
    ];

    return MaterialApp(
      title: 'ZooTrail',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: Builder(
        builder: (context) {
          final disableAnimations = MediaQuery.disableAnimationsOf(context);
          final isDark = Theme.of(context).brightness == Brightness.dark;

          final content = _viewState == ViewStateMode.ready
              ? (disableAnimations
                  ? IndexedStack(index: _selectedIndex, children: pages)
                  : AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: KeyedSubtree(
                        key: ValueKey(_selectedIndex),
                        child: pages[_selectedIndex],
                      ),
                    ))
              : AsyncStateView(
                  mode: _viewState,
                  title: titles[_selectedIndex],
                  onRetry: () => setState(() => _viewState = ViewStateMode.ready),
                );

          return Scaffold(
            appBar: AppBar(
              leading: _selectedIndex == 0
                  ? null
                  : IconButton(
                      tooltip: 'Back to Explore',
                      onPressed: () => _selectTab(0),
                      icon: const Icon(Icons.arrow_back),
                    ),
              title: Semantics(
                header: true,
                child: Text('ZooTrail · ${titles[_selectedIndex]}'),
              ),
              actions: [
                PopupMenuButton<ViewStateMode>(
                  tooltip: 'Preview UI state',
                  icon: const Icon(Icons.tune),
                  onSelected: (mode) => setState(() => _viewState = mode),
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: ViewStateMode.ready,
                      child: Text('Normal view'),
                    ),
                    PopupMenuItem(
                      value: ViewStateMode.loading,
                      child: Text('Preview loading state'),
                    ),
                    PopupMenuItem(
                      value: ViewStateMode.empty,
                      child: Text('Preview empty state'),
                    ),
                    PopupMenuItem(
                      value: ViewStateMode.offline,
                      child: Text('Preview offline state'),
                    ),
                    PopupMenuItem(
                      value: ViewStateMode.error,
                      child: Text('Preview error state'),
                    ),
                  ],
                ),
                IconButton(
                  tooltip: isDark
                      ? 'Switch to light theme'
                      : 'Switch to dark theme',
                  onPressed: _toggleTheme,
                  icon: Icon(
                    isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  ),
                ),
              ],
            ),
            body: content,
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _selectTab,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: 'Explore',
                  tooltip: 'Explore park overview and highlights',
                ),
                NavigationDestination(
                  icon: Icon(Icons.map_outlined),
                  selectedIcon: Icon(Icons.map),
                  label: 'Map',
                  tooltip: 'Interactive park map',
                ),
                NavigationDestination(
                  icon: Icon(Icons.schedule_outlined),
                  selectedIcon: Icon(Icons.schedule),
                  label: 'Feeding Times',
                  tooltip: 'Keeper-posted feeding alerts',
                ),
                NavigationDestination(
                  icon: Icon(Icons.auto_stories_outlined),
                  selectedIcon: Icon(Icons.auto_stories),
                  label: 'Stories',
                  tooltip: 'Animal-of-the-day stories and audio guides',
                ),
                NavigationDestination(
                  icon: Icon(Icons.volunteer_activism_outlined),
                  selectedIcon: Icon(Icons.volunteer_activism),
                  label: 'Conservation',
                  tooltip: 'Conservation pledges and projects',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
