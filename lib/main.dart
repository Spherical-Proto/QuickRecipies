import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:adt_recipe_project/widgets/screens/home_page.dart';

void main() {
  runApp(const ProviderScope(child: QuickRecipeApp()));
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


