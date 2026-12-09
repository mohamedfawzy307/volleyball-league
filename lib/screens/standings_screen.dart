import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../logic/standings.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<String> groups = store.seasonGroups;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            const Expanded(
              child: Text(
                'الترتيب',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
            ),
            Pill(label: store.selectedSeason.name, color: kPrimary),
          ],
        ),
        const SizedBox(height: 16),
        if (groups.isEmpty)
          _StandingsCard(
            teams: store.seasonTeams,
            matches: store.seasonMatches,
          )
        else
          for (final String group in groups) ...<Widget>[
            _StandingsCard(
              title: group,
              teams: store.teamsInGroup(group),
              matches: store.matchesInGroup(group),
            ),
            const SizedBox(height: 14),
          ],
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kLine),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'نظام النقاط',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'فوز 3-0 أو 3-1 = 3 نقاط · فوز 3-2 = نقطتان · خسارة 2-3 = نقطة · غير ذلك صفر.\n'
                'عند التساوي: نسبة الأشواط، ثم نسبة النقاط.',
                style: TextStyle(fontSize: 12.5, color: kInkSoft, height: 1.6),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// جدول ترتيب واحد: مسابقة كاملة، أو مجموعة واحدة داخل دور تمهيدي.
class _StandingsCard extends StatelessWidget {
  const _StandingsCard({
    this.title,
    required this.teams,
    required this.matches,
  });

  final String? title;
  final List<Team> teams;
  final List<LeagueMatch> matches;

  @override
  Widget build(BuildContext context) {
    final List<TeamRecord> table = computeStandings(
      teams: teams,
      matches: matches,
    );
    return SurfaceCard(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
      child: Column(
        children: <Widget>[
          if (title != null) ...<Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 0, 6, 10),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 4,
                    height: 16,
                    decoration: BoxDecoration(
                      color: kPrimary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title!,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: kInk,
                      ),
                    ),
                  ),
                  Text(
                    '${teams.length} فرق',
                    style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                  ),
                ],
              ),
            ),
          ],
          const _HeaderRow(),
          const Divider(height: 18, color: kLine),
          if (table.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'لا توجد فرق في هذا الموسم.',
                style: TextStyle(color: kInkSoft),
              ),
            )
          else
            for (int i = 0; i < table.length; i++)
              _StandingRow(rank: i + 1, record: table[i]),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    const TextStyle style = TextStyle(
      fontSize: 11.5,
      fontWeight: FontWeight.w700,
      color: kInkSoft,
    );
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: <Widget>[
          SizedBox(width: 26, child: Text('#', style: style)),
          Expanded(child: Text('الفريق', style: style)),
          SizedBox(
            width: 30,
            child: Text('لعب', textAlign: TextAlign.center, style: style),
          ),
          SizedBox(
            width: 26,
            child: Text('ف', textAlign: TextAlign.center, style: style),
          ),
          SizedBox(
            width: 26,
            child: Text('خ', textAlign: TextAlign.center, style: style),
          ),
          SizedBox(
            width: 46,
            child: Text('أشواط', textAlign: TextAlign.center, style: style),
          ),
          SizedBox(
            width: 34,
            child: Text('نقاط', textAlign: TextAlign.center, style: style),
          ),
        ],
      ),
    );
  }
}

class _StandingRow extends StatelessWidget {
  const _StandingRow({required this.rank, required this.record});

  final int rank;
  final TeamRecord record;

  @override
  Widget build(BuildContext context) {
    final Team team = LeagueStore.instance.teamById(record.teamId);
    final bool top = rank <= 2;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        color: top ? kPrimary.withValues(alpha: 0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 26,
            child: Text(
              '$rank',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: top ? kPrimary : kInkSoft,
              ),
            ),
          ),
          TeamBadge(team: team, size: 28),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              team.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: kInk,
              ),
            ),
          ),
          SizedBox(
            width: 30,
            child: Text(
              '${record.played}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: kInkSoft),
            ),
          ),
          SizedBox(
            width: 26,
            child: Text(
              '${record.wins}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: kInk),
            ),
          ),
          SizedBox(
            width: 26,
            child: Text(
              '${record.losses}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: kInk),
            ),
          ),
          SizedBox(
            width: 46,
            child: Text(
              '${record.setsFor}/${record.setsAgainst}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: kInkSoft),
            ),
          ),
          SizedBox(
            width: 34,
            child: Text(
              '${record.tablePoints}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: kPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
