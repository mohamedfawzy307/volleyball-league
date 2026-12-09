import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_json.dart';
import 'package:volleyball_league/models/league.dart';

void main() {
  final String raw = File('assets/data/league.json').readAsStringSync();
  final LeagueFeed feed =
      LeagueFeed.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  test('الست مباريات المؤجلة بقت حالة لوحدها', () {
    final List<LeagueMatch> postponed =
        feed.matches.where((LeagueMatch m) => m.isPostponed).toList();
    expect(postponed.length, 6, reason: 'عدد المباريات المؤجلة');
    for (final LeagueMatch m in postponed) {
      expect(m.phase, MatchPhase.postponed, reason: m.id);
      expect(m.statusLabel, 'مؤجل · النتيجة لم تحدد بعد', reason: m.id);
      // التاريخ لسه موجود، والقاعدة العامة للنتيجة لسه شغالة.
      expect(m.phaseLabel, 'النتيجة لم تحدد بعد', reason: m.id);
      expect(m.isPlayed, isFalse, reason: m.id);
    }
  });

  test('المباريات العادية لسه على «النتيجة لم تحدد بعد» من غير كلمة مؤجل', () {
    final List<LeagueMatch> others =
        feed.matches.where((LeagueMatch m) => !m.isPostponed).toList();
    expect(others, isNotEmpty);
    for (final LeagueMatch m in others) {
      expect(m.statusLabel.contains('مؤجل'), isFalse, reason: m.id);
    }
  });
}
