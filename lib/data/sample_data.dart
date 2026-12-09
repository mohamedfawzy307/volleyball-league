import '../models/league.dart';

/// بيانات البداية. هذه بيانات تجريبية للشكل فقط، وليست نتائج حقيقية.
/// لتحميل بيانات الدوري الفعلية: عدّل هذه القوائم أو استبدلها لاحقًا بمصدر بيانات.
const List<Team> sampleTeams = <Team>[
  Team(id: 'ahly', name: 'الأهلي', shortName: 'الأهلي', colorValue: 0xFFC62828),
  Team(id: 'zamalek', name: 'الزمالك', shortName: 'الزمالك', colorValue: 0xFF1E3A8A),
  Team(id: 'sporting', name: 'سبورتنج', shortName: 'سبورتنج', colorValue: 0xFF2E7D32),
  Team(id: 'shams', name: 'الشمس', shortName: 'الشمس', colorValue: 0xFFEF6C00),
  Team(id: 'heliopolis', name: 'هليوبوليس', shortName: 'هليوبوليس', colorValue: 0xFF6A1B9A),
  Team(id: 'maadi', name: 'المعادي', shortName: 'المعادي', colorValue: 0xFF00838F),
  Team(id: 'ittihad', name: 'الاتحاد', shortName: 'الاتحاد', colorValue: 0xFF37474F),
  Team(id: 'gazira', name: 'الجزيرة', shortName: 'الجزيرة', colorValue: 0xFF9E7C0C),
];

const List<Season> sampleSeasons = <Season>[
  Season(id: 's-2026', name: 'دوري القاهرة ٢٠٢٦', year: 2026),
  Season(id: 's-2025', name: 'دوري القاهرة ٢٠٢٥', year: 2025),
];

const String currentSeasonId = 's-2026';

const List<String> _allTeamIds = <String>[
  'ahly',
  'zamalek',
  'sporting',
  'shams',
  'heliopolis',
  'maadi',
  'ittihad',
  'gazira',
];

final List<Tournament> sampleTournaments = <Tournament>[
  Tournament(
    id: 't-league',
    seasonId: 's-2026',
    name: 'دوري القاهرة — الدرجة الأولى',
    format: 'دوري من دورين (ذهاب وعودة)',
    startDate: DateTime(2026, 11, 6),
    endDate: DateTime(2027, 3, 20),
    teamIds: _allTeamIds,
    note: 'ثمانية فرق، كل فريق يلعب ١٤ مباراة.',
  ),
  Tournament(
    id: 't-cup',
    seasonId: 's-2026',
    name: 'كأس القاهرة',
    format: 'خروج المغلوب',
    startDate: DateTime(2027, 1, 15),
    endDate: DateTime(2027, 2, 12),
    teamIds: _allTeamIds,
    note: 'يشارك الثمانية، ويُحدد التوزيع بعد نهاية الدور الأول.',
  ),
];

