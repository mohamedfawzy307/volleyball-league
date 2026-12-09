import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/logic/match_filters.dart';
import 'package:volleyball_league/models/league.dart';
import 'package:volleyball_league/screens/matches_screen.dart';
import 'package:volleyball_league/theme.dart';

Widget _wrap(Widget child) => MaterialApp(
      theme: buildTheme(),
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(body: SafeArea(child: child)),
    );

/// نص عدّاد المباريات اللي تحت شريط الفلاتر.
String? _countText(WidgetTester tester) {
  final Finder finder = find.byKey(const ValueKey<String>('filter-count'));
  if (finder.evaluate().isEmpty) return null;
  return tester.widget<Text>(finder).data;
}

Future<void> _pump(WidgetTester tester) async {
  tester.view.devicePixelRatio = 2.0;
  tester.view.physicalSize = const Size(880, 1900);
  addTearDown(tester.view.reset);
  // زي AppShell: الشاشة بتتبني من جديد لما المخزن يبلّغ عن تغيير (زي تبديل
  // المرحلة). من غير const عشان كل بناء يعمل Widget جديد والشاشة تتبني تاني.
  await tester.pumpWidget(_wrap(AnimatedBuilder(
    animation: LeagueStore.instance,
    // ignore: prefer_const_constructors
    builder: (BuildContext context, Widget? child) => MatchesScreen(),
  )));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await LeagueStore.instance.load();
  });

  testWidgets('اختيار فريق من الشيت بيقصّر القائمة، و«مسح الفلاتر» بيرجّعها',
      (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    final Team team =
        store.seasonTeams.firstWhere((Team t) => t.name == 'دجلة المعادى');
    final int expected = teamMatchesCount(store.seasonMatches, team.id);

    await _pump(tester);
    expect(find.text('الفريق'), findsOneWidget);
    expect(find.text('الملعب'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('filter-team')));
    await tester.pumpAndSettle();
    expect(find.text('اختر فريق'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'دجلة');
    await tester.pump();
    await tester.tap(find.byKey(ValueKey<String>('pick-${team.id}')));
    await tester.pumpAndSettle();

    // الزرار بقى باسم الفريق، والعدّاد بيقول عدد مبارياته.
    expect(find.text('دجلة المعادى'), findsWidgets);
    expect(_countText(tester), matchesCountLabel(expected));
    // المباراة الملغاة من ضمن مباريات الفريق ولسه شايلة «ملغى».
    expect(find.text('ملغى'), findsWidgets);

    await tester.tap(find.text('مسح الفلاتر'));
    await tester.pumpAndSettle();
    expect(_countText(tester), isNull);
    expect(find.text('الفريق'), findsOneWidget);
  });

  testWidgets('اختيار ملعب بيفلتر، و«×» على الزرار بيشيل الفلتر لوحده',
      (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    final List<LeagueMatch> stage = store.seasonMatches;
    final String venue = venuesOf(stage).first;
    final int expected = stage.where((LeagueMatch m) => m.venue == venue).length;

    await _pump(tester);
    await tester.tap(find.byKey(const ValueKey<String>('filter-venue')));
    await tester.pumpAndSettle();
    expect(find.text('اختر ملعب'), findsOneWidget);

    await tester.tap(find.byKey(ValueKey<String>('pick-$venue')));
    await tester.pumpAndSettle();

    expect(_countText(tester), matchesCountLabel(expected));
    expect(find.text(venue), findsWidgets);

    // «×» جوه زرار الملعب بيشيل فلتر الملعب بس.
    await tester.tap(find.byKey(const ValueKey<String>('clear-venue')));
    await tester.pumpAndSettle();
    expect(_countText(tester), isNull);
    expect(find.text('الملعب'), findsOneWidget);
  });

  testWidgets('فلتر الحالة لسه شغال مع فلتر الفريق', (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    final Team team =
        store.seasonTeams.firstWhere((Team t) => t.name == 'دجلة المعادى');

    await _pump(tester);
    await tester.tap(find.byKey(const ValueKey<String>('filter-team')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'دجلة');
    await tester.pump();
    await tester.tap(find.byKey(ValueKey<String>('pick-${team.id}')));
    await tester.pumpAndSettle();

    final int all =
        filterMatches(store.seasonMatches, teamId: team.id).length;
    expect(_countText(tester), matchesCountLabel(all));

    await tester.tap(find.text('منتهية'));
    await tester.pumpAndSettle();
    final int ended = filterMatches(
      store.seasonMatches
          .where((LeagueMatch m) =>
              m.phase == MatchPhase.played ||
              m.phase == MatchPhase.ended ||
              m.phase == MatchPhase.cancelled)
          .toList(),
      teamId: team.id,
    ).length;
    expect(_countText(tester), matchesCountLabel(ended));
    expect(ended, lessThan(all));
  });

  testWidgets('تبديل المرحلة: الفلتر بيفضل لو الفريق بيلعب فيها، وبيتشال لو مش فيها',
      (WidgetTester tester) async {
    final LeagueStore store = LeagueStore.instance;
    await store.setSeason('s-10g');
    // فريق بيلعب في ١٠ بنات ومش بيلعب في ١٣ بنين.
    final Set<String> inOther = <String>{
      for (final LeagueMatch m
          in store.matches.where((LeagueMatch m) => m.seasonId == 's-13b'))
        ...<String>[m.homeTeamId, m.awayTeamId],
    };
    final Team team = store.seasonTeams
        .firstWhere((Team t) => !inOther.contains(t.id));

    await _pump(tester);
    await tester.tap(find.byKey(const ValueKey<String>('filter-team')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey<String>('pick-${team.id}')));
    await tester.pumpAndSettle();
    expect(_countText(tester), isNotNull);

    // مرحلة مالهاش الفريق ده: الفلتر مش بيتطبق ومفيش قائمة فاضية.
    await store.setSeason('s-13b');
    await _pump(tester);
    expect(_countText(tester), isNull);
    expect(find.text('الفريق'), findsOneWidget);
  });
}
