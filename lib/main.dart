import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import 'data/league_store.dart';
import 'screens/app_shell.dart';
import 'theme.dart';

void main() {
  runApp(const VolleyballLeagueApp());
}

class VolleyballLeagueApp extends StatefulWidget {
  const VolleyballLeagueApp({super.key});

  @override
  State<VolleyballLeagueApp> createState() => _VolleyballLeagueAppState();
}

class _VolleyballLeagueAppState extends State<VolleyballLeagueApp> {
  @override
  void initState() {
    super.initState();
    LeagueStore.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: LeagueStore.instance,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          title: 'دوري الكرة الطايرة',
          debugShowCheckedModeBanner: false,
          theme: buildTheme(),
          locale: const Locale('ar'),
          supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          home: const AppShell(),
        );
      },
    );
  }
}