List<LeagueMatch> buildSampleMatches() {
  return <LeagueMatch>[
    // ── ٢٠٢٦: الجولة الأولى
    _played('m-2601', 's-2026', 'الجولة ١', DateTime(2026, 11, 6, 18),
        'صالة الجزيرة', 'ahly', 'zamalek', <List<int>>[
      <int>[25, 21],
      <int>[22, 25],
      <int>[25, 19],
      <int>[25, 23],
    ]),
    _played('m-2602', 's-2026', 'الجولة ١', DateTime(2026, 11, 6, 20),
        'صالة سبورتنج', 'sporting', 'shams', <List<int>>[
      <int>[25, 18],
      <int>[25, 20],
      <int>[25, 22],
    ]),
    _played('m-2603', 's-2026', 'الجولة ١', DateTime(2026, 11, 7, 18),
        'صالة هليوبوليس', 'heliopolis', 'maadi', <List<int>>[
      <int>[23, 25],
      <int>[25, 22],
      <int>[20, 25],
      <int>[25, 21],
      <int>[13, 15],
    ]),
    _played('m-2604', 's-2026', 'الجولة ١', DateTime(2026, 11, 7, 20),
        'صالة الاتحاد', 'ittihad', 'gazira', <List<int>>[
      <int>[25, 27],
      <int>[25, 23],
      <int>[22, 25],
      <int>[19, 25],
    ]),
    // ── ٢٠٢٦: الجولة الثانية
    _played('m-2605', 's-2026', 'الجولة ٢', DateTime(2026, 11, 13, 18),
        'صالة الجزيرة', 'zamalek', 'sporting', <List<int>>[
      <int>[25, 23],
      <int>[25, 21],
      <int>[25, 19],
    ]),
    _played('m-2606', 's-2026', 'الجولة ٢', DateTime(2026, 11, 13, 20),
        'صالة المعادي', 'shams', 'heliopolis', <List<int>>[
      <int>[21, 25],
      <int>[25, 23],
      <int>[25, 20],
      <int>[22, 25],
      <int>[15, 12],
    ]),
    _played('m-2607', 's-2026', 'الجولة ٢', DateTime(2026, 11, 14, 18),
        'صالة الجزيرة', 'maadi', 'ittihad', <List<int>>[
      <int>[25, 17],
      <int>[25, 19],
      <int>[25, 21],
    ]),
    _played('m-2608', 's-2026', 'الجولة ٢', DateTime(2026, 11, 14, 20),
        'صالة الأهلي', 'gazira', 'ahly', <List<int>>[
      <int>[18, 25],
      <int>[22, 25],
      <int>[25, 23],
      <int>[20, 25],
    ]),
    // ── ٢٠٢٦: الجولة الثالثة
    _played('m-2609', 's-2026', 'الجولة ٣', DateTime(2026, 11, 20, 18),
        'صالة سبورتنج', 'ahly', 'sporting', <List<int>>[
      <int>[25, 22],
      <int>[23, 25],
      <int>[25, 18],
      <int>[25, 20],
    ]),
    _played('m-2610', 's-2026', 'الجولة ٣', DateTime(2026, 11, 20, 20),
        'صالة الزمالك', 'zamalek', 'shams', <List<int>>[
      <int>[25, 16],
      <int>[25, 18],
      <int>[25, 23],
    ]),
    _played('m-2611', 's-2026', 'الجولة ٣', DateTime(2026, 11, 21, 18),
        'صالة الاتحاد', 'heliopolis', 'ittihad', <List<int>>[
      <int>[25, 23],
      <int>[26, 24],
      <int>[19, 25],
      <int>[25, 22],
    ]),
    _played('m-2612', 's-2026', 'الجولة ٣', DateTime(2026, 11, 21, 20),
        'صالة المعادي', 'maadi', 'gazira', <List<int>>[
      <int>[22, 25],
      <int>[25, 21],
      <int>[25, 23],
      <int>[24, 26],
      <int>[11, 15],
    ]),
    // ── ٢٠٢٦: الجولة الرابعة (قادمة)
    _upcoming('m-2613', 's-2026', 'الجولة ٤', DateTime(2026, 12, 11, 18),
        'صالة الجزيرة', 'ahly', 'heliopolis'),
    _upcoming('m-2614', 's-2026', 'الجولة ٤', DateTime(2026, 12, 11, 20),
        'صالة سبورتنج', 'sporting', 'maadi'),
    _upcoming('m-2615', 's-2026', 'الجولة ٤', DateTime(2026, 12, 12, 18),
        'صالة الزمالك', 'zamalek', 'ittihad'),
    _upcoming('m-2616', 's-2026', 'الجولة ٤', DateTime(2026, 12, 12, 20),
        'صالة الشمس', 'shams', 'gazira'),
    // ── ٢٠٢٥: نتائج مختصرة من الموسم السابق
    _played('m-2501', 's-2025', 'الجولة ١', DateTime(2025, 11, 8, 18),
        'صالة الجزيرة', 'ahly', 'sporting', <List<int>>[
      <int>[25, 20],
      <int>[25, 22],
      <int>[25, 18],
    ]),
    _played('m-2502', 's-2025', 'الجولة ١', DateTime(2025, 11, 8, 20),
        'صالة الزمالك', 'zamalek', 'maadi', <List<int>>[
      <int>[22, 25],
      <int>[25, 19],
      <int>[25, 21],
      <int>[25, 23],
    ]),
    _played('m-2503', 's-2025', 'الجولة ٢', DateTime(2025, 11, 15, 18),
        'صالة الشمس', 'shams', 'ahly', <List<int>>[
      <int>[17, 25],
      <int>[20, 25],
      <int>[22, 25],
    ]),
    _played('m-2504', 's-2025', 'الجولة ٢', DateTime(2025, 11, 15, 20),
        'صالة الاتحاد', 'ittihad', 'zamalek', <List<int>>[
      <int>[25, 23],
      <int>[21, 25],
      <int>[25, 22],
      <int>[18, 25],
      <int>[12, 15],
    ]),
  ];
}

/// فيديوهات تبدأ بلا روابط: الرابط يُضاف من داخل التطبيق (صفحة المباراة).
List<LeagueVideo> buildSampleVideos() {
  return <LeagueVideo>[
    LeagueVideo(
      id: 'v-1',
      title: 'ملخص: الأهلي × الزمالك — الجولة ١',
      url: '',
      matchId: 'm-2601',
      addedAt: DateTime(2026, 11, 7),
    ),
    LeagueVideo(
      id: 'v-2',
      title: 'أفضل لقطات: الشمس × هليوبوليس — الجولة ٢',
      url: '',
      matchId: 'm-2606',
      addedAt: DateTime(2026, 11, 14),
    ),
  ];
}

LeagueMatch _played(
  String id,
  String seasonId,
  String round,
  DateTime date,
  String venue,
  String homeTeamId,
  String awayTeamId,
  List<List<int>> sets,
) {
  return LeagueMatch(
    id: id,
    seasonId: seasonId,
    tournamentId: 't-league',
    round: round,
    date: date,
    venue: venue,
    homeTeamId: homeTeamId,
    awayTeamId: awayTeamId,
  )
    ..status = MatchStatus.played
    ..sets = sets
        .map((List<int> s) => SetScore(home: s[0], away: s[1]))
        .toList();
}

LeagueMatch _upcoming(
  String id,
  String seasonId,
  String round,
  DateTime date,
  String venue,
  String homeTeamId,
  String awayTeamId,
) {
  return LeagueMatch(
    id: id,
    seasonId: seasonId,
    tournamentId: 't-league',
    round: round,
    date: date,
    venue: venue,
    homeTeamId: homeTeamId,
    awayTeamId: awayTeamId,
  );
}
