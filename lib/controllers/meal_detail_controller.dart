import 'package:get/get.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class MealDetailController extends GetxController {
  MealDetailController(this.mealId, this._api);

  final String mealId;
  final MealApi _api;
  final meal = Rxn<Meal>();
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadMeal();
  }

  Future<void> loadMeal() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final loadedMeal = await _api.fetchMeal(mealId);
      if (loadedMeal == null) {
        errorMessage.value = 'This recipe is no longer available.';
      } else {
        meal.value = loadedMeal;
      }
    } catch (error) {
      errorMessage.value = error is FormatException
          ? error.message
          : 'Could not load this recipe. Check your internet connection and try again.';
    } finally {
      isLoading.value = false;
    }
  }
}
