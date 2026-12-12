import '../data/destinations_data.dart';
import '../models/trip.dart';

/// VERSION TEMPORAIRE : Meryem remplacera la logique de cette fonction.
/// Entrée : les préférences. Sortie : la liste des jours de l'itinéraire.
List<ItineraryDay> recommendItinerary(TripPreferences p) {
  final candidates = destinations
      .where((d) =>
          d.dailyBudget <= p.dailyBudget &&
          (p.categories.isEmpty || p.categories.contains(d.category)))
      .toList();

  if (candidates.isEmpty) return [];

  // Les destinations populaires d'abord
  candidates.sort((a, b) => (b.popular ? 1 : 0).compareTo(a.popular ? 1 : 0));

  // 2 jours par destination
  final result = <ItineraryDay>[];
  for (var day = 1; day <= p.days; day++) {
    final dest = candidates[((day - 1) ~/ 2) % candidates.length];
    result.add(ItineraryDay(
      day: day,
      destination: dest,
      activityIndex: day - 1,
    ));
  }
  return result;
}