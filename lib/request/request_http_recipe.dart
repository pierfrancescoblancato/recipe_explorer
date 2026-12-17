import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_model.dart';

class RequestHttpRecipe {
  static const String url = "https://dummyjson.com/recipes";

  static Future<List<RecipeModel>> getRecipes() async {
    final response = await http.get(Uri.parse("$url?limit=15"));
    if (response.statusCode != 200) {
      throw Exception("Errore nel caricamento");
    }

    final jsonData = json.decode(response.body);
    final jsonDataList = jsonData['recipes'] as List<dynamic>;

    return List.from(jsonDataList).map((recipeJson) {
      return RecipeModel.fromJson(recipeJson);
    }).toList();
  }

  static Future<RecipeModel> getRecipeById(int id) async {
    final response = await http.get(Uri.parse("$url/$id"));
    if (response.statusCode != 200) {
      throw Exception("Errore nel caricamento");
    }

    final jsonData = json.decode(response.body);
    final recipeModel = RecipeModel.fromJson(jsonData);
    
    return recipeModel;
  }
}
