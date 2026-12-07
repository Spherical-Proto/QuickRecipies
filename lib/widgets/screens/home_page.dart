import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/services/remote_service.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeState = ref.watch(recipesProvider);
    Widget content;

    if (recipeState.isLoading) {
      content = const Center(child: CircularProgressIndicator(),);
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
      final featuredRecipe = recipes[2];
      final popularRecipes = recipes.take(5).toList();
      final totalMinutes = featuredRecipe.prepTimeMinutes + featuredRecipe.cookTimeMinutes;
      content = Column(
        children: [
          // Featured Card
          Card(
            child: InkWell(
              onTap: () {
                print(featuredRecipe.name);
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    featuredRecipe.image,
                    width: double.infinity,
                    height: 173,
                    fit: BoxFit.cover
                  ),
                  Text(featuredRecipe.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Icon(Icons.timer),
                      Text('${totalMinutes.toString()} min - ${featuredRecipe.cuisine}'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Popular Recipies Here.
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16.0),
              itemCount: popularRecipes.length,
              itemBuilder: (context, index) {
                final recipe = popularRecipes[index]; // Recipe Data. check models/recipies.dart for other recipe attributes.
                return Card(
                  child: ListTile (
                    leading: Image.network(recipe.image),
                    title: Text(recipe.name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    subtitle: Text('${recipe.cuisine} cuisine', style: TextStyle(fontSize: 12)),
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
      appBar: MyAppBar(title: 'QuickRecipes'),
      body: content,
      bottomNavigationBar: NavBar(selectedIndex: 0,),
    );
  }
}