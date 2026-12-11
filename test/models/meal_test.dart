import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal.fromJson parses details and ignores empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strMealThumb': 'https://example.test/meal.png',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strInstructions': 'Bake until cooked.',
      'strIngredient1': ' Chicken ',
      'strMeasure1': ' 2 cups ',
      'strIngredient2': ' ',
      'strMeasure2': '',
    });

    expect(meal.id, '52772');
    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.category, 'Chicken');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients, hasLength(1));
    expect(meal.ingredients.single.name, 'Chicken');
    expect(meal.ingredients.single.measure, '2 cups');
  });
}
