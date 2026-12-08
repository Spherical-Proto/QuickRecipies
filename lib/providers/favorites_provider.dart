
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adt_recipe_project/models/recipes.dart';

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<Recipe>>(
  FavoritesNotifier.new,
);

class FavoritesNotifier extends Notifier<List<Recipe>> {
  @override
  List<Recipe> build() => [];

  bool isFavorite(int recipeId) {
    return state.any((recipe) => recipe.id == recipeId);
  }

  void toggleFavorite(Recipe recipe) {
    if (isFavorite(recipe.id)) {
      state = state
          .where((item) => item.id != recipe.id)
          .toList();
    } else {
      state = [...state, recipe];
    }
  }
}
