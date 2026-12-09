import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/league_store.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';

class MatchDetailScreen extends StatelessWidget {
  const MatchDetailScreen({super.key, required this.matchId});

  final String matchId;

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    return AnimatedBuilder(
      animation: store,
      builder: (BuildContext context, Widget? child) {
        final LeagueMatch? match = store.matchById(matchId);
        if (match == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('المباراة')),
            body: const Center(child: Text('المباراة غير موجودة')),
          );
        }
        final Team home = store.teamById(match.homeTeamId);
        final Team away = store.teamById(match.awayTeamId);
        final List<LeagueVideo> videos = store.videosForMatch(match.id);

        return Scaffold(
          appBar: AppBar(title: Text('${home.name} × ${away.name}')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
            children: <Widget>[
              SurfaceCard(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
                child: Column(
                  children: <Widget>[
                    Text(
                      match.isCancelled
                          ? '${match.round} · ${formatDate(match.date)}'
                          : '${match.round} · ${formatDate(match.date)} · ${formatTime(match.date)}',
                      style: const TextStyle(fontSize: 12, color: kInkSoft),
                    ),
                    if (match.isPostponed) ...<Widget>[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: kAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                              color: kAccent.withValues(alpha: 0.40)),
                        ),
                        child: const Text(
                          'مؤجل',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: kAccent,
                          ),
                        ),
                      ),
                    ],
                    if (match.isCancelled) ...<Widget>[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: kDanger.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                              color: kDanger.withValues(alpha: 0.40)),
                        ),
                        child: const Text(
                          'ملغى',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: kDanger,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    Row(
                      children: <Widget>[
                        Expanded(child: _Side(team: home, won: match.winnerTeamId == home.id, isWinner: match.isPlayed && match.winnerTeamId == home.id)),
                        _BigScore(match: match),
                        Expanded(child: _Side(team: away, won: match.winnerTeamId == away.id, isWinner: match.isPlayed && match.winnerTeamId == away.id)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (match.isPlayed)
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        alignment: WrapAlignment.center,
                        children: <Widget>[
                          for (final SetScore set in match.sets)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: kPage,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: kLine),
                              ),
                              child: Text(
                                '${set.home}-${set.away}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                  color: kInk,
                                ),
                              ),
                            ),
                        ],
                      )
                    else
                      const Text(
                        'النتيجة لم تحدد بعد',
                        style: TextStyle(fontSize: 13, color: kInkSoft),
                      ),
                    if (match.venue.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 10),
                      Text(
                        match.venue,
                        style: const TextStyle(fontSize: 12, color: kInkSoft),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _openResultDialog(context, match),
                      icon: const Icon(Icons.edit_note, size: 20),
                      label: Text(match.isPlayed ? 'تعديل النتيجة' : 'تسجيل النتيجة'),
                      style: FilledButton.styleFrom(
                        backgroundColor: kPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                    ),
                  ),
                  if (match.isPlayed) ...<Widget>[
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: () => _confirmClear(context, match),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 13, horizontal: 14),
                        foregroundColor: kLoss,
                        side: const BorderSide(color: kLine),
                      ),
                      child: const Text('مسح'),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: 'فيديوهات المباراة',
                subtitle: videos.isEmpty ? null : '${videos.length} فيديو',
                action: TextButton.icon(
                  onPressed: () => _openVideoDialog(context, match),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('إضافة رابط'),
                ),
              ),
              if (videos.isEmpty)
                const EmptyState(
                  icon: Icons.play_circle_fill,
                  title: 'لا يوجد فيديو',
                  message:
                      'أضف رابط فيديو المباراة (يوتيوب أو غيره) ليظهر هنا وفي صفحة الفيديوهات.',
                )
              else
                for (final LeagueVideo video in videos)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _VideoTile(
                      video: video,
                      onDelete: () => store.removeVideo(video.id),
                      onEdit: () => _openVideoDialog(context, match,
                          existing: video),
                    ),
                  ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openResultDialog(BuildContext context, LeagueMatch match) async {
    final List<SetScore>? result = await showDialog<List<SetScore>>(
      context: context,
      builder: (BuildContext context) => _ResultDialog(match: match),
    );
    if (result == null) return;
    await LeagueStore.instance.saveResult(match.id, result);
  }

  Future<void> _confirmClear(BuildContext context, LeagueMatch match) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('مسح النتيجة'),
        content: const Text('هل تريد مسح نتيجة هذه المباراة؟ سيُعاد ترتيب الفرق.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('مسح'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await LeagueStore.instance.clearResult(match.id);
    }
  }

  Future<void> _openVideoDialog(
    BuildContext context,
    LeagueMatch match, {
    LeagueVideo? existing,
  }) async {
    final _VideoInput? input = await showDialog<_VideoInput>(
      context: context,
      builder: (BuildContext context) => _VideoDialog(existing: existing),
    );
    if (input == null) return;
    final LeagueStore store = LeagueStore.instance;
    if (existing == null) {
      await store.addVideo(
        title: input.title,
        url: input.url,
        matchId: match.id,
      );
    } else {
      await store.updateVideoUrl(existing.id, input.url);
    }
  }
}

class _Side extends StatelessWidget {
  const _Side({
    required this.team,
    required this.won,
    required this.isWinner,
  });

  final Team team;
  final bool won;
  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TeamBadge(team: team, size: 52),
        const SizedBox(height: 8),
        Text(
          team.name,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isWinner ? FontWeight.w700 : FontWeight.w500,
            color: kInk,
          ),
        ),
      ],
    );
  }
}

