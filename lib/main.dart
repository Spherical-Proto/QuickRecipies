import 'package:adt_recipe_project/widgets/home_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';

void main() {
  runApp(const QuickRecipeApp());
}

class QuickRecipeApp extends StatelessWidget {
  const QuickRecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickRecipe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.light,
        ),
      ),
      home: HomePage(),
    );
  }
}


