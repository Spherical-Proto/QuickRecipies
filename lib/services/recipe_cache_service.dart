
import 'dart:convert';

import 'package:adt_recipe_project/models/recipes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecipeCacheService {
  static const String _recipesKey = 'cached_recipes';
  static const String _lastUpdatedKey = 'recipes_last_updated';

  /// Saves recipes and the time they were last successfully updated.
  Future<void> saveRecipes(List<Recipe> recipes) async {
    final preferences = await SharedPreferences.getInstance();

    final recipesJson = jsonEncode(
      recipes.map((recipe) => recipe.toJson()).toList(),
    );

    await preferences.setString(_recipesKey, recipesJson);
    await preferences.setString(
      _lastUpdatedKey,
      DateTime.now().toIso8601String(),
    );
  }

  /// Reads previously saved recipes.
  Future<List<Recipe>> getCachedRecipes() async {
    final preferences = await SharedPreferences.getInstance();

    final recipesJson = preferences.getString(_recipesKey);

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
    final preferences = await SharedPreferences.getInstance();

    final timestamp = preferences.getString(_lastUpdatedKey);

    if (timestamp == null) {
      return null;
    }

    return DateTime.tryParse(timestamp);
  }

  /// Removes the cached recipes and timestamp.
  Future<void> clearCache() async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.remove(_recipesKey);
    await preferences.remove(_lastUpdatedKey);
  }
}
