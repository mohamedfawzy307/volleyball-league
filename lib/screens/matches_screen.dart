import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'match_detail_screen.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<LeagueMatch> all = store.seasonMatches;
    final List<LeagueMatch> shown = switch (_filter) {
      1 => all
          .where((LeagueMatch m) =>
              m.phase == MatchPhase.upcoming ||
              m.phase == MatchPhase.postponed)
          .toList(),
      2 => all
          .where((LeagueMatch m) =>
              m.phase == MatchPhase.played ||
              m.phase == MatchPhase.ended ||
              m.phase == MatchPhase.cancelled)
          .toList(),
      _ => all,
    };

    final Map<String, List<LeagueMatch>> byRound = <String, List<LeagueMatch>>{};
    for (final LeagueMatch match in shown) {
      byRound.putIfAbsent(match.round, () => <LeagueMatch>[]).add(match);
    }
    final List<String> rounds = byRound.keys.toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            const Expanded(
              child: Text(
                'المباريات',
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
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: <Widget>[
            _FilterChip(
              label: 'الكل',
              selected: _filter == 0,
              onTap: () => setState(() => _filter = 0),
            ),
            _FilterChip(
              label: 'قادمة',
              selected: _filter == 1,
              onTap: () => setState(() => _filter = 1),
            ),
            _FilterChip(
              label: 'منتهية',
              selected: _filter == 2,
              onTap: () => setState(() => _filter = 2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (rounds.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: EmptyState(
              icon: Icons.calendar_month,
              title: 'لا توجد مباريات',
              message: 'لا توجد مباريات في هذا الموسم بهذا الفلتر.',
            ),
          ),
        for (final String round in rounds) ...<Widget>[
          SectionHeader(title: round, subtitle: '${byRound[round]!.length} مباريات'),
          for (final LeagueMatch match in byRound[round]!)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _MatchCard(match: match),
            ),
        ],
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? kPrimary : kCard,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? kPrimary : kLine),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : kInkSoft,
          ),
        ),
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  const _MatchCard({required this.match});

  final LeagueMatch match;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final Team home = store.teamById(match.homeTeamId);
    final Team away = store.teamById(match.awayTeamId);
    final bool hasVideo = store.videosForMatch(match.id).isNotEmpty;

    return SurfaceCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => MatchDetailScreen(matchId: match.id),
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  // المباراة الملغاة مالهاش توقيت مطبوع، فبنعرض التاريخ بس.
                  match.isCancelled
                      ? formatDate(match.date)
                      : '${formatDate(match.date)} · ${formatTime(match.date)}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                ),
              ),
              const SizedBox(width: 6),
              if (match.isPostponed) ...<Widget>[
                const _Chip(label: 'مؤجل', color: kAccent),
                const SizedBox(width: 4),
              ],
              if (match.isCancelled) ...<Widget>[
                const _Chip(label: 'ملغى', color: kDanger),
                const SizedBox(width: 4),
              ],
              _PhaseChip(match: match),
              const SizedBox(width: 6),
              if (hasVideo)
                const Padding(
                  padding: EdgeInsets.only(left: 6),
                  child: Icon(Icons.play_circle_fill, size: 15, color: kAccent),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              TeamBadge(team: home, size: 30),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  home.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: kInk,
                  ),
                ),
              ),
              _ScoreBox(match: match, home: true),
              const SizedBox(width: 6),
              _ScoreBox(match: match, home: false),
              Expanded(
                child: Text(
                  away.name,
                  maxLines: 2,
                  textAlign: TextAlign.left,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                    color: kInk,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TeamBadge(team: away, size: 30),
            ],
          ),
          // الملعب في سطر لوحده: اسم الملعب بيتعرض كامل ومش بيتقصّر بـ«...».
          // المباراة الملغاة مالهاش ملعب مطبوع، فالسطر بيتخفي بدل ما يبان فاضي.
          if (match.venue.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                const Icon(Icons.place_outlined, size: 13, color: kInkSoft),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    match.venue,
                    style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// شريحة حالة المباراة: «انتهت + النتيجة» لو فيه نتيجة حقيقية،
/// وغير كده «النتيجة لم تحدد بعد» — للمباريات اللي معادها عدّى من غير
/// نتيجة واللي لسه هتلعب، من غير ما نلمس المعاد أو نخفي المباراة.
/// المباراة المؤجلة بتاخد شريحة «مؤجل» جنبها، ونتيجتها بتفضل
/// «النتيجة لم تحدد بعد».
class _PhaseChip extends StatelessWidget {
  const _PhaseChip({required this.match});

  final LeagueMatch match;

  @override
  Widget build(BuildContext context) {
    final (String label, Color color) = match.phase == MatchPhase.played
        ? ('انتهت ${match.scoreLabel}', kPrimary)
        : ('النتيجة لم تحدد بعد', kInkSoft);
    return _Chip(label: label, color: color);
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  const _ScoreBox({required this.match, required this.home});

  final LeagueMatch match;
  final bool home;

  @override
  Widget build(BuildContext context) {
    final int value = home ? match.homeSets : match.awaySets;
    final bool winner = match.isPlayed && match.winnerTeamId ==
        (home ? match.homeTeamId : match.awayTeamId);
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: match.isPlayed
            ? (winner ? kPrimary : kLine.withValues(alpha: 0.5))
            : kLine.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        match.isPlayed ? '$value' : '·',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: match.isPlayed && winner ? Colors.white : kInkSoft,
        ),
      ),
    );
  }
}
