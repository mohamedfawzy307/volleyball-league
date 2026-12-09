import 'package:material_ui/material_ui.dart';

import '../data/league_store.dart';
import '../models/league.dart';
import '../theme.dart';
import '../widgets/common.dart';

class TournamentsScreen extends StatelessWidget {
  const TournamentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LeagueStore store = LeagueStore.instance;
    final List<Tournament> tournaments = store.seasonTournaments;

    return Scaffold(
      appBar: AppBar(title: const Text('البطولات')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: <Widget>[
          if (tournaments.isEmpty)
            const EmptyState(
              icon: Icons.emoji_events,
              title: 'لا توجد بطولات',
              message: 'لم تُضف بطولات لهذا الموسم بعد.',
            )
          else
            for (final Tournament tournament in tournaments)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            width: 40,
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: kAccent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.emoji_events, color: kAccent),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              tournament.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: kInk,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        label: 'النظام',
                        value: tournament.format,
                      ),
                      _InfoRow(
                        label: 'المدة',
                        value:
                            '${formatDate(tournament.startDate)} — ${formatDate(tournament.endDate)}',
                      ),
                      _InfoRow(
                        label: 'الفرق',
                        value: '${tournament.teamIds.length} فرق',
                      ),
                      _InfoRow(
                        label: 'المباريات',
                        value:
                            '${store.seasonMatches.where((LeagueMatch m) => m.tournamentId == tournament.id).length} مباراة في الجدول',
                      ),
                      const SizedBox(height: 10),
                      Text(
                        tournament.note,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: kInkSoft,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 64,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12, color: kInkSoft),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12.5, color: kInk),
            ),
          ),
        ],
      ),
    );
  }
}
