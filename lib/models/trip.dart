import 'destination.dart';

/// Ce que l'utilisateur saisit dans l'écran Préférences
class TripPreferences {
  final int dailyBudget; // MAD par jour
  final int days;
  final Set<String> categories; // vide = toutes les catégories

  const TripPreferences({
    required this.dailyBudget,
    required this.days,
    required this.categories,
  });
}

/// Un jour de l'itinéraire recommandé
class ItineraryDay {
  final int day; // 1, 2, 3...
  final Destination destination;
  final int activityIndex; // quelle activité de la destination

  const ItineraryDay({
    required this.day,
    required this.destination,
    required this.activityIndex,
  });
}