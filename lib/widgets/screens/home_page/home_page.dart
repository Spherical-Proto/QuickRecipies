import 'package:quick_recipes/providers/recipes_provider.dart';
import 'package:quick_recipes/widgets/loading_screen.dart';
import 'package:quick_recipes/widgets/my_app_bar.dart';
import 'package:quick_recipes/widgets/nav_bar.dart';
import 'package:quick_recipes/widgets/offine_banner.dart';
import 'package:quick_recipes/widgets/screens/home_page/featured_card.dart';
import 'package:quick_recipes/widgets/screens/home_page/popular_recipes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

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
      content = RefreshIndicator(
        onRefresh: () => ref.read(recipesProvider.notifier).loadRecipes(),
        child: CustomScrollView(
          slivers: [
            if (recipeState.isOffline)
              SliverToBoxAdapter(
                child: OfflineBanner(lastUpdated: recipeState.lastUpdated),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: FeaturedCard(recipeId: 6)
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 16,
                right: 16
              ),
              sliver: const PopularRecipes()
            ),
          ],
        ),
      );
    }
      

    return Scaffold(
      appBar: MyAppBar(),
      body:  content,
      bottomNavigationBar: const NavBar(selectedIndex: 0),
    );
  }
}
