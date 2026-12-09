import '../models/league.dart';

/// جدول مباريات حقيقي.
///
/// المصدر: منشور صفحة «منطقة القاهرة للكرة الطائرة» على فيسبوك، منشور
/// «مباريات الأربعاء ٩/١٢» بتاريخ ٨ ديسمبر ٢٠٢٦:
/// https://www.facebook.com/cairoareavolleyball
///
/// الجدول في الصورة: ٢٤ مباراة في ٨ مجموعات، كل مجموعة في ملعب واحد
/// بثلاث مباريات (٥:٠٠ / ٦:٣٠ / ٨:٠٠). الصورة لا تكتب ص/م؛ الأوقات
/// مسجّلة مساءً (١٧:٠٠ / ١٨:٣٠ / ٢٠:٠٠).
const String fixturesSourceUrl = 'https://www.facebook.com/cairoareavolleyball';
const String fixturesSourceNote =
    'منشور مباريات الأربعاء ٩/١٢ — صفحة منطقة القاهرة للكرة الطائرة';

const List<Season> seasons = <Season>[
  Season(id: 's-2026', name: 'دوري منطقة القاهرة ٢٠٢٦/٢٠٢٧', year: 2026),
];

const String currentSeasonId = 's-2026';

const List<Team> teams = <Team>[
  Team(id: 't01', name: 'أكاديمية أتاك', shortName: 'أكاديمية أتاك', colorValue: 0xFFC62828),
  Team(id: 't02', name: 'زهور مدينة نصر', shortName: 'زهور مدينة نصر', colorValue: 0xFF1E3A8A),
  Team(id: 't03', name: 'مدينة نصر', shortName: 'مدينة نصر', colorValue: 0xFF2E7D32),
  Team(id: 't04', name: 'دجلة المعادى أ', shortName: 'دجلة المعادى أ', colorValue: 0xFFEF6C00),
  Team(id: 't05', name: 'هليوبوليس الشروق ب', shortName: 'هليوبوليس الشروق ب', colorValue: 0xFF6A1B9A),
  Team(id: 't06', name: 'السكة الحديد', shortName: 'السكة الحديد', colorValue: 0xFF00838F),
  Team(id: 't07', name: 'مصر للتأمين ب', shortName: 'مصر للتأمين ب', colorValue: 0xFF37474F),
  Team(id: 't08', name: 'المقاولون ب', shortName: 'المقاولون ب', colorValue: 0xFF9E7C0C),
  Team(id: 't09', name: 'دجلة اللوتس', shortName: 'دجلة اللوتس', colorValue: 0xFF8E24AA),
  Team(id: 't10', name: 'الأهلى أ', shortName: 'الأهلى أ', colorValue: 0xFF00897B),
  Team(id: 't11', name: 'رويال', shortName: 'رويال', colorValue: 0xFF5D4037),
  Team(id: 't12', name: '15 مايو', shortName: '15 مايو', colorValue: 0xFF455A64),
  Team(id: 't13', name: 'التنمية الشبابية بالتجمع', shortName: 'التنمية الشبابية بالتجمع', colorValue: 0xFFC62828),
  Team(id: 't14', name: 'الصيد بالقطامية', shortName: 'الصيد بالقطامية', colorValue: 0xFF1E3A8A),
  Team(id: 't15', name: 'بلاتينيوم أ', shortName: 'بلاتينيوم أ', colorValue: 0xFF2E7D32),
  Team(id: 't16', name: 'العبور ب', shortName: 'العبور ب', colorValue: 0xFFEF6C00),
  Team(id: 't17', name: 'أكاديمية إيجليز', shortName: 'أكاديمية إيجليز', colorValue: 0xFF6A1B9A),
  Team(id: 't18', name: 'دجلة شيراتون', shortName: 'دجلة شيراتون', colorValue: 0xFF00838F),
  Team(id: 't19', name: 'دجلة التجمع', shortName: 'دجلة التجمع', colorValue: 0xFF37474F),
  Team(id: 't20', name: 'هليوبوليس الشروق أ', shortName: 'هليوبوليس الشروق أ', colorValue: 0xFF9E7C0C),
  Team(id: 't21', name: 'الشمس (أورانج)', shortName: 'الشمس (أورانج)', colorValue: 0xFF8E24AA),
  Team(id: 't22', name: 'التنمية الشبابية بالعبور', shortName: 'التنمية الشبابية بالعبور', colorValue: 0xFF00897B),
  Team(id: 't23', name: 'القطامية بترو سبورت أ', shortName: 'القطامية بترو سبورت أ', colorValue: 0xFF5D4037),
  Team(id: 't24', name: 'التنمية الشبابية بالجزيرة أ', shortName: 'التنمية الشبابية بالجزيرة أ', colorValue: 0xFF455A64),
  Team(id: 't25', name: 'القاهرة', shortName: 'القاهرة', colorValue: 0xFFC62828),
  Team(id: 't26', name: 'هليوبوليدو ب', shortName: 'هليوبوليدو ب', colorValue: 0xFF1E3A8A),
  Team(id: 't27', name: 'الجيش', shortName: 'الجيش', colorValue: 0xFF2E7D32),
  Team(id: 't28', name: 'الشمس (بلو)', shortName: 'الشمس (بلو)', colorValue: 0xFFEF6C00),
  Team(id: 't29', name: 'دي سبورتس', shortName: 'دي سبورتس', colorValue: 0xFF6A1B9A),
  Team(id: 't30', name: 'مصر للتأمين أ', shortName: 'مصر للتأمين أ', colorValue: 0xFF00838F),
  Team(id: 't31', name: 'زهور التجمع', shortName: 'زهور التجمع', colorValue: 0xFF37474F),
  Team(id: 't32', name: 'دجلة المعادى ب', shortName: 'دجلة المعادى ب', colorValue: 0xFF9E7C0C),
  Team(id: 't33', name: 'التنمية الشبابية بالجزيرة ب', shortName: 'التنمية الشبابية بالجزيرة ب', colorValue: 0xFF8E24AA),
  Team(id: 't34', name: 'هليوبوليس أ', shortName: 'هليوبوليس أ', colorValue: 0xFF00897B),
  Team(id: 't35', name: 'الأهلى ب', shortName: 'الأهلى ب', colorValue: 0xFF5D4037),
  Team(id: 't36', name: 'هليوبوليدو أ', shortName: 'هليوبوليدو أ', colorValue: 0xFF455A64),
  Team(id: 't37', name: 'المقاولون أ', shortName: 'المقاولون أ', colorValue: 0xFFC62828),
  Team(id: 't38', name: 'الطيران', shortName: 'الطيران', colorValue: 0xFF1E3A8A),
  Team(id: 't39', name: 'المقطم', shortName: 'المقطم', colorValue: 0xFF2E7D32),
  Team(id: 't40', name: 'هليوبوليس الشروق ج', shortName: 'هليوبوليس الشروق ج', colorValue: 0xFFEF6C00),
  Team(id: 't41', name: 'مصر للبترول ب', shortName: 'مصر للبترول ب', colorValue: 0xFF6A1B9A),
  Team(id: 't42', name: 'بلاتينيوم ب', shortName: 'بلاتينيوم ب', colorValue: 0xFF00838F),
  Team(id: 't43', name: 'هليوبوليس ب', shortName: 'هليوبوليس ب', colorValue: 0xFF37474F),
  Team(id: 't44', name: 'طيران التجمع', shortName: 'طيران التجمع', colorValue: 0xFF9E7C0C),
  Team(id: 't45', name: 'المعادى', shortName: 'المعادى', colorValue: 0xFF8E24AA),
  Team(id: 't46', name: 'مصر للبترول أ', shortName: 'مصر للبترول أ', colorValue: 0xFF00897B),
  Team(id: 't47', name: 'الغابة ب', shortName: 'الغابة ب', colorValue: 0xFF5D4037),
  Team(id: 't48', name: 'النصر', shortName: 'النصر', colorValue: 0xFF455A64),
];

