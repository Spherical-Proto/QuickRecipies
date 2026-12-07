import 'dart:async';
import 'dart:io';

import 'package:adt_recipe_project/models/recipes.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
}

class RemoteService {
  Future<List<Recipe>> getRecipies() async {
    final uri = Uri.https(
      'dummyjson.com',
      '/recipes',
      {'limit': '10'},
    );
    try {
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if(response.statusCode != 200) {
        throw ApiException('Server returned (${response.statusCode})');
      }

      return emptyFromJson(response.body).recipes;
    } on SocketException {
      throw const ApiException('No internet connection.');
    } on TimeoutException {
      throw const ApiException('The request took too long. Please try again.');
    } on FormatException {
      throw const ApiException('The server returned invalid recipe data.');
    }
  }
}