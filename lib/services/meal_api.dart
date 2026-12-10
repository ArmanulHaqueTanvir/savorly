import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('/categories.php');
    final entries = data['categories'];
    if (entries is! List) {
      throw const FormatException('The categories response was invalid.');
    }
    return entries
        .whereType<Map>()
        .map((item) => Category.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<List<Meal>> fetchMealsForCategory(String category) async {
    return _mealsFrom('/filter.php', {'c': category});
  }

  Future<List<Meal>> searchMeals(String query) async {
    return _mealsFrom('/search.php', {'s': query});
  }

  Future<Meal?> fetchMeal(String id) async {
    final meals = await _mealsFrom('/lookup.php', {'i': id});
    return meals.isEmpty ? null : meals.first;
  }

  Future<Meal?> fetchRandomMeal() async {
    final meals = await _mealsFrom('/random.php', const {});
    return meals.isEmpty ? null : meals.first;
  }

  Future<List<Meal>> _mealsFrom(
    String endpoint,
    Map<String, String> parameters,
  ) async {
    final data = await _getJson(endpoint, parameters);
    final entries = data['meals'];
    if (entries == null) return [];
    if (entries is! List) {
      throw const FormatException('The meals response was invalid.');
    }
    return entries
        .whereType<Map>()
        .map((item) => Meal.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Map<String, dynamic>> _getJson(
    String endpoint, [
    Map<String, String> parameters = const {},
  ]) async {
    final uri = Uri.parse(
      '$_baseUrl$endpoint',
    ).replace(queryParameters: parameters);
    final response = await http.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('The recipe service returned ${response.statusCode}.');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('The recipe service returned invalid data.');
    }
    return decoded;
  }
}
