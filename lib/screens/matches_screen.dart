import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../logic/match_filters.dart';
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

  /// فلتر الفريق: معرّف الفريق، أو null لو مفيش فلتر فريق.
  String? _teamId;

  /// فلتر الملعب: اسم الملعب زي ما هو مطبوع في الـfeed، أو null.
  String? _venue;

  void _clearPickerFilters() => setState(() {
        _teamId = null;
        _venue = null;
      });

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<LeagueMatch> all = store.seasonMatches;
    final List<LeagueMatch> byStatus = switch (_filter) {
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
    // لو الموسم اتغيّر والفلتر بتاع مرحلة تانية، الفلتر ده مش بيتطبق:
    // بنحسبه من مباريات المرحلة الحالية بدل ما نعرض قائمة فاضية.
    final List<String> stageVenues = venuesOf(all);
    final String? teamFilter = _teamId != null &&
            all.any((LeagueMatch m) =>
                m.homeTeamId == _teamId || m.awayTeamId == _teamId)
        ? _teamId
        : null;
    final String? venueFilter =
        _venue != null && stageVenues.contains(_venue) ? _venue : null;
    final bool hasPickerFilter = teamFilter != null || venueFilter != null;
    // فلتر الفريق والملعب بيشتغلوا فوق فلتر الحالة، مش بدله.
    final List<LeagueMatch> shown =
        filterMatches(byStatus, teamId: teamFilter, venue: venueFilter);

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
        _filterBar(store, all, shown.length, teamFilter, venueFilter),
        const SizedBox(height: 4),
        if (rounds.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: EmptyState(
              icon: Icons.calendar_month,
              title: 'لا توجد مباريات',
              message: hasPickerFilter
                  ? 'مفيش مباريات مطابقة للفريق أو الملعب المختار في هذا الفلتر.'
                  : 'لا توجد مباريات في هذا الموسم بهذا الفلتر.',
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

  /// شريط الفلاتر: زرار الفريق وزرار الملعب، وسطر بيبيّن عدد المباريات
  /// بعد الفلترة مع «مسح الفلاتر» — الفلتر كله بيتشال بضغطة واحدة.
  Widget _filterBar(
    LeagueStore store,
    List<LeagueMatch> all,
    int shownCount,
    String? teamId,
    String? venue,
  ) {
    final String teamLabel = teamId == null ? 'الفريق' : store.teamById(teamId).name;
    final bool active = teamId != null || venue != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: _PickerButton(
                id: 'team',
                icon: Icons.people_outline,
                label: teamLabel,
                active: teamId != null,
                onTap: () => _pickTeam(store, all),
                onClear: () => setState(() => _teamId = null),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _PickerButton(
                id: 'venue',
                icon: Icons.place_outlined,
                label: venue ?? 'الملعب',
                active: venue != null,
                onTap: () => _pickVenue(all, venue),
                onClear: () => setState(() => _venue = null),
              ),
            ),
          ],
        ),
        if (active)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: <Widget>[
                Text(
                  matchesCountLabel(shownCount),
                  key: const ValueKey<String>('filter-count'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: kPrimary,
                  ),
                ),
                const Spacer(),
                _FilterChip(
                  label: 'مسح الفلاتر',
                  selected: false,
                  onTap: _clearPickerFilters,
                ),
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _pickTeam(LeagueStore store, List<LeagueMatch> all) async {
    final List<_PickItem> items = <_PickItem>[
      for (final Team team in store.seasonTeams)
        _PickItem(
          value: team.id,
          label: team.name,
          count: teamMatchesCount(all, team.id),
        ),
    ];
    final String? picked = await _showPicker(
      title: 'اختر فريق',
      searchHint: 'دوّر على فريق',
      allLabel: 'كل الفرق',
      allCount: all.length,
      items: items,
      current: _teamId,
    );
    if (!mounted || picked == null) return;
    setState(() => _teamId = picked.isEmpty ? null : picked);
  }

  Future<void> _pickVenue(List<LeagueMatch> all, String? current) async {
    final List<_PickItem> items = <_PickItem>[
      for (final String venue in venuesOf(all))
        _PickItem(
          value: venue,
          label: venue,
          count: all.where((LeagueMatch m) => m.venue == venue).length,
        ),
    ];
    final String? picked = await _showPicker(
      title: 'اختر ملعب',
      searchHint: 'دوّر على ملعب',
      allLabel: 'كل الملاعب',
      allCount: all.length,
      items: items,
      current: current,
    );
    if (!mounted || picked == null) return;
    setState(() => _venue = picked.isEmpty ? null : picked);
  }

  Future<String?> _showPicker({
    required String title,
    required String searchHint,
    required String allLabel,
    required int allCount,
    required List<_PickItem> items,
    required String? current,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: kCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (BuildContext sheetContext) => _PickerSheet(
        title: title,
        searchHint: searchHint,
        allLabel: allLabel,
        allCount: allCount,
        items: items,
        current: current,
      ),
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

/// زرار فلتر في شريط المباريات: بيعرض اسم الفلتر الحالي، ولما يكون شغال
/// بياخد لون التطبيق ومعاه علامة «×» بتشيل الفلتر ده لوحده بضغطة.
class _PickerButton extends StatelessWidget {
  const _PickerButton({
    required this.id,
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
    required this.onClear,
  });

  /// معرّف الزرار ('team' أو 'venue') عشان المفاتيح في الاختبارات.
  final String id;
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final Color color = active ? kPrimary : kInkSoft;
    return GestureDetector(
      key: ValueKey<String>('filter-$id'),
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: active ? kPrimary.withValues(alpha: 0.08) : kCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? kPrimary : kLine),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
            if (active)
              GestureDetector(
                key: ValueKey<String>('clear-$id'),
                onTap: onClear,
                child: Padding(
                  padding: const EdgeInsets.only(right: 2, left: 4),
                  child: Icon(Icons.close, size: 15, color: color),
                ),
              )
            else
              Icon(Icons.keyboard_arrow_down, size: 16, color: color),
          ],
        ),
      ),
    );
  }
}

