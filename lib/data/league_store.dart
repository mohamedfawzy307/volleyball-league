import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/league.dart';
import 'league_data.dart' as data;
import 'league_json.dart';

/// مخزن بيانات الدوري: بيانات البداية + أي تعديلات يحفظها المستخدم على الجهاز.
class LeagueStore extends ChangeNotifier {
  LeagueStore._();

  static final LeagueStore instance = LeagueStore._();

  static const String _matchesKey = 'vl.results.v1';
  static const String _videosKey = 'vl.videos.v1';
  static const String _seasonKey = 'vl.season.v1';

  final List<Season> seasons = <Season>[];
  final List<Team> teams = <Team>[];
  final List<Tournament> tournaments = <Tournament>[];

  List<LeagueMatch> matches = <LeagueMatch>[];
  List<LeagueVideo> videos = <LeagueVideo>[];
  String selectedSeasonId = '';
  bool loaded = false;

  /// هل البيانات جت من الـJSON البعيد ولا من النسخة المدمجة.
  bool feedFromRemote = false;
  String? feedUpdated;

  Future<void> load() async {
    await _loadFeed();
    videos = <LeagueVideo>[];
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? rawMatches = prefs.getString(_matchesKey);
      if (rawMatches != null && rawMatches.isNotEmpty) {
        final Map<String, dynamic> saved =
            jsonDecode(rawMatches) as Map<String, dynamic>;
        for (final LeagueMatch match in matches) {
          final Object? entry = saved[match.id];
          if (entry is Map<String, dynamic>) {
            match.applyResultJson(entry);
          }
        }
      }
      final String? rawVideos = prefs.getString(_videosKey);
      if (rawVideos != null && rawVideos.isNotEmpty) {
        final List<dynamic> list = jsonDecode(rawVideos) as List<dynamic>;
        videos = list
            .map((dynamic e) => LeagueVideo.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      final String? season = prefs.getString(_seasonKey);
      if (season != null && seasons.any((Season s) => s.id == season)) {
        selectedSeasonId = season;
      }
    } catch (_) {
      // التخزين المحلي غير متاح: يعمل التطبيق ببيانات البداية فقط.
    }
    if (selectedSeasonId.isEmpty && seasons.isNotEmpty) {
      selectedSeasonId = seasons.first.id;
    }
    loaded = true;
    notifyListeners();
  }

  /// تحميل الجداول: النسخة المدمجة أولًا (بتشتغل أوفلاين)، وبعدين نحاول
  /// نجيب الأحدث من الـfeed البعيد.
  Future<void> _loadFeed() async {
    Map<String, dynamic>? raw;
    feedFromRemote = false;
    try {
      final String bundled = await rootBundle.loadString(data.bundledFeedAsset);
      final Object? parsed = jsonDecode(bundled);
      if (parsed is Map<String, dynamic>) raw = parsed;
    } catch (_) {}
    try {
      // كسر الكاش: raw.githubusercontent بيخزّن النسخة ٥ دقايق، فبنبعت
      // رقم عشوائي مع كل طلب عشان التطبيق يشوف أي تعديل في الـfeed فورًا.
      final Uri feedUri = Uri.parse(data.feedUrl).replace(
        queryParameters: <String, String>{
          'v': '${DateTime.now().millisecondsSinceEpoch}',
        },
      );
      final http.Response response = await http.get(
        feedUri,
        headers: const <String, String>{'Cache-Control': 'no-cache'},
      ).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final Object? remote = jsonDecode(utf8.decode(response.bodyBytes));
        if (remote is Map<String, dynamic> && remote['matches'] is List) {
          final LeagueFeed parsed = LeagueFeed.fromJson(remote);
          // الملف البعيد مايصفّرش التطبيق: لازم يكون فيه مباريات ومواسم.
          if (parsed.matches.isNotEmpty && parsed.seasons.isNotEmpty) {
            _applyFeed(parsed);
            feedFromRemote = true;
            return;
          }
        }
      }
    } catch (_) {
      // مفيش نت: نكمل بالنسخة المدمجة.
    }
    if (raw == null) return;
    try {
      _applyFeed(LeagueFeed.fromJson(raw));
    } catch (_) {}
  }

