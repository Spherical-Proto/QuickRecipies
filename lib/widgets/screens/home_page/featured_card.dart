import 'package:quick_recipes/providers/recipes_provider.dart';
import 'package:quick_recipes/widgets/loading_screen.dart';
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
            fontSize: 24,
          ),
        ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              context.push('/recipe/${featuredRecipe.id}');
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  featuredRecipe.image,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 180,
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child:
                            Row(children: [
                              const Icon(Icons.access_time, size: 18, weight: 700,),
                              const SizedBox(width: 4,),
                              Text('$totalMinutes min', style: TextStyle(fontWeight: FontWeight.bold),),
                              Flexible(child: 
                                Text(' • ${featuredRecipe.cuisine}', overflow: TextOverflow.ellipsis,),
                              ),
                            ],),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, size: 18, color: Colors.amber,),
                              Text(featuredRecipe.rating?.toStringAsFixed(1) ?? 'N/A', style: TextStyle(fontWeight: FontWeight.bold),),
                            ],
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
      ],
    );
  }
}