import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../logic/standings.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'match_detail_screen.dart';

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
                        const SizedBox(height: 3),
                        Text(
                          _stagesLabel(store, record.teamName),
                          style: const TextStyle(fontSize: 11, color: kAccent),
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

  String _stagesLabel(LeagueStore store, String clubName) {
    final int count = store.clubEntries(clubName).length;
    if (count <= 1) return 'مرحلة سنية واحدة';
    return 'بيلعب في $count مراحل سنية';
  }
}

/// صفحة الفريق: كل المراحل السنية اللي النادي بيلعب فيها، الموسم المختار الأول،
/// وكل مرحلة فيها مبارياتها اللي تفتح على تفاصيل المباراة.
class TeamDetailScreen extends StatelessWidget {
  const TeamDetailScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final Team team = store.teamById(teamId);
    final List<ClubEntry> entries = store.clubEntries(team.name);
    final int totalMatches =
        entries.fold<int>(0, (int sum, ClubEntry e) => sum + e.matches.length);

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
                        '${entries.length} مرحلة سنية · $totalMatches مباراة',
                        style: const TextStyle(fontSize: 12.5, color: kInkSoft),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (entries.isEmpty)
            const EmptyState(
              icon: Icons.calendar_month,
              title: 'لا توجد مباريات',
              message: 'لم تُجدول مباريات لهذا الفريق.',
            )
          else
            for (final ClubEntry entry in entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _SeasonBlock(entry: entry),
              ),
        ],
      ),
    );
  }
}

class _SeasonBlock extends StatelessWidget {
  const _SeasonBlock({required this.entry});

  final ClubEntry entry;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final bool selected = store.selectedSeasonId == entry.season.id;
    final int wins = entry.matches
        .where((LeagueMatch m) =>
            m.isPlayed && m.winnerTeamId == entry.team.id)
        .length;
    final int played = entry.matches.where((LeagueMatch m) => m.isPlayed).length;

    return SurfaceCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          InkWell(
            onTap: () async {
              await store.setSeason(entry.season.id);
              if (context.mounted) Navigator.of(context).pop();
            },
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    entry.season.name,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: kInk,
                    ),
                  ),
                ),
                if (selected)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Pill(label: 'المرحلة المختارة', color: kPrimary),
                  ),
                const Icon(Icons.chevron_left, size: 18, color: kInkSoft),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${entry.matches.length} مباراة · $played لعبت · $wins فوز',
            style: const TextStyle(fontSize: 11.5, color: kInkSoft),
          ),
          const Divider(height: 16, color: kLine),
          for (final LeagueMatch match in entry.matches)
            InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      MatchDetailScreen(matchId: match.id),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${match.round} · ${_opponent(store, match, entry.team.id)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, color: kInk),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatDate(match.date),
                      style: const TextStyle(fontSize: 11, color: kInkSoft),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      match.statusLabel,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: switch (match.phase) {
                          MatchPhase.played => kPrimary,
                          MatchPhase.ended => kInkSoft,
                          MatchPhase.postponed => kAccent,
                          MatchPhase.cancelled => kDanger,
                          MatchPhase.upcoming => kAccent,
                        },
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

  String _opponent(LeagueStore store, LeagueMatch match, String teamId) {
    final String otherId =
        match.homeTeamId == teamId ? match.awayTeamId : match.homeTeamId;
    return 'ضد ${store.teamById(otherId).name}';
  }
}
