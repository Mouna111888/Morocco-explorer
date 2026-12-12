import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../widgets/zellige.dart';
import 'destinations_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'preferences_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = [
    HomeScreen(),
    DestinationsScreen(),
    FavoritesScreen(),
    PreferencesScreen(),
  ];

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: Colors.white,
        indicatorColor: kGold.withValues(alpha: 0.35),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: kRed),
            label: S.t('home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.explore_outlined),
            selectedIcon: const Icon(Icons.explore, color: kRed),
            label: S.t('destinations'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_border),
            selectedIcon: const Icon(Icons.favorite, color: kRed),
            label: S.t('favorites'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            selectedIcon: const Icon(Icons.map, color: kRed),
            label: S.t('plan'),
          ),
        ],
      ),
    );
  }
}