import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/screens/home_screen.dart';
import 'package:volleyball_league/screens/matches_screen.dart';
import 'package:volleyball_league/screens/standings_screen.dart';
import 'package:volleyball_league/screens/teams_screen.dart';
import 'package:volleyball_league/theme.dart';

const String _iconFontPath =
    '/tmp/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';

Future<void> _loadFonts() async {
  final FontLoader loader = FontLoader('Tajawal');
  for (final String f in <String>[
    'assets/fonts/Tajawal-Regular.ttf',
    'assets/fonts/Tajawal-Medium.ttf',
    'assets/fonts/Tajawal-Bold.ttf',
  ]) {
    loader.addFont(rootBundle.load(f));
  }
  await loader.load();
  final File iconFile = File(_iconFontPath);
  if (iconFile.existsSync()) {
    final ByteData bytes =
        ByteData.sublistView(Uint8List.fromList(iconFile.readAsBytesSync()));
    final FontLoader icons = FontLoader('MaterialIcons')
      ..addFont(Future<ByteData>.value(bytes));
    await icons.load();
  }
}

Widget _wrap(Widget child) => MaterialApp(
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(body: SafeArea(child: child)),
    );

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.devicePixelRatio = 2.0;
  tester.view.physicalSize = const Size(880, 3000);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_wrap(child));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  testWidgets('ترتيب ٩ بنات بعد النتايج الحقيقية', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-9g');
    final List<dynamic> played =
        store.seasonMatches.where((m) => m.isPlayed).toList();
    // ignore: avoid_print
    print('9g played=${played.map((m) => '${m.id}:${m.scoreLabel}').join(", ")}');
    await _pump(tester, const StandingsScreen());
    await expectLater(
      find.byType(StandingsScreen),
      matchesGoldenFile('goldens/standings_9g.png'),
    );
  });

  testWidgets('الرئيسية ٩ بنات: آخر النتائج الحقيقية', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-9g');
    await _pump(tester, const HomeScreen());
    await expectLater(
      find.byType(HomeScreen),
      matchesGoldenFile('goldens/home_results_9g.png'),
    );
  });

  testWidgets('مباريات ٩ بنات: النتايج على الكروت', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-9g');
    await _pump(tester, const MatchesScreen());
    await tester.drag(find.byType(ListView), const Offset(0, -2650));
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_9g.png'),
    );
  });

  setUp(() async {
    await _loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await LeagueStore.instance.load();
  });

  testWidgets('المباريات: نتيجة ومنتهية وقادمة', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-13b');
    final List<String> lines = <String>[];
    for (final m in store.seasonMatches) {
      lines.add('${m.id} ${m.date} ${m.status.name} phase=${m.phase.name} '
          'label=${m.phaseLabel}');
    }
    // ignore: avoid_print
    print(lines.take(6).join('\n'));
    await _pump(tester, const MatchesScreen());
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_13b.png'),
    );
  });

  testWidgets('المباريات ١٣ بنين بعد التمرير: النتيجة على الكارت',
      (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-13b');
    await _pump(tester, const MatchesScreen());
    await tester.drag(find.byType(ListView), const Offset(0, -1500));
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_13b_scrolled.png'),
    );
  });

  testWidgets('الرئيسية ١٣ بنين: آخر النتائج بالنتيجة', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-13b');
    // ignore: avoid_print
    print('played=${store.seasonMatches.where((m) => m.isPlayed).length} '
        'labels=${store.seasonMatches.where((m) => m.isPlayed).map((m) => m.scoreLabel).join(" / ")}');
    await _pump(tester, const HomeScreen());
    await expectLater(
      find.byType(HomeScreen),
      matchesGoldenFile('goldens/home_results.png'),
    );
  });

  testWidgets('المباريات ١٢ بنين: قادمة ومنتهية', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-12b');
    final int upcoming =
        store.seasonMatches.where((m) => m.phase.name == 'upcoming').length;
    final int ended =
        store.seasonMatches.where((m) => m.phase.name == 'ended').length;
    // ignore: avoid_print
    print('12b upcoming=$upcoming ended=$ended');
    await _pump(tester, const MatchesScreen());
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_12b.png'),
    );
  });

  testWidgets('صفحة الفريق: كل المراحل السنية', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-12b');
    final String club = 'الشمس';
    final List<ClubEntry> entries = store.clubEntries(club);
    // ignore: avoid_print
    print('club=$club stages=${entries.length} '
        '${entries.map((e) => '${e.season.name}:${e.matches.length}').join(', ')}');
    final String teamId = entries
        .firstWhere((ClubEntry e) => e.season.id == 's-12b')
        .team
        .id;
    await _pump(tester, TeamDetailScreen(teamId: teamId));
    await expectLater(
      find.byType(TeamDetailScreen),
      matchesGoldenFile('goldens/team_detail.png'),
    );
  });
}
