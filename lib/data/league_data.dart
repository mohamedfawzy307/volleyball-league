import '../models/league.dart';

/// جداول حقيقية من صفحة «منطقة القاهرة للكرة الطائرة» على فيسبوك.
///
/// المصدر: https://www.facebook.com/cairoareavolleyball
///  • أشبال ١٣ سنة بنات (مواليد ٢٠١٣/٢٠١٤): جدول الأربعاء ٩/١٢/٢٠٢٦ — ٢٤ مباراة في ٨ مجموعات.
///  • براعم ١٢ سنة بنات (مواليد ٢٠١٥): جدول الثلاثاء ٢٠٢٦/١٢/٠٨ — ١٩ مباراة في ٧ ملاعب.
///
/// الصور لا تكتب ص/م؛ الأوقات مسجّلة مساءً. أرقام مجموعات جدول ١٢ سنة
/// غير واضحة في الصورة، فالمباريات مقسّمة على الملاعب كما هو مطبوع.
///
/// باقي المراحل (٩، ١٠، ١١، ١٥، ١٧، ١٩ سنة) لم تُقرأ بعد: صفحة
/// فيسبوك لا تعرض إلا جزءًا من الألبوم بدون تسجيل دخول.
const String fixturesSourceUrl = 'https://www.facebook.com/cairoareavolleyball';
const String fixturesSourceNote =
    'جداول صفحة منطقة القاهرة للكرة الطائرة — ٨ و٩ ديسمبر ٢٠٢٦';

const List<Season> seasons = <Season>[
  Season(id: 's-13g', name: 'أشبال ١٣ سنة بنات', year: 2026),
  Season(id: 's-12g', name: 'براعم ١٢ سنة بنات', year: 2026),
];

