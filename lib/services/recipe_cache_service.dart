
import 'dart:convert';

import 'package:adt_recipe_project/models/recipes.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RecipeCacheService {
  static const String _boxName = 'recipe_cache';
  static const String _recipesKey = 'cached_recipes';
  static const String _lastUpdatedKey = 'recipes_last_updated';

  Box<String> get _box => Hive.box<String>(_boxName);

  /// Saves recipes and the time they were last successfully updated.
  Future<void> saveRecipes(List<Recipe> recipes) async {
    final recipesJson = jsonEncode(
      recipes.map((recipe) => recipe.toJson()).toList(),
    );

    await _box.put(_recipesKey, recipesJson);
    await _box.put(
      _lastUpdatedKey,
      DateTime.now().toIso8601String(),
    );
  }

  /// Reads previously saved recipes.
  Future<List<Recipe>> getCachedRecipes() async {
    final recipesJson = _box.get(_recipesKey);

    if (recipesJson == null || recipesJson.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decoded = jsonDecode(recipesJson);

      return decoded
          .map((item) => Recipe.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Gets the date and time of the last successful update.
  Future<DateTime?> getLastUpdated() async {
    final timestamp = _box.get(_lastUpdatedKey);

    if (timestamp == null) {
      return null;
    }

    return DateTime.tryParse(timestamp);
  }

  /// Removes the cached recipes and timestamp.
  Future<void> clearCache() async {
    await _box.delete(_recipesKey);
    await _box.delete(_lastUpdatedKey);
  }
}
