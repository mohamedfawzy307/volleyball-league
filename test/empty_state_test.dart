import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_store.dart';

void main() {
  test('قراءة الموسم المختار قبل تحميل البيانات ما بتضربش', () {
    final LeagueStore store = LeagueStore.instance;
    expect(store.seasons, isEmpty);
    expect(() => store.selectedSeason, returnsNormally);
    expect(store.selectedSeason.name, isNotEmpty);
    expect(store.seasonMatches, isEmpty);
  });
}
