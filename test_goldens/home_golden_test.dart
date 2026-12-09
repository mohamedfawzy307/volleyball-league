import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/screens/home_screen.dart';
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

  // خط أيقونات Material مش محمّل في بيئة الاختبار، فهو اللي كان بيطلّع
  // مربعات فاضية في الصور المصوّرة من غير جهاز.
  final File iconFile = File(_iconFontPath);
  if (iconFile.existsSync()) {
    final ByteData bytes =
        ByteData.sublistView(Uint8List.fromList(iconFile.readAsBytesSync()));
    final FontLoader icons = FontLoader('MaterialIcons')
      ..addFont(Future<ByteData>.value(bytes));
    await icons.load();
  }
}

void main() {
  testWidgets('الرئيسية بعد ما الـfeed يوصل: عدد المسابقات',
      (WidgetTester tester) async {
    await _loadFonts();
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LeagueStore store = LeagueStore.instance;
    await tester.runAsync(() => store.load());
    // ignore: avoid_print
    print('seasons=${store.seasons.length} matches=${store.matches.length} '
        'remote=${store.feedFromRemote}');
    tester.view.devicePixelRatio = 2.0;
    tester.view.physicalSize = const Size(880, 4200);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const Scaffold(body: SafeArea(child: HomeScreen())),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byType(HomeScreen),
      matchesGoldenFile('goldens/home_feed.png'),
    );
  });
}
