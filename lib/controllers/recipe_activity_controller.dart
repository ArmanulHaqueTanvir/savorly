import 'package:get/get.dart';

import '../models/meal.dart';
import '../services/recipe_activity_storage.dart';

class RecipeActivityController extends GetxController {
  RecipeActivityController(this._storage);

  final RecipeActivityStorage _storage;
  final recentlyViewed = <Meal>[].obs;
  final cookedMeals = <Meal>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  Future<void>? _loading;

  @override
  void onInit() {
    super.onInit();
    _loading = loadActivity();
  }

  Future<void> loadActivity() {
    final operation = _readActivity();
    _loading = operation;
    return operation;
  }

  Future<void> _readActivity() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final results = await Future.wait([
        _storage.loadRecent(),
        _storage.loadCooked(),
      ]);
      recentlyViewed.assignAll(results[0]);
      cookedMeals.assignAll(results[1]);
    } catch (error) {
      errorMessage.value = 'Could not load recipe history. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> recordViewed(Meal meal) async {
    await _loading;
    final updated = [
      meal,
      ...recentlyViewed.where((item) => item.id != meal.id),
    ].take(20).toList();
    try {
      await _storage.saveRecent(updated);
      recentlyViewed.assignAll(updated);
    } catch (error) {
      Get.snackbar('History not saved', 'Please try again.');
    }
  }

  Future<void> markCooked(Meal meal) async {
    await _loading;
    final updated = [
      meal,
      ...cookedMeals.where((item) => item.id != meal.id),
    ].take(30).toList();
    try {
      await _storage.saveCooked(updated);
      cookedMeals.assignAll(updated);
      Get.snackbar('Added to Made It', 'Your cooked recipes are saved.');
    } catch (error) {
      Get.snackbar('Recipe not saved', 'Please try again.');
    }
  }
}
