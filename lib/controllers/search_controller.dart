import 'package:get/get.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class SearchController extends GetxController {
  SearchController(this._api);

  final MealApi _api;
  final results = <Meal>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final hasSearched = false.obs;
  int _requestNumber = 0;

  Future<void> search(String query) async {
    final cleanedQuery = query.trim();
    final requestNumber = ++_requestNumber;
    errorMessage.value = '';
    hasSearched.value = cleanedQuery.isNotEmpty;
    if (cleanedQuery.isEmpty) {
      results.clear();
      isLoading.value = false;
      return;
    }

    isLoading.value = true;
    try {
      final meals = await _api.searchMeals(cleanedQuery);
      if (requestNumber == _requestNumber) results.assignAll(meals);
    } catch (error) {
      if (requestNumber == _requestNumber) {
        errorMessage.value = error is FormatException
            ? error.message
            : 'Search failed. Check your internet connection and try again.';
      }
    } finally {
      if (requestNumber == _requestNumber) isLoading.value = false;
    }
  }
}
