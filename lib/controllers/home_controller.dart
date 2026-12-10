import 'package:get/get.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';

class HomeController extends GetxController {
  HomeController(this._api);

  final MealApi _api;
  final categories = <Category>[].obs;
  final recommendations = <Meal>[].obs;
  final recipesOfWeek = <Meal>[].obs;
  final breakfastMeals = <Meal>[].obs;
  final isLoading = false.obs;
  final isDiscoveriesLoading = false.obs;
  final errorMessage = ''.obs;
  final discoveriesError = ''.obs;
  final isRandomLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      categories.assignAll(await _api.fetchCategories());
      await loadDiscoveries();
    } catch (error) {
      errorMessage.value = _readableError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadDiscoveries() async {
    if (categories.isEmpty) return;
    isDiscoveriesLoading.value = true;
    discoveriesError.value = '';
    try {
      final categoryNames = categories.map((item) => item.name).toSet();
      final names = ['Breakfast', 'Chicken', 'Pasta', 'Seafood', 'Dessert'];
      final availableNames = names
          .where(categoryNames.contains)
          .toList(growable: false);
      final results = await Future.wait(
        availableNames.map(_api.fetchMealsForCategory),
      );
      final mealsByCategory = <String, List<Meal>>{
        for (var index = 0; index < availableNames.length; index++)
          availableNames[index]: results[index],
      };

      recommendations.assignAll(
        <Meal>[
          ...(mealsByCategory['Chicken'] ?? []),
          ...(mealsByCategory['Pasta'] ?? []),
          ...(mealsByCategory['Seafood'] ?? []),
        ].take(12),
      );
      breakfastMeals.assignAll(mealsByCategory['Breakfast'] ?? []);
      recipesOfWeek.assignAll(
        <Meal>[
          ...(mealsByCategory['Dessert'] ?? []),
          ...(mealsByCategory['Breakfast'] ?? []),
        ].take(12),
      );
    } catch (error) {
      discoveriesError.value = _readableError(error);
    } finally {
      isDiscoveriesLoading.value = false;
    }
  }

  Future<Meal?> loadRandomMeal() async {
    isRandomLoading.value = true;
    try {
      final meal = await _api.fetchRandomMeal();
      if (meal == null) {
        Get.snackbar('No recipe found', 'Please try again in a moment.');
      }
      return meal;
    } catch (error) {
      Get.snackbar('Could not load a recipe', _readableError(error));
      return null;
    } finally {
      isRandomLoading.value = false;
    }
  }

  String _readableError(Object error) {
    if (error is FormatException) return error.message;
    return 'Could not connect to recipes. Check your internet connection and try again.';
  }
}
