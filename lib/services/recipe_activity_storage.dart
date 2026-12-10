import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class RecipeActivityStorage {
  static const _recentKey = 'recently_viewed_meals';
  static const _cookedKey = 'cooked_meals';

  Future<List<Meal>> loadRecent() => _load(_recentKey);

  Future<List<Meal>> loadCooked() => _load(_cookedKey);

  Future<void> saveRecent(List<Meal> meals) => _save(_recentKey, meals);

  Future<void> saveCooked(List<Meal> meals) => _save(_cookedKey, meals);

  Future<List<Meal>> _load(String key) async {
    final preferences = await SharedPreferences.getInstance();
    final entries = preferences.getStringList(key) ?? [];
    return entries.map((entry) {
      final decoded = jsonDecode(entry);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException(
          'A recipe activity record could not be read.',
        );
      }
      return Meal.fromJson(decoded);
    }).toList();
  }

  Future<void> _save(String key, List<Meal> meals) async {
    final preferences = await SharedPreferences.getInstance();
    final entries = meals.map((meal) => jsonEncode(meal.toJson())).toList();
    final saved = await preferences.setStringList(key, entries);
    if (!saved) {
      throw Exception('Recipe activity could not be saved on this device.');
    }
  }
}
