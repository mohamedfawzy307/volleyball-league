# -*- coding: utf-8 -*-
"""شاشة الفريق: كل المراحل السنية للنادي، + حالة المباراة من التاريخ الحقيقي."""
import io

# ============ 1) المخزن: كل مواسم النادي ============
p = 'lib/data/league_store.dart'
s = io.open(p, encoding='utf-8').read()
anchor = """  /// مجموعات الموسم المختار بترتيب ظهورها في الـfeed."""
assert anchor in s
addition = """  /// كل المراحل السنية اللي النادي ده بيلعب فيها (بنفس الاسم)، الموسم المختار الأول.
  List<ClubEntry> clubEntries(String clubName) {
    final List<ClubEntry> out = <ClubEntry>[];
    for (final Season season in seasons) {
      Team? found;
      final List<LeagueMatch> seasonMatchesForClub = <LeagueMatch>[];
      for (final LeagueMatch m in matches) {
        if (m.seasonId != season.id) continue;
        final Team home = teamById(m.homeTeamId);
        final Team away = teamById(m.awayTeamId);
        if (home.name == clubName) found ??= home;
        if (away.name == clubName) found ??= away;
        if (home.name == clubName || away.name == clubName) {
          seasonMatchesForClub.add(m);
        }
      }
      if (found == null || seasonMatchesForClub.isEmpty) continue;
      seasonMatchesForClub
          .sort((LeagueMatch a, LeagueMatch b) => a.date.compareTo(b.date));
      out.add(ClubEntry(
        season: season,
        team: found,
        matches: seasonMatchesForClub,
      ));
    }
    out.sort((ClubEntry a, ClubEntry b) {
      if (a.season.id == selectedSeasonId) return -1;
      if (b.season.id == selectedSeasonId) return 1;
      return 0;
    });
    return out;
  }

  /// مجموعات الموسم المختار بترتيب ظهورها في الـfeed."""
s = s.replace(anchor, addition, 1)
io.open(p, 'w', encoding='utf-8').write(s)
print('store ok')

# ============ 2) نموذج ClubEntry ============
p = 'lib/data/league_store.dart'
s = io.open(p, encoding='utf-8').read()
if 'class ClubEntry' not in s:
    s = s.rstrip() + """

/// مرحلة سنية واحدة لنادي معيّن: الموسم + فريقه فيه + مبارياته.
class ClubEntry {
  ClubEntry({
    required this.season,
    required this.team,
    required this.matches,
  });

  final Season season;
  final Team team;
  final List<LeagueMatch> matches;
}
"""
    io.open(p, 'w', encoding='utf-8').write(s)
print('clubentry ok')

# ============ 3) شاشة المباريات: الفلاتر وحالة كل مباراة ============
p = 'lib/screens/matches_screen.dart'
s = io.open(p, encoding='utf-8').read()
old = """      1 => all.where((LeagueMatch m) => !m.isPlayed).toList(),
      2 => all.where((LeagueMatch m) => m.isPlayed).toList(),"""
new = """      1 => all.where((LeagueMatch m) => m.phase == MatchPhase.upcoming).toList(),
      2 => all.where((LeagueMatch m) => m.phase != MatchPhase.upcoming).toList(),"""
assert old in s
s = s.replace(old, new, 1)

old = """                style: const TextStyle(fontSize: 11.5, color: kInkSoft),
              ),
              const Spacer(),
              if (hasVideo)"""
new = """                style: const TextStyle(fontSize: 11.5, color: kInkSoft),
              ),
              const Spacer(),
              _PhaseChip(match: match),
              const SizedBox(width: 6),
              if (hasVideo)"""
assert old in s
s = s.replace(old, new, 1)

old = """class _ScoreBox extends StatelessWidget {"""
new = """/// شريحة حالة المباراة: النتيجة لو فيه نتيجة، «منتهية» لو معادها عدّى، «قادمة» غير كده.
class _PhaseChip extends StatelessWidget {
  const _PhaseChip({required this.match});

  final LeagueMatch match;

  @override
  Widget build(BuildContext context) {
    final (String label, Color color) = switch (match.phase) {
      MatchPhase.played => ('انتهت ${match.scoreLabel}', kPrimary),
      MatchPhase.ended => ('منتهية', kInkSoft),
      MatchPhase.upcoming => ('قادمة', kAccent),
    };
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

class _ScoreBox extends StatelessWidget {"""
assert old in s
s = s.replace(old, new, 1)

old = """      child: Text(
        match.isPlayed ? '$value' : '-',"""
new = """      child: Text(
        match.isPlayed ? '$value' : '·',"""
assert old in s
s = s.replace(old, new, 1)
io.open(p, 'w', encoding='utf-8').write(s)
print('matches ok')
