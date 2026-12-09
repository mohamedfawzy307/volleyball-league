import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/models/league.dart';
import 'package:volleyball_league/screens/matches_screen.dart';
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
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(body: SafeArea(child: child)),
    );

/// مقاس موبايل حقيقي (٤٤٠×٩٥٠ منطقيًا) عشان اللقطات تشبه الشاشة.
Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.devicePixelRatio = 2.0;
  tester.view.physicalSize = const Size(880, 1900);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_wrap(child));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  setUp(() async {
    await _loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await LeagueStore.instance.load();
  });

  testWidgets('شريط الفلاتر في تاب المباريات', (WidgetTester tester) async {
    await LeagueStore.instance.setSeason('s-10g');
    await _pump(tester, const MatchesScreen());
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_filters_bar.png'),
    );
  });

  testWidgets('شيت اختيار الفريق', (WidgetTester tester) async {
    await LeagueStore.instance.setSeason('s-10g');
    await _pump(tester, const MatchesScreen());
    await tester.tap(find.byKey(const ValueKey<String>('filter-team')));
    await tester.pumpAndSettle();
    // الشيت طبقة فوق الشاشة، فاللقطة لازم تاخد الشاشة كلها.
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/matches_filters_team_sheet.png'),
    );
  });

  testWidgets('الملعب مختار: النتائج والعدّاد', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    final String venue = 'دجلة المعادى';
    await _pump(tester, const MatchesScreen());
    await tester.tap(find.byKey(const ValueKey<String>('filter-venue')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), venue);
    await tester.pump();
    await tester.tap(find.byKey(ValueKey<String>('pick-$venue')));
    await tester.pumpAndSettle();
    final int expected =
        store.seasonMatches.where((LeagueMatch m) => m.venue == venue).length;
    // ignore: avoid_print
    print('venue=$venue matches=$expected');
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_filters_venue.png'),
    );
  });

  testWidgets('فريق مختار: العدّاد و«مسح الفلاتر»', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    final Team team =
        store.seasonTeams.firstWhere((Team t) => t.name == 'دجلة المعادى');
    await _pump(tester, const MatchesScreen());
    await tester.tap(find.byKey(const ValueKey<String>('filter-team')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'دجلة');
    await tester.pump();
    await tester.tap(find.byKey(ValueKey<String>('pick-${team.id}')));
    await tester.pumpAndSettle();
    // ignore: avoid_print
    print('team=${team.name} matches=${store.seasonMatches.where((LeagueMatch m) => m.homeTeamId == team.id || m.awayTeamId == team.id).length}');
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_filters_team.png'),
    );
  });
}
