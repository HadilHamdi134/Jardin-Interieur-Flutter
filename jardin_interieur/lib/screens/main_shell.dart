import 'package:flutter/material.dart';

import '../widgets/app_bottom_nav.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'monthly_overview_screen.dart';
import 'profile_screen.dart';
import 'routines_screen.dart';

/// Coque de l'app : les 5 onglets du bas (Accueil, Explorer, Routines, Progrès, Profil).
class MainShell extends StatefulWidget {
  /// Onglet affiché au départ (0 = Accueil).
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  static const _items = [
    NavItem(Icons.home_outlined, 'Accueil'),
    NavItem(Icons.explore_outlined, 'Explorer'),
    NavItem(Icons.loop, 'Routines'),
    NavItem(Icons.route_outlined, 'Progrès'),
    NavItem(Icons.account_circle_outlined, 'Profil'),
  ];

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    // Les pages sont reconstruites à chaque changement d'onglet : les données
    // (journal, calendrier, statistiques) se rechargent donc toujours à jour.
    final pages = <Widget>[
      HomeScreen(onGoToTab: _goTo),
      const ExploreScreen(),
      const RoutinesScreen(),
      const MonthlyOverviewScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: _goTo,
        items: _items,
      ),
    );
  }
}
