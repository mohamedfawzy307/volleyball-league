import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:volleyball_league/data/league_json.dart';
import 'package:volleyball_league/logic/match_filters.dart';
import 'package:volleyball_league/models/league.dart';

/// فلتر الفريق والملعب في تاب المباريات: بيتحسب من الـfeed الحقيقي،
/// وبيشتغل فوق فلتر الحالة من غير ما يغيّر حالات المباريات.
void main() {
  final String raw = File('assets/data/league.json').readAsStringSync();
  final LeagueFeed feed =
      LeagueFeed.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  final List<LeagueMatch> stage = feed.matches
      .where((LeagueMatch m) => m.seasonId == 's-10g')
      .toList()
    ..sort((LeagueMatch a, LeagueMatch b) => a.date.compareTo(b.date));

  test('من غير فلتر القائمة بترجع زي ما هي', () {
    final List<LeagueMatch> out = filterMatches(stage);
    expect(out.length, stage.length);
    expect(out.first.id, stage.first.id);
    expect(out.last.id, stage.last.id);
  });

  test('فلتر الفريق بيرجع مبارياته هو بس، أرض وضيف', () {
    final String teamId = stage.first.homeTeamId;
    final List<LeagueMatch> expected = stage
        .where((LeagueMatch m) =>
            m.homeTeamId == teamId || m.awayTeamId == teamId)
        .toList();
    final List<LeagueMatch> out = filterMatches(stage, teamId: teamId);
    expect(out.length, expected.length);
    expect(teamMatchesCount(stage, teamId), expected.length);
    for (final LeagueMatch m in out) {
      expect(
        m.homeTeamId == teamId || m.awayTeamId == teamId,
        isTrue,
        reason: m.id,
      );
    }
    expect(out.length, lessThan(stage.length));
  });

  test('فلتر الملعب بيرجع مباريات الملعب ده بس', () {
    final List<String> venues = venuesOf(stage);
    expect(venues, isNotEmpty);
    final String venue = venues.first;
    final List<LeagueMatch> out = filterMatches(stage, venue: venue);
    expect(out, isNotEmpty);
    for (final LeagueMatch m in out) {
      expect(m.venue, venue, reason: m.id);
    }
    final int total = stage.where((LeagueMatch m) => m.venue == venue).length;
    expect(out.length, total);
  });

  test('الفريق والملعب مع بعض = تقاطع الاتنين', () {
    final String teamId = stage.first.homeTeamId;
    final String venue = stage.first.venue;
    final List<LeagueMatch> out =
        filterMatches(stage, teamId: teamId, venue: venue);
    expect(out, isNotEmpty);
    for (final LeagueMatch m in out) {
      expect(m.homeTeamId == teamId || m.awayTeamId == teamId, isTrue);
      expect(m.venue, venue);
    }
    expect(
      out.length,
      filterMatches(stage, teamId: teamId)
          .where((LeagueMatch m) => m.venue == venue)
          .length,
    );
  });

  test('الفلترة مش بتشيل «مؤجل» ولا «ملغى»', () {
    final List<LeagueMatch> cancelled =
        stage.where((LeagueMatch m) => m.isCancelled).toList();
    expect(cancelled, hasLength(1));
    final LeagueMatch cancelledMatch = cancelled.single;
    final List<LeagueMatch> byTeam =
        filterMatches(stage, teamId: cancelledMatch.homeTeamId);
    expect(byTeam.map((LeagueMatch m) => m.id), contains(cancelledMatch.id));
    final LeagueMatch kept =
        byTeam.firstWhere((LeagueMatch m) => m.id == cancelledMatch.id);
    expect(kept.statusLabel, 'ملغى · النتيجة لم تحدد بعد');
    // الملغاة مالهاش ملعب مطبوع، فمش بتظهر تحت أي فلتر ملعب.
    expect(kept.venue, isEmpty);
    expect(venuesOf(stage), isNot(contains('')));

    final List<LeagueMatch> postponed =
        feed.matches.where((LeagueMatch m) => m.isPostponed).toList();
    expect(postponed, isNotEmpty);
    final LeagueMatch first = postponed.first;
    final List<LeagueMatch> byPostponedTeam =
        filterMatches(feed.matches, teamId: first.homeTeamId);
    expect(byPostponedTeam.map((LeagueMatch m) => m.id), contains(first.id));
    expect(
      byPostponedTeam
          .firstWhere((LeagueMatch m) => m.id == first.id)
          .statusLabel,
      'مؤجل · النتيجة لم تحدد بعد',
    );
  });

  test('الملاعب من غير تكرار ومرتبة', () {
    final List<String> venues = venuesOf(stage);
    expect(venues.toSet().length, venues.length);
    final List<String> sorted = List<String>.of(venues)..sort();
    expect(venues, sorted);
  });
}
