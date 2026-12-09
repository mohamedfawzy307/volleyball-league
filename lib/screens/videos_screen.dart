import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/league_store.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'match_detail_screen.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<LeagueVideo> videos = store.seasonVideos;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            const Expanded(
              child: Text(
                'الفيديوهات',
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
        const SizedBox(height: 14),
        if (videos.isEmpty)
          const EmptyState(
            icon: Icons.play_circle_fill,
            title: 'لا توجد فيديوهات',
            message:
                'افتح أي مباراة وأضف رابط الفيديو، وسيظهر هنا مع بقية فيديوهات الموسم.',
          )
        else
          for (final LeagueVideo video in videos)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _VideoCard(video: video),
            ),
      ],
    );
  }
}

class _VideoCard extends StatelessWidget {
  const _VideoCard({required this.video});

  final LeagueVideo video;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final LeagueMatch? match = store.matchById(video.matchId);
    final bool hasUrl = video.url.isNotEmpty;
    final String subtitle = match == null
        ? 'فيديو'
        : '${store.teamById(match.homeTeamId).name} × ${store.teamById(match.awayTeamId).name} · ${match.round}';

    return SurfaceCard(
      onTap: () {
        if (hasUrl) {
          _open(context, video.url);
        } else if (match != null) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  MatchDetailScreen(matchId: match.id),
            ),
          );
        }
      },
      padding: const EdgeInsets.all(12),
      child: Row(
        children: <Widget>[
          Container(
            width: 64,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kPrimaryDark,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.play_arrow, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  video.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: kInk,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11.5, color: kInkSoft),
                ),
                const SizedBox(height: 6),
                Text(
                  hasUrl ? 'اضغط للمشاهدة' : 'لا يوجد رابط بعد — اضغط للإضافة',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: hasUrl ? kPrimary : kAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _open(BuildContext context, String url) async {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null) return;
    final bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذّر فتح الرابط')),
      );
    }
  }
}
