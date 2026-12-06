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
  List<Recipe>? recipes;
  var isLoaded = false;
  @override
  void initState() {
    super.initState();

    getData();
  }

  getData() async {
    recipes = await RemoteService().getRecipies();
    if(recipes != null) {
      setState(() {
        isLoaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QuickRecipe'),
        backgroundColor: Colors.orange,
        centerTitle: false,
      ),
      body: Visibility (
        visible: isLoaded,
        replacement: const Center(child: CircularProgressIndicator(),),
        child: ListView.builder(
          itemCount: recipes?.length,
          itemBuilder: (context, index) {
            return  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipes![index].name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${recipes![index].cuisine} cuisine',
                  style: TextStyle(
                  fontSize: 16,
                  )
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: NavBar(),
    );
  }
}