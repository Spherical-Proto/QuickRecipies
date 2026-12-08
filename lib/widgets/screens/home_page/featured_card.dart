import 'package:adt_recipe_project/providers/recipes_provider.dart';
import 'package:adt_recipe_project/widgets/loading_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class FeaturedCard extends ConsumerWidget{
  const FeaturedCard({required this.recipeId,super.key});
  final int recipeId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeState = ref.watch(recipesProvider);
    
    if (recipeState.isLoading) return const LoadingScreen();
    
    final matches = recipeState.recipes.where((r) => r.id == recipeId);
    if (matches.isEmpty) return const SizedBox.shrink();

    final featuredRecipe = matches.first;
    final totalMinutes = featuredRecipe.prepTimeMinutes + featuredRecipe.cookTimeMinutes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Featured Today',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              context.push('/recipe/${featuredRecipe.id}?from=home');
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
                      child: Center(child: Icon(Icons.image_not_supported)),
                    );
                  },
                ),
                Padding(padding: EdgeInsets.all(10), child: 
                  Column( 
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        featuredRecipe.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(children: [
                        Icon(Icons.timer),
                        Text('${totalMinutes.toString()} min - ${featuredRecipe.cuisine}'),
                      ],)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}