const String currentSeasonId = 's-13g';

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
  Team(id: 't49', name: 'دجلة المعادى', shortName: 'دجلة المعادى', colorValue: 0xFFC62828),
  Team(id: 't50', name: 'دي سبورتس', shortName: 'دي سبورتس', colorValue: 0xFF1E3A8A),
  Team(id: 't51', name: 'بلاتينيوم', shortName: 'بلاتينيوم', colorValue: 0xFF2E7D32),
  Team(id: 't52', name: 'المعادى', shortName: 'المعادى', colorValue: 0xFFEF6C00),
  Team(id: 't53', name: 'التنمية الشبابية بالتجمع', shortName: 'التنمية الشبابية بالتجمع', colorValue: 0xFF6A1B9A),
  Team(id: 't54', name: 'الغابة', shortName: 'الغابة', colorValue: 0xFF00838F),
  Team(id: 't55', name: 'دجلة التجمع', shortName: 'دجلة التجمع', colorValue: 0xFF37474F),
  Team(id: 't56', name: 'الصيد بالقطامية', shortName: 'الصيد بالقطامية', colorValue: 0xFF9E7C0C),
  Team(id: 't57', name: 'العبور أ', shortName: 'العبور أ', colorValue: 0xFF8E24AA),
  Team(id: 't58', name: 'التنمية الشبابية بالجزيرة', shortName: 'التنمية الشبابية بالجزيرة', colorValue: 0xFF00897B),
  Team(id: 't59', name: 'الأهلى', shortName: 'الأهلى', colorValue: 0xFF5D4037),
  Team(id: 't60', name: 'الشمس', shortName: 'الشمس', colorValue: 0xFF455A64),
  Team(id: 't61', name: 'الطيران', shortName: 'الطيران', colorValue: 0xFFC62828),
  Team(id: 't62', name: 'طيران التجمع', shortName: 'طيران التجمع', colorValue: 0xFF1E3A8A),
  Team(id: 't63', name: 'سيتى كلوب الشروق', shortName: 'سيتى كلوب الشروق', colorValue: 0xFF2E7D32),
  Team(id: 't64', name: 'القطامية بترو سبورت', shortName: 'القطامية بترو سبورت', colorValue: 0xFFEF6C00),
  Team(id: 't65', name: '15 مايو', shortName: '15 مايو', colorValue: 0xFF6A1B9A),
  Team(id: 't66', name: 'هليوبوليس الشروق أ', shortName: 'هليوبوليس الشروق أ', colorValue: 0xFF00838F),
  Team(id: 't67', name: 'دجلة اللوتس', shortName: 'دجلة اللوتس', colorValue: 0xFF37474F),
  Team(id: 't68', name: 'سيتى كلوب العبور', shortName: 'سيتى كلوب العبور', colorValue: 0xFF9E7C0C),
  Team(id: 't69', name: 'السكة الحديد', shortName: 'السكة الحديد', colorValue: 0xFF8E24AA),
  Team(id: 't70', name: 'هليوبوليس الشروق ب', shortName: 'هليوبوليس الشروق ب', colorValue: 0xFF00897B),
  Team(id: 't71', name: 'المقاولون', shortName: 'المقاولون', colorValue: 0xFF5D4037),
  Team(id: 't72', name: 'جرين هيلز', shortName: 'جرين هيلز', colorValue: 0xFF455A64),
  Team(id: 't73', name: 'دجلة شيراتون', shortName: 'دجلة شيراتون', colorValue: 0xFFC62828),
  Team(id: 't74', name: 'مصر للتأمين', shortName: 'مصر للتأمين', colorValue: 0xFF1E3A8A),
  Team(id: 't75', name: 'م ش جمجرة', shortName: 'م ش جمجرة', colorValue: 0xFF2E7D32),
  Team(id: 't76', name: 'حلوان', shortName: 'حلوان', colorValue: 0xFFEF6C00),
  Team(id: 't77', name: 'الجزيرة', shortName: 'الجزيرة', colorValue: 0xFF6A1B9A),
  Team(id: 't78', name: 'العبور ب', shortName: 'العبور ب', colorValue: 0xFF00838F),
  Team(id: 't79', name: 'زهور مدينة نصر', shortName: 'زهور مدينة نصر', colorValue: 0xFF37474F),
  Team(id: 't80', name: 'مدينة نصر', shortName: 'مدينة نصر', colorValue: 0xFF9E7C0C),
  Team(id: 't81', name: 'الجيش', shortName: 'الجيش', colorValue: 0xFF8E24AA),
  Team(id: 't82', name: 'هليوبوليس', shortName: 'هليوبوليس', colorValue: 0xFF00897B),
  Team(id: 't83', name: 'النصر', shortName: 'النصر', colorValue: 0xFF5D4037),
  Team(id: 't84', name: 'مصر للبترول', shortName: 'مصر للبترول', colorValue: 0xFF455A64),
  Team(id: 't85', name: 'هليوبوليدو', shortName: 'هليوبوليدو', colorValue: 0xFFC62828),
  Team(id: 't86', name: 'القاهرة', shortName: 'القاهرة', colorValue: 0xFF1E3A8A),
];

final List<Tournament> tournaments = <Tournament>[
  Tournament(
    id: 't-13g',
    seasonId: 's-13g',
    name: 'دوري منطقة القاهرة — أشبال ١٣ سنة بنات',
    format: 'مجموعات — كل مجموعة ٣ مباريات في ملعب واحد (٥:٠٠ / ٦:٣٠ / ٨:٠٠ م)',
    startDate: DateTime(2026, 12, 9),
    endDate: DateTime(2027, 5, 31),
    teamIds: <String>['t01', 't02', 't03', 't04', 't05', 't06', 't07', 't08', 't09', 't10', 't11', 't12', 't13', 't14', 't15', 't16', 't17', 't18', 't19', 't20', 't21', 't22', 't23', 't24', 't25', 't26', 't27', 't28', 't29', 't30', 't31', 't32', 't33', 't34', 't35', 't36', 't37', 't38', 't39', 't40', 't41', 't42', 't43', 't44', 't45', 't46', 't47', 't48'],
    note: 'مباريات الأربعاء ٩ ديسمبر ٢٠٢٦: ٢٤ مباراة في ٨ مجموعات. مواليد ٢٠١٣/٢٠١٤.',
  ),
  Tournament(
    id: 't-12g',
    seasonId: 's-12g',
    name: 'دوري منطقة القاهرة — براعم ١٢ سنة بنات',
    format: 'دور المجموعات — ١٩ مباراة في ٧ ملاعب',
    startDate: DateTime(2026, 12, 8),
    endDate: DateTime(2027, 5, 31),
    teamIds: <String>['t49', 't50', 't51', 't52', 't53', 't54', 't55', 't56', 't57', 't58', 't59', 't60', 't61', 't62', 't63', 't64', 't65', 't66', 't67', 't68', 't69', 't70', 't71', 't72', 't73', 't74', 't75', 't76', 't77', 't78', 't79', 't80', 't81', 't82', 't83', 't84', 't85', 't86'],
    note: 'مباريات الثلاثاء ٨ ديسمبر ٢٠٢٦: ١٩ مباراة في ٧ ملاعب. مواليد ٢٠١٥.',
  ),
];

