import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/screens/match_detail_screen.dart';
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
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(body: SafeArea(child: child)),
    );

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.devicePixelRatio = 2.0;
  tester.view.physicalSize = const Size(880, 1400);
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

  testWidgets('١٢ بنات: كروت «مؤجل» على شاشة المباريات',
      (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-12g');
    final List<String> lines = <String>[
      for (final m in store.seasonMatches.where((m) => m.isPostponed))
        '${m.id} ${m.date} phase=${m.phase.name} label=${m.statusLabel}',
    ];
    // ignore: avoid_print
    print(lines.join('\n'));
    await _pump(tester, const MatchesScreen());
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_12g_postponed.png'),
    );
  });

  testWidgets('تفاصيل مباراة مؤجلة', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-12g');
    await _pump(
      tester,
      const MatchDetailScreen(matchId: 'm-20261208-12g-03'),
    );
    await expectLater(
      find.byType(MatchDetailScreen),
      matchesGoldenFile('goldens/match_detail_postponed.png'),
    );
  });

  testWidgets('١٠ بنات: كارت «ملغى» على شاشة المباريات', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    await _pump(tester, const MatchesScreen());
    await tester.scrollUntilVisible(
      find.text('ملغى'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(MatchesScreen),
      matchesGoldenFile('goldens/matches_10g_cancelled.png'),
    );
  });

  testWidgets('تفاصيل مباراة ملغاة', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    await _pump(
      tester,
      const MatchDetailScreen(matchId: 'm-20261120-10g-c01'),
    );
    await expectLater(
      find.byType(MatchDetailScreen),
      matchesGoldenFile('goldens/match_detail_cancelled.png'),
    );
  });
}