class _BigScore extends StatelessWidget {
  const _BigScore({required this.match});

  final LeagueMatch match;

  @override
  Widget build(BuildContext context) {
    if (!match.isPlayed) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          '×',
          style: TextStyle(fontSize: 26, color: kInkSoft),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        '${match.homeSets} - ${match.awaySets}',
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: kPrimary,
          height: 1,
        ),
      ),
    );
  }
}

class _VideoTile extends StatelessWidget {
  const _VideoTile({
    required this.video,
    required this.onDelete,
    required this.onEdit,
  });

  final LeagueVideo video;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final bool hasUrl = video.url.isNotEmpty;
    return SurfaceCard(
      onTap: hasUrl ? () => _open(context, video.url) : onEdit,
      child: Row(
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: kAccent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.play_arrow, color: kAccent),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  video.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: kInk,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  hasUrl ? video.url : 'لا يوجد رابط بعد — اضغط للإضافة',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: hasUrl ? kInkSoft : kAccent,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, size: 20, color: kInkSoft),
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

class _ResultDialog extends StatefulWidget {
  const _ResultDialog({required this.match});

  final LeagueMatch match;

  @override
  State<_ResultDialog> createState() => _ResultDialogState();
}

class _ResultDialogState extends State<_ResultDialog> {
  late final List<TextEditingController> _home;
  late final List<TextEditingController> _away;
  String? _error;

  @override
  void initState() {
    super.initState();
    _home = List<TextEditingController>.generate(
      5,
      (int i) => TextEditingController(
        text: i < widget.match.sets.length ? '${widget.match.sets[i].home}' : '',
      ),
    );
    _away = List<TextEditingController>.generate(
      5,
      (int i) => TextEditingController(
        text: i < widget.match.sets.length ? '${widget.match.sets[i].away}' : '',
      ),
    );
  }

  @override
  void dispose() {
    for (final TextEditingController c in _home) {
      c.dispose();
    }
    for (final TextEditingController c in _away) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final List<SetScore> sets = <SetScore>[];
    for (int i = 0; i < 5; i++) {
      final String h = _home[i].text.trim();
      final String a = _away[i].text.trim();
      if (h.isEmpty && a.isEmpty) continue;
      final int? hv = int.tryParse(h);
      final int? av = int.tryParse(a);
      if (hv == null || av == null || hv < 0 || av < 0) {
        setState(() => _error = 'أدخل أرقامًا صحيحة لكل شوط بدأته.');
        return;
      }
      if (hv == av) {
        setState(() => _error = 'لا يمكن أن ينتهي الشوط بالتعادل.');
        return;
      }
      sets.add(SetScore(home: hv, away: av));
    }
    if (sets.isEmpty) {
      setState(() => _error = 'أدخل نتيجة شوط واحد على الأقل.');
      return;
    }
    final int homeSets = sets.where((SetScore s) => s.home > s.away).length;
    final int awaySets = sets.where((SetScore s) => s.away > s.home).length;
    if (homeSets == awaySets) {
      setState(() => _error = 'النتيجة غير مكتملة: يجب أن يفوز فريق بالمباراة.');
      return;
    }
    Navigator.of(context).pop(sets);
  }

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final String homeName = store.teamById(widget.match.homeTeamId).name;
    final String awayName = store.teamById(widget.match.awayTeamId).name;
    return AlertDialog(
      title: const Text('نتيجة المباراة'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    homeName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 34),
                Expanded(
                  child: Text(
                    awayName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (int i = 0; i < 5; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: <Widget>[
                    Text(
                      'الشوط ${i + 1}',
                      style: const TextStyle(fontSize: 12, color: kInkSoft),
                    ),
                    const Spacer(),
                    _ScoreField(controller: _home[i]),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Text('-', style: TextStyle(color: kInkSoft)),
                    ),
                    _ScoreField(controller: _away[i]),
                  ],
                ),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  _error!,
                  style: const TextStyle(fontSize: 12, color: kLoss),
                ),
              ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(backgroundColor: kPrimary),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}

class _ScoreField extends StatelessWidget {
  const _ScoreField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.symmetric(vertical: 8),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

class _VideoInput {
  const _VideoInput({required this.title, required this.url});

  final String title;
  final String url;
}

class _VideoDialog extends StatefulWidget {
  const _VideoDialog({this.existing});

  final LeagueVideo? existing;

  @override
  State<_VideoDialog> createState() => _VideoDialogState();
}

class _VideoDialogState extends State<_VideoDialog> {
  late final TextEditingController _title;
  late final TextEditingController _url;
  String? _error;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.existing?.title ?? '');
    _url = TextEditingController(text: widget.existing?.url ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _url.dispose();
    super.dispose();
  }

  void _submit() {
    final String url = _url.text.trim();
    if (url.isEmpty || !url.startsWith('http')) {
      setState(() => _error = 'أدخل رابطًا يبدأ بـ http');
      return;
    }
    final String title =
        _title.text.trim().isEmpty ? 'فيديو المباراة' : _title.text.trim();
    Navigator.of(context).pop(_VideoInput(title: title, url: url));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('رابط الفيديو'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TextField(
            controller: _title,
            decoration: const InputDecoration(
              labelText: 'عنوان الفيديو',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _url,
            keyboardType: TextInputType.url,
            textDirection: TextDirection.ltr,
            decoration: const InputDecoration(
              labelText: 'https://…',
              border: OutlineInputBorder(),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _error!,
                style: const TextStyle(fontSize: 12, color: kLoss),
              ),
            ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(backgroundColor: kPrimary),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}