List<LeagueMatch> buildMatches() {
  return <LeagueMatch>[
    _m('m-20261209-01', 's-13g', 't-13g', 'المجموعة الأولى', DateTime(2026, 12, 9, 17, 00), 'هليوبوليس الشروق', 't01', 't02'),
    _m('m-20261209-02', 's-13g', 't-13g', 'المجموعة الأولى', DateTime(2026, 12, 9, 18, 30), 'هليوبوليس الشروق', 't03', 't04'),
    _m('m-20261209-03', 's-13g', 't-13g', 'المجموعة الأولى', DateTime(2026, 12, 9, 20, 00), 'هليوبوليس الشروق', 't05', 't06'),
    _m('m-20261209-04', 's-13g', 't-13g', 'المجموعة الثانية', DateTime(2026, 12, 9, 17, 00), 'رويال', 't07', 't08'),
    _m('m-20261209-05', 's-13g', 't-13g', 'المجموعة الثانية', DateTime(2026, 12, 9, 18, 30), 'رويال', 't09', 't10'),
    _m('m-20261209-06', 's-13g', 't-13g', 'المجموعة الثانية', DateTime(2026, 12, 9, 20, 00), 'رويال', 't11', 't12'),
    _m('m-20261209-07', 's-13g', 't-13g', 'المجموعة الثالثة', DateTime(2026, 12, 9, 17, 00), 'الرحاب', 't13', 't14'),
    _m('m-20261209-08', 's-13g', 't-13g', 'المجموعة الثالثة', DateTime(2026, 12, 9, 18, 30), 'الرحاب', 't15', 't16'),
    _m('m-20261209-09', 's-13g', 't-13g', 'المجموعة الثالثة', DateTime(2026, 12, 9, 20, 00), 'الرحاب', 't17', 't18'),
    _m('m-20261209-10', 's-13g', 't-13g', 'المجموعة الرابعة', DateTime(2026, 12, 9, 17, 00), 'القطامية بترو سبورت', 't19', 't20'),
    _m('m-20261209-11', 's-13g', 't-13g', 'المجموعة الرابعة', DateTime(2026, 12, 9, 18, 30), 'القطامية بترو سبورت', 't21', 't22'),
    _m('m-20261209-12', 's-13g', 't-13g', 'المجموعة الرابعة', DateTime(2026, 12, 9, 20, 00), 'القطامية بترو سبورت', 't23', 't24'),
    _m('m-20261209-13', 's-13g', 't-13g', 'المجموعة الخامسة', DateTime(2026, 12, 9, 17, 00), 'دي سبورتس جاردينيا', 't25', 't26'),
    _m('m-20261209-14', 's-13g', 't-13g', 'المجموعة الخامسة', DateTime(2026, 12, 9, 18, 30), 'دي سبورتس جاردينيا', 't27', 't28'),
    _m('m-20261209-15', 's-13g', 't-13g', 'المجموعة الخامسة', DateTime(2026, 12, 9, 20, 00), 'دي سبورتس جاردينيا', 't29', 't30'),
    _m('m-20261209-16', 's-13g', 't-13g', 'المجموعة السادسة', DateTime(2026, 12, 9, 17, 00), 'صالة الأهلى', 't31', 't32'),
    _m('m-20261209-17', 's-13g', 't-13g', 'المجموعة السادسة', DateTime(2026, 12, 9, 18, 30), 'صالة الأهلى', 't33', 't34'),
    _m('m-20261209-18', 's-13g', 't-13g', 'المجموعة السادسة', DateTime(2026, 12, 9, 20, 00), 'صالة الأهلى', 't35', 't36'),
    _m('m-20261209-19', 's-13g', 't-13g', 'المجموعة السابعة', DateTime(2026, 12, 9, 17, 00), 'مصر للبترول', 't37', 't38'),
    _m('m-20261209-20', 's-13g', 't-13g', 'المجموعة السابعة', DateTime(2026, 12, 9, 18, 30), 'مصر للبترول', 't39', 't40'),
    _m('m-20261209-21', 's-13g', 't-13g', 'المجموعة السابعة', DateTime(2026, 12, 9, 20, 00), 'مصر للبترول', 't41', 't42'),
    _m('m-20261209-22', 's-13g', 't-13g', 'المجموعة الثامنة', DateTime(2026, 12, 9, 17, 00), 'الغابة', 't43', 't44'),
    _m('m-20261209-23', 's-13g', 't-13g', 'المجموعة الثامنة', DateTime(2026, 12, 9, 18, 30), 'الغابة', 't45', 't46'),
    _m('m-20261209-24', 's-13g', 't-13g', 'المجموعة الثامنة', DateTime(2026, 12, 9, 20, 00), 'الغابة', 't47', 't48'),
    _m('m-20261208-01', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 00), 'بلاتينيوم', 't49', 't50'),
    _m('m-20261208-02', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 19, 30), 'بلاتينيوم', 't51', 't52'),
    _m('m-20261208-03', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'دجلة التجمع', 't53', 't54'),
    _m('m-20261208-04', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'دجلة التجمع', 't55', 't56'),
    _m('m-20261208-05', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'الطيران', 't57', 't58'),
    _m('m-20261208-06', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'الطيران', 't59', 't60'),
    _m('m-20261208-07', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 20, 00), 'الطيران', 't61', 't62'),
    _m('m-20261208-08', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'دجلة اللوتس', 't63', 't64'),
    _m('m-20261208-09', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'دجلة اللوتس', 't65', 't66'),
    _m('m-20261208-10', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 20, 00), 'دجلة اللوتس', 't67', 't68'),
    _m('m-20261208-11', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'دجلة شيراتون', 't69', 't70'),
    _m('m-20261208-12', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'دجلة شيراتون', 't71', 't72'),
    _m('m-20261208-13', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 20, 00), 'دجلة شيراتون', 't73', 't74'),
    _m('m-20261208-14', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'زهور مدينة نصر', 't75', 't76'),
    _m('m-20261208-15', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'زهور مدينة نصر', 't77', 't78'),
    _m('m-20261208-16', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 20, 00), 'زهور مدينة نصر', 't79', 't80'),
    _m('m-20261208-17', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 17, 00), 'هليوبوليدو', 't81', 't82'),
    _m('m-20261208-18', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 18, 30), 'هليوبوليدو', 't83', 't84'),
    _m('m-20261208-19', 's-12g', 't-12g', 'دور المجموعات', DateTime(2026, 12, 8, 20, 00), 'هليوبوليدو', 't85', 't86'),
  ];
}

LeagueMatch _m(String id, String seasonId, String tournamentId, String round,
    DateTime date, String venue, String homeTeamId, String awayTeamId) {
  return LeagueMatch(
    id: id,
    seasonId: seasonId,
    tournamentId: tournamentId,
    round: round,
    date: date,
    venue: venue,
    homeTeamId: homeTeamId,
    awayTeamId: awayTeamId,
  );
}