  void _applyFeed(LeagueFeed feed) {
    seasons
      ..clear()
      ..addAll(feed.seasons);
    teams
      ..clear()
      ..addAll(feed.teams);
    tournaments
      ..clear()
      ..addAll(feed.tournaments);
    matches = feed.matches;
    feedUpdated = feed.updated;
  }

  Team teamById(String id) {
    for (final Team team in teams) {
      if (team.id == id) return team;
    }
    return Team(id: id, name: id, shortName: id, colorValue: 0xFF607D8B);
  }

  Season get selectedSeason {
    for (final Season season in seasons) {
      if (season.id == selectedSeasonId) return season;
    }
    if (seasons.isNotEmpty) return seasons.first;
    // البيانات لسه بتحمّل: مفيش مواسم لسه، و`seasons.first` هنا بتضرب.
    return const Season(id: '', name: '—', year: 2026);
  }

  List<LeagueMatch> get seasonMatches {
    final List<LeagueMatch> list = matches
        .where((LeagueMatch m) => m.seasonId == selectedSeasonId)
        .toList();
    list.sort((LeagueMatch a, LeagueMatch b) => a.date.compareTo(b.date));
    return list;
  }

  /// فرق الموسم المختار فقط (كل مرحلة لها فرقها حتى لو تشابهت الأسماء).
  List<Team> get seasonTeams {
    final Set<String> ids = <String>{
      for (final LeagueMatch m in seasonMatches) ...<String>[m.homeTeamId, m.awayTeamId],
    };
    final List<Team> list =
        teams.where((Team t) => ids.contains(t.id)).toList();
    list.sort((Team a, Team b) => a.name.compareTo(b.name));
    return list;
  }

  /// كل المراحل السنية اللي النادي ده بيلعب فيها (بنفس الاسم)، الموسم المختار الأول.
  List<ClubEntry> clubEntries(String clubName) {
    final List<ClubEntry> out = <ClubEntry>[];
    for (final Season season in seasons) {
      Team? found;
      final List<LeagueMatch> seasonMatchesForClub = <LeagueMatch>[];
      for (final LeagueMatch m in matches) {
        if (m.seasonId != season.id) continue;
        final Team home = teamById(m.homeTeamId);
        final Team away = teamById(m.awayTeamId);
        if (home.name == clubName) found ??= home;
        if (away.name == clubName) found ??= away;
        if (home.name == clubName || away.name == clubName) {
          seasonMatchesForClub.add(m);
        }
      }
      if (found == null || seasonMatchesForClub.isEmpty) continue;
      seasonMatchesForClub
          .sort((LeagueMatch a, LeagueMatch b) => a.date.compareTo(b.date));
      out.add(ClubEntry(
        season: season,
        team: found,
        matches: seasonMatchesForClub,
      ));
    }
    out.sort((ClubEntry a, ClubEntry b) {
      if (a.season.id == selectedSeasonId) return -1;
      if (b.season.id == selectedSeasonId) return 1;
      return 0;
    });
    return out;
  }

  /// مجموعات الموسم المختار بترتيب ظهورها في الـfeed.
  /// فاضية لو المسابقة من غير مجموعات (دوري واحد).
  List<String> get seasonGroups {
    final List<String> order = <String>[];
    for (final LeagueMatch m in matches) {
      if (m.seasonId != selectedSeasonId) continue;
      final String? g = m.group;
      if (g != null && g.isNotEmpty && !order.contains(g)) order.add(g);
    }
    return order;
  }

  /// مباريات مجموعة واحدة داخل الموسم المختار.
  List<LeagueMatch> matchesInGroup(String group) => seasonMatches
      .where((LeagueMatch m) => m.group == group)
      .toList();

  /// فرق مجموعة واحدة، مستخرجة من مبارياتها.
  List<Team> teamsInGroup(String group) {
    final Set<String> ids = <String>{
      for (final LeagueMatch m in matchesInGroup(group))
        ...<String>[m.homeTeamId, m.awayTeamId],
    };
    final List<Team> list = teams.where((Team t) => ids.contains(t.id)).toList();
    list.sort((Team a, Team b) => a.name.compareTo(b.name));
    return list;
  }

  List<LeagueMatch> get playedMatches =>
      seasonMatches.where((LeagueMatch m) => m.isPlayed).toList();

