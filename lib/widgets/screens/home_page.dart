import 'package:adt_recipe_project/services/remote_service.dart';
import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:adt_recipe_project/models/recipes.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Recipe> recipes = [];
  bool isLoading = true;
  String? errorMessage;
  @override
  void initState() {
    super.initState();

    getData();
  }

  Future<void> getData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await RemoteService().getRecipies();

      if (!mounted) return;
      setState(() {
        recipes = result;
        isLoading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    if (isLoading) {
      content = const Center(child: CircularProgressIndicator(),);
    } else if (errorMessage != null) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!),
            TextButton(onPressed: getData, child: const Text('Retry')),
          ],
        ),
      );
    } else if (recipes.isEmpty) {
      content = const Center(child: Text('No Recipes Found'));
    } else {
      final featuredRecipe = recipes[2];
      final totalMinutes = featuredRecipe.prepTimeMinutes + featuredRecipe.cookTimeMinutes;
      int itemCount = recipes.length;
      if (itemCount > 5) {
        itemCount = 5;
      }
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
              itemCount: itemCount,
              itemBuilder: (context, index) {
                final recipe = recipes[index]; // Recipe Data. check models/recipies.dart for other recipe attributes.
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