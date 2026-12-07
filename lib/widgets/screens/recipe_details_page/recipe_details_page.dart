import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';
import 'package:material_ui/material_ui.dart';

class RecipeDetailsPage extends StatefulWidget{
  const RecipeDetailsPage({
    required this.recipeId,
    required this.selectedIndex,
    super.key
  });
  final int recipeId;
  final int selectedIndex;
  @override
  State<RecipeDetailsPage> createState() => _RecipeDetailsPageState();
}

class _RecipeDetailsPageState extends State<RecipeDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: 'Recipe Details', showBackButton: true,),
      bottomNavigationBar: NavBar(selectedIndex: widget.selectedIndex),
    );
  }
}