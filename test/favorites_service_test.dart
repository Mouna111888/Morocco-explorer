
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:morocco_explorer/services/favorites_service.dart';
import 'package:morocco_explorer/data/destinations_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    favoriteIds.value = <String>{};
  });

  test('Ajouter une destination aux favoris', () async {
    await FavoritesService.toggleFavorite('chefchaouen');
    expect(FavoritesService.isFavorite('chefchaouen'), isTrue);
  });

  test('Supprimer une destination des favoris', () async {
    await FavoritesService.toggleFavorite('chefchaouen');
    await FavoritesService.toggleFavorite('chefchaouen');
    expect(FavoritesService.isFavorite('chefchaouen'), isFalse);
  });

  test('Ajouter plusieurs destinations', () async {
    await FavoritesService.toggleFavorite('chefchaouen');
    await FavoritesService.toggleFavorite('marrakech');
    expect(favoriteIds.value.length, 2);
  });

  test('Sauvegarder les favoris localement', () async {
    await FavoritesService.toggleFavorite('marrakech');

    final prefs = await SharedPreferences.getInstance();

    expect(
      prefs.getStringList('favorite_destinations'),
      ['marrakech'],
    );
  });

  test('Restaurer les favoris sauvegardes', () async {
    await FavoritesService.toggleFavorite('chefchaouen');

    favoriteIds.value = <String>{};

    await FavoritesService.loadFavorites();

    expect(FavoritesService.isFavorite('chefchaouen'), isTrue);
  });

  test('Charger une liste vide de favoris', () async {
    await FavoritesService.loadFavorites();
    expect(favoriteIds.value, isEmpty);
  });
}