  /// المباريات اللي لسه جاية بس: معادها في المستقبل ومفيش نتيجة.
  List<LeagueMatch> get upcomingMatches => seasonMatches
      .where((LeagueMatch m) => m.phase == MatchPhase.upcoming)
      .toList();

  List<Tournament> get seasonTournaments => tournaments
      .where((Tournament t) => t.seasonId == selectedSeasonId)
      .toList();

  List<LeagueMatch> matchesForTeam(String teamId) => seasonMatches
      .where((LeagueMatch m) =>
          m.homeTeamId == teamId || m.awayTeamId == teamId)
      .toList();

  LeagueMatch? matchById(String? id) {
    if (id == null) return null;
    for (final LeagueMatch match in matches) {
      if (match.id == id) return match;
    }
    return null;
  }

  List<LeagueVideo> get seasonVideos {
    final List<LeagueVideo> list = videos.where((LeagueVideo video) {
      final LeagueMatch? match = matchById(video.matchId);
      return match == null || match.seasonId == selectedSeasonId;
    }).toList();
    list.sort((LeagueVideo a, LeagueVideo b) => b.addedAt.compareTo(a.addedAt));
    return list;
  }

  List<LeagueVideo> videosForMatch(String matchId) =>
      videos.where((LeagueVideo v) => v.matchId == matchId).toList();

  Future<void> setSeason(String seasonId) async {
    selectedSeasonId = seasonId;
    notifyListeners();
    await _write(_seasonKey, seasonId);
  }

  Future<void> saveResult(String matchId, List<SetScore> sets) async {
    final LeagueMatch? match = matchById(matchId);
    if (match == null) return;
    match.sets = sets;
    match.status = sets.isEmpty ? MatchStatus.scheduled : MatchStatus.played;
    notifyListeners();
    await _persistMatches();
  }

  Future<void> clearResult(String matchId) async {
    final LeagueMatch? match = matchById(matchId);
    if (match == null) return;
    match.sets = <SetScore>[];
    match.status = MatchStatus.scheduled;
    notifyListeners();
    await _persistMatches();
  }

  Future<void> addVideo({
    required String title,
    required String url,
    String? matchId,
  }) async {
    videos.add(LeagueVideo(
      id: 'v-${DateTime.now().microsecondsSinceEpoch}',
      title: title,
      url: url,
      matchId: matchId,
      addedAt: DateTime.now(),
    ));
    notifyListeners();
    await _persistVideos();
  }

  Future<void> updateVideoUrl(String videoId, String url) async {
    for (int i = 0; i < videos.length; i++) {
      if (videos[i].id == videoId) {
        videos[i] = LeagueVideo(
          id: videos[i].id,
          title: videos[i].title,
          url: url,
          matchId: videos[i].matchId,
          addedAt: videos[i].addedAt,
        );
      }
    }
    notifyListeners();
    await _persistVideos();
  }

  Future<void> removeVideo(String videoId) async {
    videos.removeWhere((LeagueVideo v) => v.id == videoId);
    notifyListeners();
    await _persistVideos();
  }

  Future<void> resetAll() async {
    await _loadFeed();
    videos = <LeagueVideo>[];
    if (seasons.isNotEmpty) selectedSeasonId = seasons.first.id;
    notifyListeners();
    await _persistMatches();
    await _persistVideos();
    await _write(_seasonKey, selectedSeasonId);
  }

  Future<void> _persistMatches() async {
    final Map<String, dynamic> data = <String, dynamic>{
      for (final LeagueMatch match in matches) match.id: match.resultJson(),
    };
    await _write(_matchesKey, jsonEncode(data));
  }

  Future<void> _persistVideos() async {
    await _write(
      _videosKey,
      jsonEncode(videos.map((LeagueVideo v) => v.toJson()).toList()),
    );
  }

  Future<void> _write(String key, String value) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    } catch (_) {
      // تجاهل: البيانات تبقى في الذاكرة لهذه الجلسة.
    }
  }
}

/// مرحلة سنية واحدة لنادي معيّن: الموسم + فريقه فيه + مبارياته.
class ClubEntry {
  ClubEntry({
    required this.season,
    required this.team,
    required this.matches,
  });

  final Season season;
  final Team team;
  final List<LeagueMatch> matches;
}
