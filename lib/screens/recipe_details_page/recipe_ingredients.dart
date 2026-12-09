
import 'package:material_ui/material_ui.dart';

class RecipeIngredients extends StatefulWidget {
  const RecipeIngredients({
    required this.ingredients,
    super.key,
  });

  final List<String> ingredients;

  @override
  State<RecipeIngredients> createState() =>
      _RecipeIngredientsState();
}

class _RecipeIngredientsState extends State<RecipeIngredients> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    final visibleIngredients = showAll
        ? widget.ingredients
        : widget.ingredients.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...visibleIngredients.map(
          (ingredient) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFFFF713D),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ingredient,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.ingredients.length > 5)
          Center(
            child: TextButton(
              onPressed: () {
                setState(() {
                  showAll = !showAll;
                });
              },
              child: Text(
                showAll ? 'Show Less' : 'View All Ingredients',
                style: const TextStyle(
                  color: Color(0xFFFF713D),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
