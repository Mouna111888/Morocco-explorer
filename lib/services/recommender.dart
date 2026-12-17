
import '../data/destinations_data.dart';
import '../models/trip.dart';

List<ItineraryDay> recommendItinerary(TripPreferences p) {
  // Filtrer selon le budget et les centres d'intérêt
  final candidates = destinations
      .where((d) =>
          d.dailyBudget <= p.dailyBudget &&
          (p.categories.isEmpty ||
              p.categories.contains(d.category)))
      .toList();

  if (candidates.isEmpty) return [];

  // Classer selon la proximité avec le budget choisi
  candidates.sort((a, b) {
    final gapA = (p.dailyBudget - a.dailyBudget).abs();
    final gapB = (p.dailyBudget - b.dailyBudget).abs();

    final comparison = gapA.compareTo(gapB);

    if (comparison != 0) {
      return comparison;
    }

    // Priorité aux destinations populaires en cas d'égalité
    return (b.popular ? 1 : 0)
        .compareTo(a.popular ? 1 : 0);
  });

  // Générer l'itinéraire
  final result = <ItineraryDay>[];

  for (var day = 1; day <= p.days; day++) {
    final dest =
        candidates[((day - 1) ~/ 2) % candidates.length];

    result.add(ItineraryDay(
      day: day,
      destination: dest,
      activityIndex: day - 1,
    ));
  }

  return result;
}
