import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/widgets/loading_screen.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';
import 'package:adt_recipe_project/widgets/screens/home_page/featured_card.dart';
import 'package:adt_recipe_project/widgets/screens/home_page/popular_recipes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

      content = Column(
        children: [
          Padding(padding: EdgeInsets.all(10),
            child: FeaturedCard(recipeId: 6)
          ),
          Expanded( child: Padding(padding: EdgeInsets.all(16),
            child: PopularRecipes(),
          )),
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
