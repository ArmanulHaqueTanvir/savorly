import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const _storageKey = 'saved_meals';

  Future<List<Meal>> loadFavorites() async {
    final preferences = await SharedPreferences.getInstance();
    final savedMeals = preferences.getStringList(_storageKey) ?? [];
    return savedMeals.map((item) {
      final decoded = jsonDecode(item);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('A saved recipe could not be read.');
      }
      return Meal.fromJson(decoded);
    }).toList();
  }

  Future<void> saveFavorites(List<Meal> meals) async {
    final preferences = await SharedPreferences.getInstance();
    final savedMeals = meals.map((meal) => jsonEncode(meal.toJson())).toList();
    final saved = await preferences.setStringList(_storageKey, savedMeals);
    if (!saved) {
      throw Exception('Favorites could not be saved on this device.');
    }
  }
}
