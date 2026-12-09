import '../models/league.dart';

/// قراءة جدول الدوري من ملف JSON (النسخة البعيدة أو المدمجة).
class LeagueFeed {
  LeagueFeed({
    required this.seasons,
    required this.teams,
    required this.tournaments,
    required this.matches,
    this.updated,
  });

  final List<Season> seasons;
  final List<Team> teams;
  final List<Tournament> tournaments;
  final List<LeagueMatch> matches;
  final String? updated;

  static LeagueFeed fromJson(Map<String, dynamic> json) {
    final List<Season> seasons = _list(json['seasons'])
        .map((Map<String, dynamic> s) => Season(
              id: s['id'] as String,
              name: s['name'] as String,
              year: (s['year'] as num?)?.toInt() ?? 2026,
            ))
        .toList();
    final List<Team> teams = _list(json['teams'])
        .map((Map<String, dynamic> t) => Team(
              id: t['id'] as String,
              name: t['name'] as String,
              shortName: (t['shortName'] as String?) ?? t['name'] as String,
              colorValue: (t['color'] as num?)?.toInt() ?? 0xFF607D8B,
            ))
        .toList();
    final List<Tournament> tournaments = _list(json['tournaments'])
        .map((Map<String, dynamic> t) => Tournament(
              id: t['id'] as String,
              seasonId: t['seasonId'] as String,
              name: t['name'] as String,
              format: (t['format'] as String?) ?? '',
              startDate: _date(t['startDate']) ?? DateTime(2026, 12, 1),
              endDate: _date(t['endDate']) ?? DateTime(2027, 5, 31),
              teamIds: _list(t['teamIds'])
                  .map((Map<String, dynamic> e) => e['id'] as String)
                  .toList()
                ..addAll(_strings(t['teamIds'])),
              note: (t['note'] as String?) ?? '',
            ))
        .toList();
    final List<LeagueMatch> matches = _list(json['matches']).map((Map<String, dynamic> m) {
      final LeagueMatch match = LeagueMatch(
        id: m['id'] as String,
        seasonId: m['seasonId'] as String,
        tournamentId: m['tournamentId'] as String,
        round: (m['round'] as String?) ?? '',
        date: _date(m['date']) ?? DateTime(2026, 12, 1),
        venue: (m['venue'] as String?) ?? '',
        homeTeamId: m['home'] as String,
        awayTeamId: m['away'] as String,
        group: (m['group'] as String?)?.trim().isEmpty ?? true
            ? null
            : (m['group'] as String).trim(),
      );
      match.applyResultJson(<String, dynamic>{
        'status': m['status'] ?? 'scheduled',
        'sets': m['sets'] ?? <dynamic>[],
        'homeScore': m['homeScore'],
        'awayScore': m['awayScore'],
      });
      return match;
    }).toList();
    return LeagueFeed(
      seasons: seasons,
      teams: teams,
      tournaments: tournaments,
      matches: matches,
      updated: json['updated'] as String?,
    );
  }

  static List<Map<String, dynamic>> _list(Object? value) {
    if (value is! List) return <Map<String, dynamic>>[];
    return value.whereType<Map<String, dynamic>>().toList();
  }

  static List<String> _strings(Object? value) {
    if (value is! List) return <String>[];
    return value.whereType<String>().toList();
  }

  static DateTime? _date(Object? value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }
}
