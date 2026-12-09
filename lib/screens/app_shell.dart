import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../theme.dart';
import 'home_screen.dart';
import 'matches_screen.dart';
import 'standings_screen.dart';
import 'teams_screen.dart';
import 'videos_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  // مش const: الشاشات لازم تتبني من جديد لما بيانات الـfeed توصل.
  List<Widget> get _screens => <Widget>[
        HomeScreen(),
        MatchesScreen(),
        StandingsScreen(),
        TeamsScreen(),
        VideosScreen(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: AnimatedBuilder(
          animation: LeagueStore.instance,
          builder: (BuildContext context, Widget? child) =>
              IndexedStack(index: _index, children: _screens),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int value) => setState(() => _index = value),
        backgroundColor: kCard,
        surfaceTintColor: kCard,
        indicatorColor: kPrimary.withValues(alpha: 0.12),
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'المباريات',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard),
            label: 'الترتيب',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups),
            label: 'الفرق',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_fill),
            label: 'الفيديوهات',
          ),
        ],
      ),
    );
  }
}
