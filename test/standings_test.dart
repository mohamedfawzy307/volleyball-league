import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/logic/standings.dart';
import 'package:volleyball_league/models/league.dart';

const List<Team> _teams = <Team>[
  Team(id: 'a', name: 'أ', shortName: 'أ', colorValue: 0xFF000000),
  Team(id: 'b', name: 'ب', shortName: 'ب', colorValue: 0xFF111111),
  Team(id: 'c', name: 'ج', shortName: 'ج', colorValue: 0xFF222222),
];

LeagueMatch _match(
  String home,
  String away,
  List<List<int>> sets, {
  String id = 'm',
}) {
  return LeagueMatch(
    id: id,
    seasonId: 's',
    tournamentId: 't',
    round: 'الجولة ١',
    date: DateTime(2026, 11, 6),
    venue: 'صالة',
    homeTeamId: home,
    awayTeamId: away,
  )
    ..status = MatchStatus.played
    ..sets = sets
        .map((List<int> s) => SetScore(home: s[0], away: s[1]))
        .toList();
}

void main() {
  test('فوز 3-0 يمنح 3 نقاط و0 للخاسر', () {
    expect(tablePointsFor(setsWon: 3, setsLost: 0), 3);
    expect(tablePointsFor(setsWon: 0, setsLost: 3), 0);
  });

  test('فوز 3-2 يمنح نقطتين ونقطة للخاسر', () {
    expect(tablePointsFor(setsWon: 3, setsLost: 2), 2);
    expect(tablePointsFor(setsWon: 2, setsLost: 3), 1);
  });

  test('الترتيب يُحسب من المباريات الملعوبة فقط', () {
    final List<TeamRecord> table = computeStandings(
      teams: _teams,
      matches: <LeagueMatch>[
        _match('a', 'b', <List<int>>[
          <int>[25, 20],
          <int>[25, 18],
          <int>[25, 22],
        ], id: 'm1'),
        _match('b', 'c', <List<int>>[
          <int>[22, 25],
          <int>[25, 20],
          <int>[25, 21],
          <int>[20, 25],
          <int>[15, 12],
        ], id: 'm2'),
      ],
    );

    expect(table.length, 3);
    expect(table.first.teamId, 'a');
    expect(table.first.tablePoints, 3);
    expect(table.first.wins, 1);
    expect(table.first.played, 1);

    final TeamRecord second =
        table.firstWhere((TeamRecord r) => r.teamId == 'b');
    expect(second.tablePoints, 2);
    expect(second.played, 2);
    expect(second.wins, 1);
    expect(second.losses, 1);

    final TeamRecord third =
        table.firstWhere((TeamRecord r) => r.teamId == 'c');
    expect(third.tablePoints, 1);
    expect(third.losses, 1);
  });

  test('المباراة غير الملعوبة لا تدخل الترتيب', () {
    final LeagueMatch scheduled = LeagueMatch(
      id: 'x',
      seasonId: 's',
      tournamentId: 't',
      round: 'الجولة ٢',
      date: DateTime(2026, 12, 1),
      venue: 'صالة',
      homeTeamId: 'a',
      awayTeamId: 'b',
    );
    final List<TeamRecord> table = computeStandings(
      teams: _teams,
      matches: <LeagueMatch>[scheduled],
    );
    for (final TeamRecord record in table) {
      expect(record.played, 0);
      expect(record.tablePoints, 0);
    }
  });

  test('الفريق الأعلى في نسبة الأشواط يتقدّم عند تساوي النقاط', () {
    final List<TeamRecord> table = computeStandings(
      teams: _teams,
      matches: <LeagueMatch>[
        // أ يفوز 3-0، ج يفوز 3-2: كلاهما 3 نقاط لكن نسبة أشواط أ أفضل.
        _match('a', 'b', <List<int>>[
          <int>[25, 10],
          <int>[25, 10],
          <int>[25, 10],
        ], id: 'm1'),
        _match('c', 'b', <List<int>>[
          <int>[25, 20],
          <int>[25, 20],
          <int>[20, 25],
          <int>[20, 25],
          <int>[15, 13],
        ], id: 'm2'),
      ],
    );
    expect(table.first.teamId, 'a');
  });
}
