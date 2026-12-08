import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/widgets/loading_screen.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/screens/home_page/featured_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeState = ref.watch(recipesProvider);
    Widget content;

    if (recipeState.isLoading) {
      content = const LoadingScreen();
    } else if (recipeState.errorMessage != null) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(recipeState.errorMessage!),
            TextButton(
              onPressed: () { 
                ref.read(recipesProvider.notifier).loadRecipes();
              }, 
              child: const Text('Retry')
            ),
          ],
        ),
      );
    } else if (recipeState.recipes.isEmpty) {
      content = const Center(child: Text('No Recipes Found'));
    } else {
      final recipes = recipeState.recipes;
      final popularRecipes = recipes.take(5).toList();
      content = Column(
        children: [
          // Featured Card
          Padding(padding: EdgeInsets.all(10) ,
            child: FeaturedCard(recipeId: 6)
          ),
          // Popular Recipies Here.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: popularRecipes.length,
              itemBuilder: (context, index) {
                final recipe = popularRecipes[index]; // Recipe Data. check models/recipies.dart for other recipe attributes.
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(recipe.image),
                      ),
                      title: Text(recipe.name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      subtitle: Text('${recipe.cuisine} cuisine', style: TextStyle(fontSize: 12)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        context.go('/recipe/${recipe.id}?from=home');
                      },
                    ),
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
      body: content,
      bottomNavigationBar: NavBar(selectedIndex: 0,),
    );
  }
}