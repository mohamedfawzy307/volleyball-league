import '../models/league.dart';

/// سجل فريق واحد داخل جدول الترتيب.
class TeamRecord {
  TeamRecord({
    required this.teamId,
    required this.teamName,
    required this.shortName,
    required this.colorValue,
  });

  final String teamId;
  final String teamName;
  final String shortName;
  final int colorValue;

  int played = 0;
  int wins = 0;
  int losses = 0;
  int setsFor = 0;
  int setsAgainst = 0;
  int pointsFor = 0;
  int pointsAgainst = 0;
  int tablePoints = 0;

  /// آخر النتائج، الأحدث في آخر القائمة. true = فوز.
  final List<bool> recent = <bool>[];

  double get setRatio =>
      setsAgainst == 0 ? setsFor.toDouble() : setsFor / setsAgainst;

  double get pointRatio =>
      pointsAgainst == 0 ? pointsFor.toDouble() : pointsFor / pointsAgainst;

  void addMatch({
    required int setsWon,
    required int setsLost,
    required int pointsWon,
    required int pointsLost,
  }) {
    played += 1;
    setsFor += setsWon;
    setsAgainst += setsLost;
    pointsFor += pointsWon;
    pointsAgainst += pointsLost;
    final bool won = setsWon > setsLost;
    if (won) {
      wins += 1;
    } else {
      losses += 1;
    }
    tablePoints += tablePointsFor(setsWon: setsWon, setsLost: setsLost);
    recent.add(won);
    if (recent.length > 5) {
      recent.removeAt(0);
    }
  }
}

/// نظام النقاط: فوز ٣-٠ أو ٣-١ = ٣ نقاط، فوز ٣-٢ = نقطتان، خسارة ٢-٣ = نقطة، غير ذلك صفر.
int tablePointsFor({required int setsWon, required int setsLost}) {
  if (setsWon == 3 && setsLost <= 1) return 3;
  if (setsWon == 3 && setsLost == 2) return 2;
  if (setsLost == 3 && setsWon == 2) return 1;
  return 0;
}

/// يحسب جدول الترتيب من نتائج المباريات الملعوبة فقط.
List<TeamRecord> computeStandings({
  required List<Team> teams,
  required List<LeagueMatch> matches,
}) {
  final Map<String, TeamRecord> byId = <String, TeamRecord>{
    for (final Team team in teams)
      team.id: TeamRecord(
        teamId: team.id,
        teamName: team.name,
        shortName: team.shortName,
        colorValue: team.colorValue,
      ),
  };

  for (final LeagueMatch match in matches) {
    if (!match.isPlayed) continue;
    final TeamRecord? home = byId[match.homeTeamId];
    final TeamRecord? away = byId[match.awayTeamId];
    if (home == null || away == null) continue;
    final int homeSets = match.homeSets;
    final int awaySets = match.awaySets;
    if (homeSets == awaySets) continue;
    home.addMatch(
      setsWon: homeSets,
      setsLost: awaySets,
      pointsWon: match.homePoints,
      pointsLost: match.awayPoints,
    );
    away.addMatch(
      setsWon: awaySets,
      setsLost: homeSets,
      pointsWon: match.awayPoints,
      pointsLost: match.homePoints,
    );
  }

  final List<TeamRecord> table = byId.values.toList();
  table.sort((TeamRecord a, TeamRecord b) {
    if (a.tablePoints != b.tablePoints) {
      return b.tablePoints.compareTo(a.tablePoints);
    }
    if (a.setRatio != b.setRatio) {
      return b.setRatio.compareTo(a.setRatio);
    }
    if (a.pointRatio != b.pointRatio) {
      return b.pointRatio.compareTo(a.pointRatio);
    }
    return a.teamName.compareTo(b.teamName);
  });
  return table;
}