final List<Tournament> tournaments = <Tournament>[
  Tournament(
    id: 't-league',
    seasonId: 's-2026',
    name: 'دوري منطقة القاهرة',
    format: 'مراحل — كل مجموعة ٣ مباريات في ملعب واحد',
    startDate: DateTime(2026, 12, 9),
    endDate: DateTime(2027, 5, 31),
    teamIds: <String>['t01', 't02', 't03', 't04', 't05', 't06', 't07', 't08', 't09', 't10', 't11', 't12', 't13', 't14', 't15', 't16', 't17', 't18', 't19', 't20', 't21', 't22', 't23', 't24', 't25', 't26', 't27', 't28', 't29', 't30', 't31', 't32', 't33', 't34', 't35', 't36', 't37', 't38', 't39', 't40', 't41', 't42', 't43', 't44', 't45', 't46', 't47', 't48'],
    note: 'الجدول المتاح حاليًا هو مباريات الأربعاء ٩ ديسمبر ٢٠٢٦: ٢٤ مباراة في ٨ مجموعات.',
  ),
];

List<LeagueMatch> buildMatches() {
  return <LeagueMatch>[
    // ── المجموعة الأولى — هليوبوليس الشروق
    _m('m-20261209-01', 'المجموعة الأولى', DateTime(2026, 12, 9, 17, 0), 'هليوبوليس الشروق', 't01', 't02'),
    _m('m-20261209-02', 'المجموعة الأولى', DateTime(2026, 12, 9, 18, 30), 'هليوبوليس الشروق', 't03', 't04'),
    _m('m-20261209-03', 'المجموعة الأولى', DateTime(2026, 12, 9, 20, 0), 'هليوبوليس الشروق', 't05', 't06'),
    // ── المجموعة الثانية — رويال
    _m('m-20261209-04', 'المجموعة الثانية', DateTime(2026, 12, 9, 17, 0), 'رويال', 't07', 't08'),
    _m('m-20261209-05', 'المجموعة الثانية', DateTime(2026, 12, 9, 18, 30), 'رويال', 't09', 't10'),
    _m('m-20261209-06', 'المجموعة الثانية', DateTime(2026, 12, 9, 20, 0), 'رويال', 't11', 't12'),
    // ── المجموعة الثالثة — الرحاب
    _m('m-20261209-07', 'المجموعة الثالثة', DateTime(2026, 12, 9, 17, 0), 'الرحاب', 't13', 't14'),
    _m('m-20261209-08', 'المجموعة الثالثة', DateTime(2026, 12, 9, 18, 30), 'الرحاب', 't15', 't16'),
    _m('m-20261209-09', 'المجموعة الثالثة', DateTime(2026, 12, 9, 20, 0), 'الرحاب', 't17', 't18'),
    // ── المجموعة الرابعة — القطامية بترو سبورت
    _m('m-20261209-10', 'المجموعة الرابعة', DateTime(2026, 12, 9, 17, 0), 'القطامية بترو سبورت', 't19', 't20'),
    _m('m-20261209-11', 'المجموعة الرابعة', DateTime(2026, 12, 9, 18, 30), 'القطامية بترو سبورت', 't21', 't22'),
    _m('m-20261209-12', 'المجموعة الرابعة', DateTime(2026, 12, 9, 20, 0), 'القطامية بترو سبورت', 't23', 't24'),
    // ── المجموعة الخامسة — دي سبورتس جاردينيا
    _m('m-20261209-13', 'المجموعة الخامسة', DateTime(2026, 12, 9, 17, 0), 'دي سبورتس جاردينيا', 't25', 't26'),
    _m('m-20261209-14', 'المجموعة الخامسة', DateTime(2026, 12, 9, 18, 30), 'دي سبورتس جاردينيا', 't27', 't28'),
    _m('m-20261209-15', 'المجموعة الخامسة', DateTime(2026, 12, 9, 20, 0), 'دي سبورتس جاردينيا', 't29', 't30'),
    // ── المجموعة السادسة — صالة الأهلى
    _m('m-20261209-16', 'المجموعة السادسة', DateTime(2026, 12, 9, 17, 0), 'صالة الأهلى', 't31', 't32'),
    _m('m-20261209-17', 'المجموعة السادسة', DateTime(2026, 12, 9, 18, 30), 'صالة الأهلى', 't33', 't34'),
    _m('m-20261209-18', 'المجموعة السادسة', DateTime(2026, 12, 9, 20, 0), 'صالة الأهلى', 't35', 't36'),
    // ── المجموعة السابعة — مصر للبترول
    _m('m-20261209-19', 'المجموعة السابعة', DateTime(2026, 12, 9, 17, 0), 'مصر للبترول', 't37', 't38'),
    _m('m-20261209-20', 'المجموعة السابعة', DateTime(2026, 12, 9, 18, 30), 'مصر للبترول', 't39', 't40'),
    _m('m-20261209-21', 'المجموعة السابعة', DateTime(2026, 12, 9, 20, 0), 'مصر للبترول', 't41', 't42'),
    // ── المجموعة الثامنة — الغابة
    _m('m-20261209-22', 'المجموعة الثامنة', DateTime(2026, 12, 9, 17, 0), 'الغابة', 't43', 't44'),
    _m('m-20261209-23', 'المجموعة الثامنة', DateTime(2026, 12, 9, 18, 30), 'الغابة', 't45', 't46'),
    _m('m-20261209-24', 'المجموعة الثامنة', DateTime(2026, 12, 9, 20, 0), 'الغابة', 't47', 't48'),
  ];
}

LeagueMatch _m(String id, String round, DateTime date, String venue,
    String homeTeamId, String awayTeamId) {
  return LeagueMatch(
    id: id,
    seasonId: 's-2026',
    tournamentId: 't-league',
    round: round,
    date: date,
    venue: venue,
    homeTeamId: homeTeamId,
    awayTeamId: awayTeamId,
  );
}
