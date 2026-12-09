import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../logic/standings.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<TeamRecord> table = computeStandings(
      teams: store.seasonTeams,
      matches: store.seasonMatches,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            const Expanded(
              child: Text(
                'الفرق',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
            ),
            Pill(label: '${store.seasonTeams.length} فرق', color: kPrimary),
          ],
        ),
        const SizedBox(height: 12),
        for (final TeamRecord record in table)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SurfaceCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      TeamDetailScreen(teamId: record.teamId),
                ),
              ),
              child: Row(
                children: <Widget>[
                  TeamBadge(team: store.teamById(record.teamId), size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          record.teamName,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: kInk,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${record.played} مباراة · ${record.wins} فوز · ${record.losses} خسارة',
                          style: const TextStyle(
                            fontSize: 12,
                            color: kInkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        '${record.tablePoints}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: kPrimary,
                        ),
                      ),
                      const Text(
                        'نقطة',
                        style: TextStyle(fontSize: 10.5, color: kInkSoft),
                      ),
                    ],
                  ),
                  const SizedBox(width: 10),
                  Row(
                    children: <Widget>[
                      for (final bool won in record.recent.reversed.take(3))
                        Padding(
                          padding: const EdgeInsets.only(left: 3),
                          child: ResultDot(won: won),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        if (table.isEmpty)
          const EmptyState(
            icon: Icons.groups,
            title: 'لا توجد فرق',
            message: 'أضف الفرق إلى الموسم لعرضها هنا.',
          ),
      ],
    );
  }
}

class TeamDetailScreen extends StatelessWidget {
  const TeamDetailScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final Team team = store.teamById(teamId);
    final List<LeagueMatch> matches = store.matchesForTeam(teamId);
    final List<LeagueMatch> played =
        matches.where((LeagueMatch m) => m.isPlayed).toList();
    final int wins = played
        .where((LeagueMatch m) => m.winnerTeamId == teamId)
        .length;

    return Scaffold(
      appBar: AppBar(title: Text(team.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: <Widget>[
          SurfaceCard(
            child: Row(
              children: <Widget>[
                TeamBadge(team: team, size: 56),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        team.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: kInk,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${played.length} مباراة لعبت · $wins فوز · ${played.length - wins} خسارة',
                        style: const TextStyle(fontSize: 12.5, color: kInkSoft),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'مباريات الفريق'),
          if (matches.isEmpty)
            const EmptyState(
              icon: Icons.calendar_month,
              title: 'لا توجد مباريات',
              message: 'لم تُجدول مباريات لهذا الفريق في هذا الموسم.',
            )
          else
            for (final LeagueMatch match in matches)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SurfaceCard(
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          match.round,
                          style: const TextStyle(
                            fontSize: 12,
                            color: kInkSoft,
                          ),
                        ),
                      ),
                      Text(
                        match.isPlayed
                            ? (match.winnerTeamId == teamId ? 'فوز' : 'خسارة')
                            : 'قادمة',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: !match.isPlayed
                              ? kInkSoft
                              : (match.winnerTeamId == teamId ? kWin : kLoss),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        match.isPlayed ? match.scoreLabel : formatDate(match.date),
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: kInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
