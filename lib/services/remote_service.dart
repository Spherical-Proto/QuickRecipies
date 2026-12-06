import 'package:adt_recipe_project/models/recipes.dart';
import 'package:http/http.dart' as http;
class RemoteService {
  Future<List<Recipe>?> getRecipies() async {
    var client = http.Client();
    var uri = Uri.parse('https://dummyjson.com/recipes');
    var response = await client.get(uri);

    if(response.statusCode == 200) {
      var json = response.body;
      return emptyFromJson(response.body).recipes;
    }
    return null;
  }
}