
import 'package:shared_preferences/shared_preferences.dart';
import '../data/destinations_data.dart';

class FavoritesService {
  static const String _key = 'favorite_destinations';

  // Charger les favoris sauvegardés
  static Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_key) ?? [];
    favoriteIds.value = savedIds.toSet();
  }

  // Sauvegarder les favoris
  static Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      _key,
      favoriteIds.value.toList(),
    );
  }

  // Vérifier si une destination est favorite
  static bool isFavorite(String id) {
    return favoriteIds.value.contains(id);
  }

  // Ajouter ou supprimer une destination
  static Future<void> toggleFavorite(String id) async {
    final next = Set<String>.from(favoriteIds.value);

    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }

    favoriteIds.value = next;

    await saveFavorites();
  }
}
