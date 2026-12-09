/// نماذج البيانات الأساسية للتطبيق: المواسم، الفرق، المباريات، البطولات، الفيديوهات.
library;

class Season {
  const Season({
    required this.id,
    required this.name,
    required this.year,
  });

  final String id;
  final String name;
  final int year;
}

class Team {
  const Team({
    required this.id,
    required this.name,
    required this.shortName,
    required this.colorValue,
  });

  final String id;
  final String name;
  final String shortName;

  /// لون الفريق كقيمة ARGB، يُستخدم في الشارة والدوائر.
  final int colorValue;
}

class SetScore {
  const SetScore({required this.home, required this.away});

  final int home;
  final int away;

  Map<String, dynamic> toJson() => {'home': home, 'away': away};

  factory SetScore.fromJson(Map<String, dynamic> json) => SetScore(
        home: (json['home'] as num).toInt(),
        away: (json['away'] as num).toInt(),
      );
}

enum MatchStatus { scheduled, played, postponed, cancelled }

/// حالة المباراة كما تظهر للمستخدم، محسوبة من التاريخ الحقيقي.
/// upcoming: لسه جاية. ended: معادها عدّى ومفيش نتيجة مسجّلة. played: نتيجة مسجّلة.
/// postponed: الورقة الرسمية كاتبة «مؤجل» — المباراة مأجلة ومعاها تاريخها.
/// cancelled: الورقة كاتبة «ملغى» — المباراة اتلغت، مفيش توقيت ولا ملعب مطبوعين.
enum MatchPhase { upcoming, ended, played, postponed, cancelled }

class LeagueMatch {
  LeagueMatch({
    required this.id,
    required this.seasonId,
    required this.tournamentId,
    required this.round,
    required this.date,
    required this.venue,
    required this.homeTeamId,
    required this.awayTeamId,
    this.group,
    this.status = MatchStatus.scheduled,
    List<SetScore>? sets,
  }) : sets = sets ?? <SetScore>[];

  final String id;
  final String seasonId;
  final String tournamentId;
  final String round;
  final DateTime date;
  final String venue;
  final String homeTeamId;
  final String awayTeamId;

  /// اسم المجموعة في الأدوار التمهيدية، أو null لو المسابقة من غير مجموعات.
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

  /// المباراة مؤجلة؟ الورقة الرسمية كاتبة «مؤجل» بدل التوقيت والملعب.
  bool get isPostponed => status == MatchStatus.postponed;

  /// المباراة ملغاة؟ الورقة الرسمية كاتبة «ملغى».
  bool get isCancelled => status == MatchStatus.cancelled;

  /// الحالة المعروضة، محسوبة من الوقت الحقيقي مش من علم ثابت في الداتا،
  /// والتأجيل والإلغاء بياخدوا الأولوية على «معادها عدّى» لأن الورقة هي اللي
  /// قالتها.
  MatchPhase get phase {
    if (isPlayed) return MatchPhase.played;
    if (isCancelled) return MatchPhase.cancelled;
    if (isPostponed) return MatchPhase.postponed;
    if (date.isBefore(DateTime.now())) return MatchPhase.ended;
    return MatchPhase.upcoming;
  }

  /// نص الحالة اللي بيتعرض في الكروت: النتيجة لو موجودة، وغير كده
  /// «النتيجة لم تحدد بعد» — سواء المباراة معادها عدّى من غير نتيجة،
  /// أو لسه قادمة. المباراة نفسها ومعادها بيفضلوا ظاهرين في الحالتين.
  String get phaseLabel => isPlayed ? scoreLabel : 'النتيجة لم تحدد بعد';

  /// نص الحالة للمباراة المؤجلة أو الملغاة: الحالة ظاهرة، والقاعدة العامة
  /// للنتيجة («النتيجة لم تحدد بعد») لسه معاها.
  String get statusLabel {
    if (isPostponed) return 'مؤجل · النتيجة لم تحدد بعد';
    if (isCancelled) return 'ملغى · النتيجة لم تحدد بعد';
    return phaseLabel;
  }

  int get homeSets => sets.isEmpty
      ? (homeScore ?? 0)
      : sets.where((SetScore s) => s.home > s.away).length;

  int get awaySets => sets.isEmpty
      ? (awayScore ?? 0)
      : sets.where((SetScore s) => s.away > s.home).length;

  int get homePoints =>
      sets.fold<int>(0, (int sum, SetScore s) => sum + s.home);

  int get awayPoints =>
      sets.fold<int>(0, (int sum, SetScore s) => sum + s.away);

  String? get winnerTeamId {
    if (!isPlayed) return null;
    if (homeSets == awaySets) return null;
    return homeSets > awaySets ? homeTeamId : awayTeamId;
  }

  /// النتيجة كما تُعرض في الجدول، مثال: ٣ - ١
  String get scoreLabel =>
      isPlayed ? '$homeSets - $awaySets' : 'النتيجة لم تحدد بعد';

  Map<String, dynamic> resultJson() => {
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
        : <String>{'postponed', 'مؤجل', 'deferred'}.contains(rawStatus)
            ? MatchStatus.postponed
            : <String>{'cancelled', 'canceled', 'ملغى', 'ملغي', 'الغى'}
                    .contains(rawStatus)
                ? MatchStatus.cancelled
                : MatchStatus.scheduled;
    final List<dynamic> rawSets = (json['sets'] as List<dynamic>?) ?? <dynamic>[];
    sets = rawSets
        .map((dynamic e) => SetScore.fromJson(e as Map<String, dynamic>))
        .toList();
    final Object? hs = json['homeScore'] ?? json['home_score'];
    final Object? asRaw = json['awayScore'] ?? json['away_score'];
    homeScore = hs is num ? hs.toInt() : null;
    awayScore = asRaw is num ? asRaw.toInt() : null;
  }
}

class Tournament {
  const Tournament({
    required this.id,
    required this.seasonId,
    required this.name,
    required this.format,
    required this.startDate,
    required this.endDate,
    required this.teamIds,
    required this.note,
  });

  final String id;
  final String seasonId;
  final String name;
  final String format;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> teamIds;
  final String note;
}

class LeagueVideo {
  const LeagueVideo({
    required this.id,
    required this.title,
    required this.url,
    required this.matchId,
    required this.addedAt,
  });

  final String id;
  final String title;
  final String url;
  final String? matchId;
  final DateTime addedAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'url': url,
        'matchId': matchId,
        'addedAt': addedAt.toIso8601String(),
      };

  factory LeagueVideo.fromJson(Map<String, dynamic> json) => LeagueVideo(
        id: json['id'] as String,
        title: json['title'] as String,
        url: json['url'] as String,
        matchId: json['matchId'] as String?,
        addedAt: DateTime.tryParse(json['addedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}
