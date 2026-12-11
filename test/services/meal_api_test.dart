import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/services/featured_recipes.dart';
import 'package:recipe_explorer/services/meal_api.dart';

void main() {
  test(
    'Nepali cuisine includes a complete momo recipe without network access',
    () async {
      final meals = await MealApi.byCategory('Nepali Cuisine');

      expect(meals, hasLength(4));
      expect(meals.first.name, 'Nepali Chicken Momo');
      for (final meal in meals) {
        expect(meal.area, 'Nepal');
        expect(meal.ingredients, isNotEmpty);
        expect(meal.instructions, isNotEmpty);
        expect(meal.thumbnail, startsWith('assets/images/'));
      }
    },
  );

  test('every local recipe has a bundled photo', () {
    final meals = [...featuredRecipes, ...nepaliRecipes];
    for (final meal in meals) {
      expect(meal.thumbnail, isNotEmpty, reason: meal.name);
      expect(
        File(meal.thumbnail).existsSync(),
        isTrue,
        reason: '${meal.name} image missing: ${meal.thumbnail}',
      );
    }
  });
}
