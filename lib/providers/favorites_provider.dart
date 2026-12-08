
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<Recipe>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<List<Recipe>> {
  static const String _favoritesKey = 'saved_favorites';

  late Future<void> _initialLoad;

  @override
  List<Recipe> build() {
    _initialLoad = _loadFavorites();
    return [];
  }

  Future<void> _loadFavorites() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final savedData = preferences.getString(_favoritesKey);

      if (savedData == null || savedData.isEmpty) return;

      final List<dynamic> decoded = jsonDecode(savedData);

      state = decoded
          .map((item) => Recipe.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .toList();
    } catch (_) {
      state = [];
    }
  }

  Future<void> _saveFavorites() async {
    final preferences = await SharedPreferences.getInstance();

    final encoded = jsonEncode(
      state.map((recipe) => recipe.toJson()).toList(),
    );

    await preferences.setString(_favoritesKey, encoded);
  }

  bool isFavorite(int recipeId) {
    return state.any((recipe) => recipe.id == recipeId);
  }

  Future<void> toggleFavorite(Recipe recipe) async {
    // Wait until previously saved favorites have loaded.
    await _initialLoad;

    if (isFavorite(recipe.id)) {
      state = state
          .where((item) => item.id != recipe.id)
          .toList();
    } else {
      state = [...state, recipe];
    }

    await _saveFavorites();
  }
}
