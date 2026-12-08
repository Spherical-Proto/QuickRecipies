
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/providers/favorites_provider.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';
import 'package:adt_recipe_project/widgets/screens/recipe_details_page/recipe_ingredients.dart';
import 'package:adt_recipe_project/widgets/screens/recipe_details_page/recipe_instructions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class RecipeDetailsPage extends ConsumerStatefulWidget {
  const RecipeDetailsPage({
    required this.recipeId,
    required this.selectedIndex,
    super.key,
  });

  final int recipeId;
  final int selectedIndex;

  @override
  ConsumerState<RecipeDetailsPage> createState() =>
      _RecipeDetailsPageState();
}

class _RecipeDetailsPageState
    extends ConsumerState<RecipeDetailsPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final recipeState = ref.watch(recipesProvider);

    if (recipeState.isLoading && recipeState.recipes.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (recipeState.errorMessage != null &&
        recipeState.recipes.isEmpty) {
      return Scaffold(
        appBar: MyAppBar(
          title: 'Recipe Details',
          showBackButton: true,
        ),
        body: Center(
          child: Text(recipeState.errorMessage!),
        ),
      );
    }

    Recipe? recipe;

    for (final item in recipeState.recipes) {
      if (item.id == widget.recipeId) {
        recipe = item;
        break;
      }
    }

    if (recipe == null) {
      return Scaffold(
        appBar: MyAppBar(
          title: 'Recipe Details',
          showBackButton: true,
        ),
        body: const Center(
          child: Text('Recipe not found.'),
        ),
      );
    }

    final isFavorite = ref.watch(
      favoritesProvider.select(
        (favorites) =>
            favorites.any((item) => item.id == recipe!.id),
      ),
    );

    final totalMinutes =
        recipe.prepTimeMinutes + recipe.cookTimeMinutes;

    return Scaffold(
      appBar: MyAppBar(
        title: 'Recipe Details',
        showBackButton: true,
      ),
      bottomNavigationBar: NavBar(
        selectedIndex: widget.selectedIndex,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                recipe.image,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 220,
                    width: double.infinity,
                    color: Colors.orange.shade100,
                    child: const Icon(
                      Icons.restaurant,
                      size: 65,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            Text(
              recipe.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 18,
              runSpacing: 10,
              children: [
                _infoItem(
                  Icons.star,
                  recipe.rating?.toStringAsFixed(1) ?? 'N/A',
                  color: Colors.amber,
                ),
                _infoItem(
                  Icons.access_time,
                  '$totalMinutes min',
                ),
                _infoItem(
                  Icons.restaurant,
                  recipe.cuisine,
                ),
              ],
            ),

            const SizedBox(height: 22),

            Row(
              children: [
                _tabButton('Ingredients', 0),
                const SizedBox(width: 12),
                _tabButton('Instructions', 1),
              ],
            ),

            const SizedBox(height: 18),

            if (selectedTab == 0)
              RecipeIngredients(
                ingredients: recipe.ingredients,
              )
            else
              RecipeInstructions(
                instructions: recipe.instructions,
              ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () {
                  ref
                      .read(favoritesProvider.notifier)
                      .toggleFavorite(recipe!);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite
                            ? 'Removed from Favorites'
                            : 'Added to Favorites',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                icon: Icon(
                  isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                label: Text(
                  isFavorite
                      ? 'Remove from Favorites'
                      : 'Add to Favorites',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF713D),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(
    IconData icon,
    String label, {
    Color color = Colors.grey,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 13),
        ),
      ],
    );
  }

  Widget _tabButton(String label, int index) {
    final selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFFF713D)
                : Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected
                  ? Colors.white
                  : const Color(0xFFAA3C15),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
