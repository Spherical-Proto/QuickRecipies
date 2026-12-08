
import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/widgets/loading_screen.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  String _formatLastUpdated(DateTime? lastUpdated) {
    if (lastUpdated == null) {
      return 'Last updated time unavailable';
    }

    final difference = DateTime.now().difference(lastUpdated);

    if (difference.inMinutes < 1) {
      return 'Updated just now';
    } else if (difference.inMinutes < 60) {
      return 'Updated ${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return 'Updated ${difference.inHours} hours ago';
    } else {
      return 'Updated ${difference.inDays} days ago';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeState = ref.watch(recipesProvider);
    final recipes = recipeState.recipes;

    Widget content;

    if (recipeState.isLoading) {
      content = const LoadingScreen();
    } else if (recipeState.errorMessage != null && recipes.isEmpty) {
      content = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.wifi_off,
                size: 64,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              const Text(
                'No Recipes Available',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Connect to the internet to load recipes for the first time.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  ref.read(recipesProvider.notifier).loadRecipes();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else if (recipes.isEmpty) {
      content = const Center(
        child: Text('No Recipes Found'),
      );
    } else {
      final featuredRecipe = recipes.first;
      final popularRecipes = recipes.take(5).toList();

      final totalMinutes =
          featuredRecipe.prepTimeMinutes +
          featuredRecipe.cookTimeMinutes;

      content = Column(
        children: [
          Card(
            child: InkWell(
              onTap: () {
                context.go('/recipe/${featuredRecipe.id}?from=home');
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    featuredRecipe.image,
                    width: double.infinity,
                    height: 173,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 173,
                        child: Center(
                          child: Icon(Icons.image_not_supported),
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          featuredRecipe.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.timer),
                            Text(
                              '$totalMinutes min - ${featuredRecipe.cuisine}',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: popularRecipes.length,
              itemBuilder: (context, index) {
                final recipe = popularRecipes[index];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      recipe.image,
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.restaurant);
                      },
                    ),
                    title: Text(
                      recipe.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${recipe.cuisine} cuisine',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      context.go('/recipe/${recipe.id}?from=home');
                    },
                  ),
                );
              },
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: MyAppBar(),
      body: Column(
        children: [
          if (recipeState.isOffline && recipes.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              color: Colors.orange.shade100,
              child: Row(
                children: [
                  const Icon(
                    Icons.wifi_off,
                    color: Colors.deepOrange,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'You are Offline',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        const Text(
                          'Showing cached recipes',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          _formatLastUpdated(recipeState.lastUpdated),
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          Expanded(child: content),
        ],
      ),
      bottomNavigationBar: const NavBar(selectedIndex: 0),
    );
  }
}
