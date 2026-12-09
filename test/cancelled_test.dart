import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_json.dart';
import 'package:volleyball_league/models/league.dart';

void main() {
  final String raw = File('assets/data/league.json').readAsStringSync();
  final LeagueFeed feed =
      LeagueFeed.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  test('المباراة الملغاة بقت حالة لوحدها', () {
    final List<LeagueMatch> cancelled =
        feed.matches.where((LeagueMatch m) => m.isCancelled).toList();
    expect(cancelled.length, 1, reason: 'عدد المباريات الملغاة');
    final LeagueMatch m = cancelled.single;
    expect(m.phase, MatchPhase.cancelled);
    expect(m.statusLabel, 'ملغى · النتيجة لم تحدد بعد');
    expect(m.phaseLabel, 'النتيجة لم تحدد بعد');
    expect(m.isPlayed, isFalse);
    expect(m.venue, isEmpty);
  });

  test('مفيش مباراة تانية بتاخد «ملغى»', () {
    for (final LeagueMatch m in feed.matches.where((LeagueMatch x) => !x.isCancelled)) {
      expect(m.statusLabel.contains('ملغى'), isFalse, reason: m.id);
    }
  });
}
