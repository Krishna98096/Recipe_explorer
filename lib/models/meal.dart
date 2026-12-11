class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<Ingredient> ingredients;

  factory Meal.fromJson(Map<String, dynamic> json) {
    final customIngredients = json['ingredients'];
    final ingredients = <Ingredient>[];

    if (customIngredients is List) {
      for (final item in customIngredients) {
        if (item is Map<String, dynamic>) {
          final ingredient = item['ingredient'] as String? ?? '';
          final measure = item['measure'] as String? ?? '';
          if (ingredient.isNotEmpty) {
            ingredients.add(Ingredient(ingredient, measure));
          }
        }
      }
    } else {
      for (var index = 1; index <= 20; index++) {
        final ingredient = json['strIngredient$index'] as String? ?? '';
        final measure = json['strMeasure$index'] as String? ?? '';
        if (ingredient.trim().isNotEmpty) {
          ingredients.add(Ingredient(ingredient.trim(), measure.trim()));
        }
      }
    }

    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Untitled recipe',
      thumbnail: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': thumbnail,
    'strCategory': category,
    'strArea': area,
    'strInstructions': instructions,
    'ingredients': ingredients
        .map((item) => {'ingredient': item.name, 'measure': item.measure})
        .toList(),
  };
}

class Ingredient {
  const Ingredient(this.name, this.measure);

  final String name;
  final String measure;
}
