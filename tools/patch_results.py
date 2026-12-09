# -*- coding: utf-8 -*-
"""حالة المباراة + نتيجة لكل فريق: منطق التاريخ الحقيقي بدل العلم الثابت."""
import io

p = 'lib/models/league.dart'
s = io.open(p, encoding='utf-8').read()

old = """enum MatchStatus { scheduled, played }
"""
new = """enum MatchStatus { scheduled, played }

/// حالة المباراة كما تظهر للمستخدم، محسوبة من التاريخ الحقيقي.
/// upcoming: لسه جاية. ended: معادها عدّى ومفيش نتيجة مسجّلة. played: نتيجة مسجّلة.
enum MatchPhase { upcoming, ended, played }
"""
assert old in s
s = s.replace(old, new, 1)

old = """  /// اسم المجموعة في الأدوار التمهيدية، أو null لو المسابقة من غير مجموعات.
  final String? group;
  MatchStatus status;
  List<SetScore> sets;

  bool get isPlayed => status == MatchStatus.played && sets.isNotEmpty;

  int get homeSets => sets.where((SetScore s) => s.home > s.away).length;

  int get awaySets => sets.where((SetScore s) => s.away > s.home).length;
"""
new = """  /// اسم المجموعة في الأدوار التمهيدية، أو null لو المسابقة من غير مجموعات.
  final String? group;
  MatchStatus status;
  List<SetScore> sets;

  /// نتيجة إجمالية بالأشواط لمن عنده النتيجة النهائية بس (من غير تفاصيل الأشواط).
  int? homeScore;
  int? awayScore;

  /// فيه نتيجة مسجّلة؟ (تفاصيل أشواط أو نتيجة إجمالية)
  bool get isPlayed =>
      status == MatchStatus.played &&
      (sets.isNotEmpty || (homeScore != null && awayScore != null));

  /// الحالة المعروضة، محسوبة من الوقت الحقيقي مش من علم ثابت في الداتا.
  MatchPhase get phase {
    if (isPlayed) return MatchPhase.played;
    if (date.isBefore(DateTime.now())) return MatchPhase.ended;
    return MatchPhase.upcoming;
  }

  /// نص الحالة اللي بيتعرض في الكروت: النتيجة، أو «منتهية»، أو «قادمة».
  String get phaseLabel => switch (phase) {
        MatchPhase.played => scoreLabel,
        MatchPhase.ended => 'منتهية',
        MatchPhase.upcoming => 'قادمة',
      };

  int get homeSets => sets.isEmpty
      ? (homeScore ?? 0)
      : sets.where((SetScore s) => s.home > s.away).length;

  int get awaySets => sets.isEmpty
      ? (awayScore ?? 0)
      : sets.where((SetScore s) => s.away > s.home).length;
"""
assert old in s
s = s.replace(old, new, 1)

old = """  Map<String, dynamic> resultJson() => {
        'status': status.name,
        'sets': sets.map((SetScore s) => s.toJson()).toList(),
      };

  void applyResultJson(Map<String, dynamic> json) {
    final String rawStatus = (json['status'] as String?) ?? 'scheduled';
    status = rawStatus == 'played' ? MatchStatus.played : MatchStatus.scheduled;
    final List<dynamic> rawSets = (json['sets'] as List<dynamic>?) ?? <dynamic>[];
    sets = rawSets
        .map((dynamic e) => SetScore.fromJson(e as Map<String, dynamic>))
        .toList();
  }
"""
new = """  Map<String, dynamic> resultJson() => {
        'status': status.name,
        'sets': sets.map((SetScore s) => s.toJson()).toList(),
        if (homeScore != null) 'homeScore': homeScore,
        if (awayScore != null) 'awayScore': awayScore,
      };

  void applyResultJson(Map<String, dynamic> json) {
    final String rawStatus =
        ((json['status'] as String?) ?? 'scheduled').toLowerCase();
    status = <String>{'played', 'finished', 'ended', 'done'}.contains(rawStatus)
        ? MatchStatus.played
        : MatchStatus.scheduled;
    final List<dynamic> rawSets = (json['sets'] as List<dynamic>?) ?? <dynamic>[];
    sets = rawSets
        .map((dynamic e) => SetScore.fromJson(e as Map<String, dynamic>))
        .toList();
    final Object? hs = json['homeScore'] ?? json['home_score'];
    final Object? as = json['awayScore'] ?? json['away_score'];
    homeScore = hs is num ? hs.toInt() : null;
    awayScore = as is num ? as.toInt() : null;
  }
"""
assert old in s
s = s.replace(old, new, 1)
io.open(p, 'w', encoding='utf-8').write(s)
print('models ok')

# feed parser: اقرأ النتيجة الإجمالية كمان
p = 'lib/data/league_json.dart'
s = io.open(p, encoding='utf-8').read()
old = """      match.applyResultJson(<String, dynamic>{
        'status': m['status'] ?? 'scheduled',
        'sets': m['sets'] ?? <dynamic>[],
      });"""
new = """      match.applyResultJson(<String, dynamic>{
        'status': m['status'] ?? 'scheduled',
        'sets': m['sets'] ?? <dynamic>[],
        'homeScore': m['homeScore'],
        'awayScore': m['awayScore'],
      });"""
assert old in s
s = s.replace(old, new, 1)
io.open(p, 'w', encoding='utf-8').write(s)
print('json ok')
