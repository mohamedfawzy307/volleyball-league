import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_json.dart';
import 'package:volleyball_league/models/league.dart';

/// صفوف «براعم ١١ بنات مواليد ٢٠١٦» (وهي هي ٢٠١٦ بنات) اتحمّلت على مرحلة ١٠ سنوات بنات.
void main() {
  final String raw = File('assets/data/league.json').readAsStringSync();
  final LeagueFeed feed =
      LeagueFeed.fromJson(jsonDecode(raw) as Map<String, dynamic>);

  List<Map<String, dynamic>> rowsOf(String printed) {
    final File f = File('tools/sheets/daily/$printed.json');
    if (!f.existsSync()) return <Map<String, dynamic>>[];
    final Map<String, dynamic> d =
        jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
    return (d['rows'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .where((Map<String, dynamic> r) =>
            r['stage'] == '11g' ||
            (printed == '2026-11-19' && r['stage'] == '10g'))
        .toList();
  }

  test('كل صف في التلات صفحات موجود في مرحلة ١٠ بنات', () {
    final Map<String, String> name = <String, String>{
      for (final Team t in feed.teams) t.id: t.name,
    };
    int checked = 0;
    for (final String printed in <String>['2026-11-19', '2026-11-26', '2026-12-03']) {
      for (final Map<String, dynamic> r in rowsOf(printed)) {
        final String home = r['home'] as String;
        final String away = r['away'] as String;
        final bool found = feed.matches.any((LeagueMatch m) =>
            m.seasonId == 's-10g' &&
            ((name[m.homeTeamId] == home && name[m.awayTeamId] == away) ||
                (name[m.homeTeamId] == away && name[m.awayTeamId] == home)));
        expect(found, isTrue, reason: '$printed $home × $away');
        checked++;
      }
    }
    expect(checked, greaterThan(30));
  });
}
