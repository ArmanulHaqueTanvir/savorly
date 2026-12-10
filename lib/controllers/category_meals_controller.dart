import 'package:get/get.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';

class CategoryMealsController extends GetxController {
  CategoryMealsController(this.category, this._api);

  final Category category;
  final MealApi _api;
  final meals = <Meal>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadMeals();
  }

  Future<void> loadMeals() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      meals.assignAll(await _api.fetchMealsForCategory(category.name));
    } catch (error) {
      errorMessage.value = _readableError(error);
    } finally {
      isLoading.value = false;
    }
  }

  String _readableError(Object error) {
    if (error is FormatException) return error.message;
    return 'Could not load meals. Check your internet connection and try again.';
  }
}
