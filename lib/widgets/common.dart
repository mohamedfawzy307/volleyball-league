import 'package:material_ui/material_ui.dart';

import '../models/league.dart';
import '../theme.dart';

const List<String> _arabicMonths = <String>[
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

String formatDate(DateTime date) =>
    '${date.day} ${_arabicMonths[date.month - 1]} ${date.year}';

String formatTime(DateTime date) {
  final int hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final String minute = date.minute.toString().padLeft(2, '0');
  final String period = date.hour < 12 ? 'ص' : 'م';
  return '$hour:$minute $period';
}

String formatDateTime(DateTime date) =>
    '${formatDate(date)} — ${formatTime(date)}';

/// شارة الفريق: دائرة بلون الفريق وحرف الاسم الأول.
class TeamBadge extends StatelessWidget {
  const TeamBadge({super.key, required this.team, this.size = 36});

  final Team team;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Color color = Color(team.colorValue);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.35), width: 2),
      ),
      child: Text(
        team.name.substring(0, 1),
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: kInk,
                  ),
                ),
                if (subtitle case final String sub)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      sub,
                      style: const TextStyle(fontSize: 12.5, color: kInkSoft),
                    ),
                  ),
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 20),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kLine),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 40, color: kInkSoft),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kInk,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: kInkSoft, height: 1.5),
          ),
        ],
      ),
    );
  }
}

/// مؤشر فوز/خسارة صغير.
class ResultDot extends StatelessWidget {
  const ResultDot({super.key, required this.won});

  final bool won;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: (won ? kWin : kLoss).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        won ? 'ف' : 'خ',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: won ? kWin : kLoss,
        ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill({
    super.key,
    required this.label,
    this.color = kPrimary,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null)
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Icon(icon, size: 13, color: color),
            ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// تنبيه صغير بأن البيانات المعروضة بيانات تجريبية.
class SampleDataNote extends StatelessWidget {
  const SampleDataNote({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: kAccent.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAccent.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.info_outline, size: 16, color: kAccent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text ??
                  'البيانات المعروضة تجريبية للشكل فقط. عدّل النتائج من صفحة المباراة، وستُحفظ على جهازك.',
              style: const TextStyle(fontSize: 12, color: kInk, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// بطاقة بيضاء موحّدة الحواف.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget content = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kLine),
      ),
      child: child,
    );
    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: content,
    );
  }
}

String teamNameOf(List<Team> teams, String id) {
  for (final Team team in teams) {
    if (team.id == id) return team.name;
  }
  return id;
}

Team teamOf(List<Team> teams, String id) {
  for (final Team team in teams) {
    if (team.id == id) return team;
  }
  return Team(id: id, name: id, shortName: id, colorValue: 0xFF607D8B);
}

String setsLabel(LeagueMatch match) {
  if (!match.isPlayed) return '';
  return match.sets
      .map((SetScore s) => '${s.home}-${s.away}')
      .join('  ·  ');
}
