import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/favorites_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts with no favorites', () async {
    expect(await FavoritesStore.load(), isEmpty);
  });

  test('saved favorites survive a reload with all their details', () async {
    const meal = Meal(
      id: '52772',
      name: 'Teriyaki Chicken Casserole',
      thumbnail: 'https://example.test/meal.png',
      category: 'Chicken',
      area: 'Japanese',
      instructions: 'Bake until cooked.',
      ingredients: [Ingredient('Chicken', '2 cups')],
    );

    await FavoritesStore.save([meal]);
    final loaded = await FavoritesStore.load();

    expect(loaded, hasLength(1));
    final saved = loaded.single;
    expect(saved.id, meal.id);
    expect(saved.name, meal.name);
    expect(saved.area, 'Japanese');
    expect(saved.instructions, 'Bake until cooked.');
    expect(saved.ingredients.single.name, 'Chicken');
    expect(saved.ingredients.single.measure, '2 cups');
  });

  test('removing a favorite persists the shorter list', () async {
    const a = Meal(id: '1', name: 'A', thumbnail: '');
    const b = Meal(id: '2', name: 'B', thumbnail: '');

    await FavoritesStore.save([a, b]);
    await FavoritesStore.save([b]);

    final loaded = await FavoritesStore.load();
    expect(loaded.map((meal) => meal.id), ['2']);
  });
}
