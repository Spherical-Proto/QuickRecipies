import 'package:material_ui/material_ui.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: 'QuickRecipes'),
      body: Column(),
      bottomNavigationBar: NavBar(selectedIndex: 1,),
    );
  }
}