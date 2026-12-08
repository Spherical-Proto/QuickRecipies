
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:adt_recipe_project/services/remote_service.dart';
import 'package:adt_recipe_project/services/recipe_cache_service.dart';

class RecipesState {
  RecipesState({
    List<Recipe> recipes = const [],
    this.isLoading = true,
    this.isOffline = false,
    this.errorMessage,
    this.lastUpdated,
  }) : recipes = List.unmodifiable(recipes);

  final List<Recipe> recipes;
  final bool isLoading;
  final bool isOffline;
  final String? errorMessage;
  final DateTime? lastUpdated;

  RecipesState copyWith({
    List<Recipe>? recipes,
    bool? isLoading,
    bool? isOffline,
    String? errorMessage,
    DateTime? lastUpdated,
    bool clearError = false,
  }) {
    return RecipesState(
      recipes: recipes ?? this.recipes,
      isLoading: isLoading ?? this.isLoading,
      isOffline: isOffline ?? this.isOffline,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

final recipesProvider =
    NotifierProvider<RecipesNotifier, RecipesState>(
  RecipesNotifier.new,
);

class RecipesNotifier extends Notifier<RecipesState> {
  final _cache = RecipeCacheService();

  @override
  RecipesState build() {
    Future.microtask(loadRecipes);
    return RecipesState(isLoading: true);
  }

  Future<void> loadRecipes() async {
    // Load cached recipes first.
    try {
      final cachedRecipes = await _cache.getCachedRecipes();
      final cachedTimestamp = await _cache.getLastUpdated();

      if (cachedRecipes.isNotEmpty) {
        state = state.copyWith(
          recipes: cachedRecipes,
          isLoading: false,
          lastUpdated: cachedTimestamp,
          clearError: true,
        );
      }
    } catch (_) {
      // Continue with the API request.
    }

    // Fetch fresh recipes.
    try {
      final freshRecipes = await RemoteService().getRecipies();

      // Display fresh recipes immediately.
      state = state.copyWith(
        recipes: freshRecipes,
        isLoading: false,
        isOffline: false,
        clearError: true,
      );

      // Save the fresh response separately.
      try {
        await _cache.saveRecipes(freshRecipes);
        final updatedTime = await _cache.getLastUpdated();

        state = state.copyWith(lastUpdated: updatedTime);
      } catch (_) {
        // Keep displaying fresh recipes even if caching fails.
      }
    } on ApiException catch (e) {
      if (state.recipes.isNotEmpty) {
        state = state.copyWith(
          isLoading: false,
          isOffline: true,
          clearError: true,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          isOffline: true,
          errorMessage: e.message,
        );
      }
    } catch (_) {
      if (state.recipes.isNotEmpty) {
        state = state.copyWith(
          isLoading: false,
          isOffline: true,
          clearError: true,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          isOffline: true,
          errorMessage: 'Unable to load recipes. Please try again.',
        );
      }
    }
  }
}
