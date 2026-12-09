import '../models/league.dart';

/// فلترة قائمة مباريات بفريق و/أو ملعب.
///
/// الفلترين بيشتغلوا فوق فلتر الحالة (الكل / قادمة / منتهية) مش بدله،
/// وبيرجعوا نفس المباريات بترتيبها لو مفيش فلتر متحدد.
///
/// - [teamId]: الفريق بيتطابق لو هو صاحب الأرض أو الضيف.
/// - [venue]: الملعب بيتطابق بالاسم المطبوع في الـfeed زي ما هو.
List<LeagueMatch> filterMatches(
  List<LeagueMatch> matches, {
  String? teamId,
  String? venue,
}) {
  if (teamId == null && venue == null) return List<LeagueMatch>.of(matches);
  return matches.where((LeagueMatch m) {
    if (teamId != null && m.homeTeamId != teamId && m.awayTeamId != teamId) {
      return false;
    }
    if (venue != null && m.venue != venue) return false;
    return true;
  }).toList();
}

/// عدد مباريات فريق داخل قائمة معيّنة (أرض أو ضيف).
int teamMatchesCount(List<LeagueMatch> matches, String teamId) => matches
    .where((LeagueMatch m) => m.homeTeamId == teamId || m.awayTeamId == teamId)
    .length;

/// الملاعب اللي ظهرت في قائمة مباريات، من غير تكرار ومرتبة أبجديًا.
/// المباراة اللي مالهاش ملعب مطبوع (زي الملغاة) مش بتضيف ملعب.
List<String> venuesOf(List<LeagueMatch> matches) {
  final Set<String> seen = <String>{};
  for (final LeagueMatch m in matches) {
    if (m.venue.isNotEmpty) seen.add(m.venue);
  }
  return seen.toList()..sort();
}

/// صياغة عدد المباريات بالعربي: ٠ / واحدة / اتنين / ٣-١٠ جمع / ١١+ مفرد.
String matchesCountLabel(int count) {
  if (count == 0) return 'مفيش مباريات';
  if (count == 1) return 'مباراة واحدة';
  if (count == 2) return 'مباراتين';
  if (count <= 10) return '$count مباريات';
  return '$count مباراة';
}
