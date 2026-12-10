import 'package:flutter_test/flutter_test.dart';

import 'package:savorly/models/category.dart';
import 'package:savorly/models/meal.dart';

void main() {
  group('Category.fromJson', () {
    test('parses category details and handles missing optional values', () {
      final category = Category.fromJson({
        'idCategory': '1',
        'strCategory': 'Seafood',
        'strCategoryThumb': 'https://example.com/seafood.jpg',
      });

      expect(category.id, '1');
      expect(category.name, 'Seafood');
      expect(category.imageUrl, 'https://example.com/seafood.jpg');
      expect(category.description, isEmpty);
    });
  });

  group('Meal.fromJson', () {
    test('collects only populated ingredient fields with their measures', () {
      final meal = Meal.fromJson({
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken',
        'strIngredient1': 'soy sauce',
        'strMeasure1': '3/4 cup',
        'strIngredient2': '  ',
        'strIngredient3': 'water',
        'strMeasure3': null,
      });

      expect(meal.id, '52772');
      expect(meal.ingredients.map((item) => item.toString()).toList(), [
        '3/4 cup soy sauce',
        'water',
      ]);
    });

    test('round trips saved favorites', () {
      final original = Meal.fromJson({
        'idMeal': '1',
        'strMeal': 'Soup',
        'strMealThumb': 'https://example.com/soup.jpg',
        'ingredients': [
          {'name': 'carrot', 'measure': '1 cup'},
        ],
      });

      final restored = Meal.fromJson(original.toJson());
      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.ingredients.single.toString(), '1 cup carrot');
    });
  });
}