/// عنصر واحد في قائمة الاختيار: الفريق أو الملعب وعدد مبارياته.
class _PickItem {
  const _PickItem({
    required this.value,
    required this.label,
    required this.count,
  });

  final String value;
  final String label;
  final int count;
}

/// شيت اختيار الفريق أو الملعب: بحث فوق قائمة طويلة، وأول سطر «الكل»
/// اللي بيرجّع الفلتر زي ما كان.
class _PickerSheet extends StatefulWidget {
  const _PickerSheet({
    required this.title,
    required this.searchHint,
    required this.allLabel,
    required this.allCount,
    required this.items,
    required this.current,
  });

  final String title;
  final String searchHint;
  final String allLabel;
  final int allCount;
  final List<_PickItem> items;
  final String? current;

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  final TextEditingController _query = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<_PickItem> items = _q.isEmpty
        ? widget.items
        : widget.items
            .where((_PickItem i) => i.label.contains(_q))
            .toList();
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.72,
      child: Column(
        children: <Widget>[
          const SizedBox(height: 8),
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: kLine,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: kInk,
                    ),
                  ),
                ),
                if (widget.current != null)
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(''),
                    child: const Text(
                      'مسح',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: kDanger,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              controller: _query,
              onChanged: (String value) => setState(() => _q = value.trim()),
              style: const TextStyle(fontSize: 13.5),
              decoration: InputDecoration(
                isDense: true,
                hintText: widget.searchHint,
                hintStyle: const TextStyle(fontSize: 13, color: kInkSoft),
                prefixIcon: const Icon(Icons.search, size: 18, color: kInkSoft),
                filled: true,
                fillColor: kPage,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: kLine),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: kLine),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 16),
              children: <Widget>[
                _tile(
                  value: '',
                  label: widget.allLabel,
                  count: widget.allCount,
                  active: widget.current == null,
                ),
                for (final _PickItem item in items)
                  _tile(
                    value: item.value,
                    label: item.label,
                    count: item.count,
                    active: widget.current == item.value,
                  ),
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'مفيش نتائج للبحث ده',
                        style: TextStyle(fontSize: 13, color: kInkSoft),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile({
    required String value,
    required String label,
    required int count,
    required bool active,
  }) {
    return ListTile(
      key: ValueKey<String>('pick-$value'),
      dense: true,
      selected: active,
      selectedTileColor: kPrimary.withValues(alpha: 0.06),
      onTap: () => Navigator.of(context).pop(value),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 13.5,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          color: active ? kPrimary : kInk,
        ),
      ),
      trailing: Text(
        '$count',
        style: const TextStyle(fontSize: 12, color: kInkSoft),
      ),
    );
  }
}
