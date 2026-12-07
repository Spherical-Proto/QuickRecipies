import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:adt_recipe_project/services/remote_service.dart';

class RecipesState {
  RecipesState({
    List<Recipe> recipes = const [],
    this.isLoading = true,
    this.errorMessage,
  }) : recipes = List.unmodifiable(recipes);

  final List<Recipe> recipes;
  final bool isLoading;
  final String? errorMessage;

  RecipesState copyWith({
    List<Recipe>? recipes,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RecipesState(
      recipes: recipes ?? this.recipes,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final recipesProvider =
    NotifierProvider<RecipesNotifier, RecipesState>(RecipesNotifier.new);

class RecipesNotifier extends Notifier<RecipesState> {
  @override
  RecipesState build() {
    Future.microtask(loadRecipes);
    return RecipesState(isLoading: true);
  }

  Future<void> loadRecipes() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final result = await RemoteService().getRecipies();
      state = state.copyWith(
        recipes: result,
        isLoading: false,
        clearError: true,
      );
    } on ApiException catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      );
    }
  }
}