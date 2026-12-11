import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import 'featured_recipes.dart';

class MealApi {
  static const _base = 'www.themealdb.com';
  static const _prefix = '/api/json/v1/1';

  static Future<List<Category>> categories() async {
    final data = await _get('$_prefix/categories.php');
    final items = data['categories'] as List? ?? [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(Category.fromJson)
        .where((category) => category.name.isNotEmpty)
        .toList();
  }

  static Future<List<Meal>> byCategory(String category) async {
    if (category == nepaliCuisineCategory.name) {
      return nepaliRecipes;
    }
    final data = await _get('$_prefix/filter.php', query: {'c': category});
    return _mealsFrom(data);
  }

  static Future<List<Meal>> search(String query) async {
    final data = await _get('$_prefix/search.php', query: {'s': query});
    return _mealsFrom(data);
  }

  static Future<Meal> details(String id) async {
    final data = await _get('$_prefix/lookup.php', query: {'i': id});
    final meals = _mealsFrom(data);
    if (meals.isEmpty) {
      throw const FormatException('Recipe details were not found.');
    }
    return meals.first;
  }

  static Future<Map<String, dynamic>> _get(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.https(_base, path, query);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('The recipe service returned ${response.statusCode}.');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('The recipe service returned invalid data.');
    }
    return decoded;
  }

  static List<Meal> _mealsFrom(Map<String, dynamic> data) {
    final items = data['meals'] as List? ?? [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(Meal.fromJson)
        .where((meal) => meal.id.isNotEmpty)
        .toList();
  }
}
