import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/screens/standings_screen.dart';
import 'package:volleyball_league/theme.dart';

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
  final File iconFile = File(
      '/tmp/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (iconFile.existsSync()) {
    final ByteData bytes =
        ByteData.sublistView(Uint8List.fromList(iconFile.readAsBytesSync()));
    final FontLoader icons = FontLoader('MaterialIcons')
      ..addFont(Future<ByteData>.value(bytes));
    await icons.load();
  }
}

void main() {
  testWidgets('ترتيب أشبال ١٣ سنة بنين مقسّم على المجموعات الأربع',
      (WidgetTester tester) async {
    await _loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LeagueStore store = LeagueStore.instance;
    await tester.runAsync(() => store.load());
    await store.setSeason('s-13b');
    // ignore: avoid_print
    print('groups=${store.seasonGroups.length} ${store.seasonGroups}');
    for (final String g in store.seasonGroups) {
      // ignore: avoid_print
      print('  $g => ${store.teamsInGroup(g).length} فرق، ${store.matchesInGroup(g).length} مباراة');
    }
    tester.view.devicePixelRatio = 2.0;
    tester.view.physicalSize = const Size(880, 5400);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const Scaffold(body: SafeArea(child: StandingsScreen())),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byType(StandingsScreen),
      matchesGoldenFile('goldens/standings_13b.png'),
    );
  });
}
