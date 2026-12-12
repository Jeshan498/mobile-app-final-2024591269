import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<void> _saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> texts =
        meals.map((meal) => jsonEncode(meal.toJson())).toList();
    await prefs.setStringList(_key, texts);
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await loadFavorites();
    return favorites.any((meal) => meal.id == mealId);
  }

  Future<bool> toggleFavorite(Meal meal) async {
    final favorites = await loadFavorites();
    final alreadySaved = favorites.any((m) => m.id == meal.id);

    if (alreadySaved) {
      favorites.removeWhere((m) => m.id == meal.id);
    } else {
      favorites.add(meal);
    }

    await _saveFavorites(favorites);
    return !alreadySaved;
  }
}
