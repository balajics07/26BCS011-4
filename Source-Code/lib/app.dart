import 'package:flutter/material.dart';

import 'data/sample_data.dart';
import 'repositories/zoo_repository.dart';
import 'screens/alerts_screen.dart';
import 'screens/map_screen.dart';
import 'screens/pledges_screen.dart';
import 'screens/stories_screen.dart';
import 'theme/app_theme.dart';

/// Root Material 3 shell for ZooTrail with accessibility & reduced-motion support.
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

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      MapScreen(repository: widget.repository),
      AlertsScreen(repository: widget.repository),
      StoriesScreen(repository: widget.repository),
      PledgesScreen(repository: widget.repository),
    ];

    final titles = [
      'Park Map',
      'Feeding Alerts',
      'Daily Stories',
      'Pledges',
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

          return Scaffold(
            appBar: AppBar(
              title: Semantics(
                header: true,
                child: Text('ZooTrail · ${titles[_selectedIndex]}'),
              ),
              actions: [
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
            body: disableAnimations
                ? IndexedStack(index: _selectedIndex, children: pages)
                : AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: KeyedSubtree(
                      key: ValueKey(_selectedIndex),
                      child: pages[_selectedIndex],
                    ),
                  ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.map_outlined),
                  selectedIcon: Icon(Icons.map),
                  label: 'Map',
                  tooltip: 'Interactive park map',
                ),
                NavigationDestination(
                  icon: Icon(Icons.notifications_outlined),
                  selectedIcon: Icon(Icons.notifications),
                  label: 'Alerts',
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
                  label: 'Pledges',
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
