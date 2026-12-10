class Ingredient {
  const Ingredient({required this.name, required this.measure});

  final String name;
  final String measure;

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json['name']?.toString() ?? '',
      measure: json['measure']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'name': name, 'measure': measure};

  @override
  String toString() =>
      [measure, name].where((part) => part.trim().isNotEmpty).join(' ');
}

class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.youtubeUrl = '',
    this.ingredients = const [],
  });

  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String area;
  final String instructions;
  final String youtubeUrl;
  final List<Ingredient> ingredients;

  factory Meal.fromJson(Map<String, dynamic> json) {
    final savedIngredients = json['ingredients'];
    final ingredients = <Ingredient>[];

    if (savedIngredients is List) {
      for (final item in savedIngredients) {
        if (item is Map) {
          final ingredient = Ingredient.fromJson(
            Map<String, dynamic>.from(item),
          );
          if (ingredient.name.trim().isNotEmpty) {
            ingredients.add(ingredient);
          }
        }
      }
    } else {
      for (var index = 1; index <= 20; index++) {
        final name = _value(json['strIngredient$index']);
        if (name.isNotEmpty) {
          ingredients.add(
            Ingredient(name: name, measure: _value(json['strMeasure$index'])),
          );
        }
      }
    }

    return Meal(
      id: _value(json['idMeal']),
      name: _value(json['strMeal'], fallback: 'Unknown meal'),
      imageUrl: _value(json['strMealThumb']),
      category: _value(json['strCategory']),
      area: _value(json['strArea']),
      instructions: _value(json['strInstructions']),
      youtubeUrl: _value(json['strYoutube']),
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': imageUrl,
    'strCategory': category,
    'strArea': area,
    'strInstructions': instructions,
    'strYoutube': youtubeUrl,
    'ingredients': ingredients
        .map((ingredient) => ingredient.toJson())
        .toList(),
  };

  static String _value(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }
}
