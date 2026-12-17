import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/custom_widget/custom_appbar.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/custom_widget/customs_list_tile.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_model.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/request/request_http_recipe.dart';

class RecipePage extends StatefulWidget {
  static const route = "/recipes";
  const RecipePage({super.key});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  late Future<List<RecipeModel>> recipeFuture;

  @override
  void initState() {
    super.initState();
    recipeFuture = RequestHttpRecipe.getRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(exTitle: "Tutte le ricette"),
      body: bodyFutureBuilder(),
    );
  }

  Widget bodyFutureBuilder() {
    return FutureBuilder<List<RecipeModel>>(
      future: recipeFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Errore: ${snapshot.error}"));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Non ci sono dati"));
        }

        final recipes = snapshot.data!;
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView.builder(
            itemBuilder: (context, index) =>
                RecipeTileList(recipeModel: recipes[index]),
            itemCount: recipes.length,
          ),
        );
      },
    );
  }
}
