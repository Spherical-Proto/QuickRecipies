import 'package:quick_recipes/providers/recipes_provider.dart';
import 'package:quick_recipes/widgets/loading_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class PopularRecipes extends ConsumerWidget {
  const PopularRecipes({this.itemCount,super.key});
  final int? itemCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeState = ref.watch(recipesProvider);
    if (recipeState.isLoading) return const LoadingScreen();

    final popularRecipes = [...recipeState.recipes]
      ..sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    
    final visibleRecipes = popularRecipes.take(itemCount ?? popularRecipes.length).toList();

    return Column( 
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Recipes',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => ref.read(recipesProvider.notifier).loadRecipes(),
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: visibleRecipes.length,
              itemBuilder: (context, index) {
                final recipe = visibleRecipes[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          recipe.image,
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.restaurant);
                          },
                        ),
                      ),
                      title: Text(recipe.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),),
                      subtitle: Text('${recipe.cuisine} cuisine', style: TextStyle(fontSize: 12),),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/recipe/${recipe.id}?from=home'),
                    )
                  ),
                );
              }
            ),
          ),
        ),
      ],
    );
  }
}