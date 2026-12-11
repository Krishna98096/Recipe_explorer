import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStore {
  static const _key = 'favorite_meals';

  static Future<List<Meal>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getStringList(_key) ?? [];
    return saved
        .map((item) => Meal.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  static Future<void> save(List<Meal> meals) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = meals.map((meal) => jsonEncode(meal.toJson())).toList();
    final didSave = await preferences.setStringList(_key, saved);
    if (!didSave) {
      throw Exception('Favorites could not be saved on this device.');
    }
  }
}
