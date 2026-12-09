import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_json.dart';
import 'package:volleyball_league/models/league.dart';

void main() {
  test('الملف المدمج بيتقرأ وعدد المباريات صح', () {
    final String raw = File('assets/data/league.json').readAsStringSync();
    final Map<String, dynamic> json =
        jsonDecode(raw) as Map<String, dynamic>;
    final LeagueFeed feed = LeagueFeed.fromJson(json);
    // ignore: avoid_print
    print('seasons=${feed.seasons.length} teams=${feed.teams.length} '
        'matches=${feed.matches.length} tournaments=${feed.tournaments.length}');
    final Set<String> seasonIds =
        feed.seasons.map((Season s) => s.id).toSet();
    final Set<String> teamIds = feed.teams.map((Team t) => t.id).toSet();
    for (final LeagueMatch m in feed.matches) {
      expect(seasonIds.contains(m.seasonId), isTrue, reason: m.id);
      expect(teamIds.contains(m.homeTeamId), isTrue, reason: m.id);
      expect(teamIds.contains(m.awayTeamId), isTrue, reason: m.id);
    }
    expect(feed.seasons, isNotEmpty);
    expect(feed.matches, isNotEmpty);
    final int first = feed.matches
        .where((LeagueMatch m) => m.seasonId == feed.seasons.first.id)
        .length;
    // ignore: avoid_print
    print('first season matches=$first date=${feed.matches.first.date}');
  });
}
