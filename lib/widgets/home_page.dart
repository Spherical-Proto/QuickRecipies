import 'package:adt_recipe_project/services/remote_service.dart';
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
      content = ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          final recipe = recipes[index]; // Recipe Data. check models/recipies.dart for other recipe attributes.
          return ListTile (
            leading: Image.network(recipe.image),
            title: Text(recipe.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            subtitle: Text('${recipe.cuisine} cuisine', style: TextStyle(fontSize: 16)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              print('Insert "${recipe.name}" recipe here');
            },
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('QuickRecipe'),
        backgroundColor: Colors.orange,
        centerTitle: false,
      ),
      body: content,
      bottomNavigationBar: NavBar(),
    );
  }
}