import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:volleyball_league/data/league_store.dart';
import 'package:volleyball_league/screens/app_shell.dart';

void main() {
  testWidgets('الرئيسية بتعرض المراحل بعد ما البيانات توصل', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LeagueStore store = LeagueStore.instance;
    await tester.pumpWidget(MaterialApp(home: AppShell()));
    await tester.pump();
    await tester.runAsync(() => store.load());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    // ignore: avoid_print
    print('seasons=${store.seasons.length} seasonMatches=${store.seasonMatches.length}');
    expect(find.text('أشبال ١٣ سنة بنات'), findsWidgets);
  });
}
