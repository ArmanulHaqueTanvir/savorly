import 'package:get/get.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';

class FavoritesController extends GetxController {
  FavoritesController(this._storage);

  final FavoritesStorage _storage;
  final favorites = <Meal>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  bool _isLoaded = false;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  bool contains(String mealId) => favorites.any((meal) => meal.id == mealId);

  Future<void> loadFavorites() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      favorites.assignAll(await _storage.loadFavorites());
      _isLoaded = true;
    } catch (error) {
      errorMessage.value =
          'Could not read saved favorites. Try loading them again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggle(Meal meal) async {
    final updated = List<Meal>.from(favorites);
    if (updated.any((savedMeal) => savedMeal.id == meal.id)) {
      updated.removeWhere((savedMeal) => savedMeal.id == meal.id);
    } else {
      updated.add(meal);
    }

    try {
      await _storage.saveFavorites(updated);
      favorites.assignAll(updated);
      errorMessage.value = '';
    } catch (error) {
      Get.snackbar('Favorites not saved', 'Please try again.');
    }
  }

  bool get hasLoaded => _isLoaded;
}
