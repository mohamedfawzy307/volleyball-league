# -*- coding: utf-8 -*-
import io

path = 'lib/screens/standings_screen.dart'
src = io.open(path, encoding='utf-8').read()

start_marker = "    final LeagueStore store = LeagueStore.instance;\n"
end_marker = "        const SizedBox(height: 14),\n        Container(\n          padding: const EdgeInsets.all(14),"

start = src.index(start_marker)
end = src.index(end_marker)

new_body = """    final LeagueStore store = LeagueStore.instance;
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
"""

src = src[:start] + new_body + src[end:]

card = """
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

class _HeaderRow extends StatelessWidget {"""

src = src.replace("\nclass _HeaderRow extends StatelessWidget {", card, 1)

io.open(path, 'w', encoding='utf-8').write(src)
print('ok', len(src))
