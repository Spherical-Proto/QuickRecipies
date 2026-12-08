
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quick_recipes/models/recipes.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart';

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<Recipe>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<List<Recipe>> {
  static const String _boxName = 'favorites';
  static const String _favoritesKey = 'saved_favorites';

  late Future<void> _initialLoad;

  Box<String> get _box => Hive.box<String>(_boxName);

  @override
  List<Recipe> build() {
    _initialLoad = Future.microtask(_loadFavorites);
    return [];
  }

  Future<void> _loadFavorites() async {
    try {
      final savedData = _box.get(_favoritesKey);

      if (savedData == null || savedData.isEmpty) return;

      final List<dynamic> decoded = jsonDecode(savedData);

      state = decoded
          .map((item) => Recipe.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .toList();
    } catch (error, stackTrace) {
      debugPrint('Failed to load saved favorites: $error\n$stackTrace');
    }
  }

  Future<void> _saveFavorites(List<Recipe> favorites) async {
    final encoded = jsonEncode(
      favorites.map((recipe) => recipe.toJson()).toList(),
    );

    await _box.put(_favoritesKey, encoded);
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

    await _saveFavorites(state);
  }
}
