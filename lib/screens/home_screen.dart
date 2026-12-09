import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../logic/standings.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'match_detail_screen.dart';
import 'tournaments_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    // لو الموسم مقسّم مجموعات، ترتيب الرئيسية يبقى لمجموعة واحدة بس
    // بدل ما يخلط ٢١ فريق في جدول واحد.
    final List<String> groups = store.seasonGroups;
    final bool grouped = groups.isNotEmpty;
    final List<TeamRecord> table = computeStandings(
      teams: grouped ? store.teamsInGroup(groups.first) : store.seasonTeams,
      matches: grouped ? store.matchesInGroup(groups.first) : store.seasonMatches,
    );
    final List<LeagueMatch> upcoming = store.upcomingMatches;
    final List<LeagueMatch> played = store.playedMatches.reversed.toList();
    final List<LeagueVideo> videos = store.seasonVideos.take(2).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 26),
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    'Cairo Volleyball',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: kInk,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    store.selectedSeason.name,
                    style: const TextStyle(fontSize: 13, color: kInkSoft),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    store.feedFromRemote
                        ? 'البيانات من السيرفر · آخر تحديث ${store.feedUpdated ?? "—"}'
                        : 'نسخة مدمجة داخل التطبيق (مفيش اتصال بالسيرفر)',
                    style: const TextStyle(fontSize: 10.5, color: kInkSoft),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _openAbout(context),
              icon: const Icon(Icons.info_outline, color: kInkSoft),
              tooltip: 'عن التطبيق',
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: <Widget>[
            for (final Season season in store.seasons)
              GestureDetector(
                onTap: () => store.setSeason(season.id),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: season.id == store.selectedSeasonId
                        ? kPrimary
                        : kCard,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: season.id == store.selectedSeasonId
                          ? kPrimary
                          : kLine,
                    ),
                  ),
                  child: Text(
                    season.name,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: season.id == store.selectedSeasonId
                          ? Colors.white
                          : kInkSoft,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (upcoming.isNotEmpty) ...<Widget>[
          const SectionHeader(title: 'المباراة القادمة'),
          SurfaceCard(
            onTap: () => _openMatch(context, upcoming.first.id),
            child: Column(
              children: <Widget>[
                Text(
                  '${upcoming.first.round} · ${formatDateTime(upcoming.first.date)}',
                  style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _MiniTeam(
                        team: store.teamById(upcoming.first.homeTeamId),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        '×',
                        style: TextStyle(fontSize: 18, color: kInkSoft),
                      ),
                    ),
                    Expanded(
                      child: _MiniTeam(
                        team: store.teamById(upcoming.first.awayTeamId),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  upcoming.first.venue,
                  style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
        ],
        SectionHeader(
          title: 'ترتيب الموسم',
          subtitle: grouped ? '${groups.first} · أول ٤ فرق' : 'أول ٤ فرق',
        ),
        SurfaceCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Column(
            children: <Widget>[
              for (int i = 0; i < table.length && i < 4; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 18,
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: kInkSoft,
                          ),
                        ),
                      ),
                      TeamBadge(
                        team: store.teamById(table[i].teamId),
                        size: 26,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          table[i].teamName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13.5, color: kInk),
                        ),
                      ),
                      Text(
                        '${table[i].tablePoints} نقطة',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: kPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SectionHeader(title: 'آخر النتائج'),
        if (played.isEmpty)
          const EmptyState(
            icon: Icons.scoreboard,
            title: 'لا نتائج بعد',
            message: 'سجّل نتيجة أي مباراة من صفحة المباريات، وستظهر هنا.',
          )
        else
          for (final LeagueMatch match in played.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SurfaceCard(
                onTap: () => _openMatch(context, match.id),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 11),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        store.teamById(match.homeTeamId).name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 13, color: kInk),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: kPage,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: kLine),
                      ),
                      child: Text(
                        '${match.homeSets} - ${match.awaySets}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: kPrimary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        store.teamById(match.awayTeamId).name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: kInk),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: 8),
        SectionHeader(
          title: 'البطولات',
          action: TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const TournamentsScreen(),
              ),
            ),
            child: const Text('الكل'),
          ),
        ),
        SurfaceCard(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) => const TournamentsScreen(),
            ),
          ),
          child: Row(
            children: <Widget>[
              const Icon(Icons.emoji_events, color: kAccent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${store.seasonTournaments.length} بطولة في هذا الموسم',
                  style: const TextStyle(fontSize: 13.5, color: kInk),
                ),
              ),
              const Icon(Icons.chevron_left, color: kInkSoft, size: 20),
            ],
          ),
        ),
        if (videos.isNotEmpty) ...<Widget>[
          const SizedBox(height: 18),
          const SectionHeader(title: 'أحدث الفيديوهات'),
          for (final LeagueVideo video in videos)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SurfaceCard(
                onTap: video.matchId == null
                    ? null
                    : () => _openMatch(context, video.matchId!),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.play_circle_fill, color: kPrimary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        video.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: kInk),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }

  void _openMatch(BuildContext context, String matchId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => MatchDetailScreen(matchId: matchId),
      ),
    );
  }

  Future<void> _openAbout(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('عن التطبيق'),
        content: const Text(
          'تطبيق متابعة وإدارة دوري الكرة الطايرة.\n\n'
          'النسخة الأولى: المواسم، الفرق، الترتيب، المباريات ونتائجها، البطولات، وروابط فيديوهات المباريات.\n\n'
          'الجدول الحالي هو جدول مباريات الأربعاء ٩ ديسمبر ٢٠٢٦ كما نشرته صفحة منطقة القاهرة للكرة الطائرة. '
          'أي نتيجة أو رابط فيديو تسجّله يُحفظ على هذا الجهاز فقط، ولا يُرسل إلى أي خادم.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _confirmReset(context);
            },
            child: const Text('إعادة ضبط البيانات'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(backgroundColor: kPrimary),
            child: const Text('تم'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('إعادة الضبط'),
        content: const Text('ستُحذف كل النتائج وروابط الفيديو التي سجّلتها وتعود البيانات التجريبية.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('إعادة الضبط'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await LeagueStore.instance.resetAll();
    }
  }
}

class _MiniTeam extends StatelessWidget {
  const _MiniTeam({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TeamBadge(team: team, size: 38),
        const SizedBox(height: 6),
        Text(
          team.name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: kInk,
          ),
        ),
      ],
    );
  }
}
