import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_args.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_model.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/details.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/routing/open_page.dart';

class RecipeTileList extends StatelessWidget {
  const RecipeTileList({super.key, required this.recipeModel});

  final RecipeModel recipeModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        tileColor: Colors.orange,
        leading: Image.network(recipeModel.image!, width: 56, fit: BoxFit.cover),
        title: Text(recipeModel.name!),
        subtitle: Text(
          "${recipeModel.cuisine} • ${recipeModel.prepTimeMinutes} min",
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          openPage(
            context,
            DetailPage.route,
            arguments: RecipeArgs(id: recipeModel.id!),
          );
        },
      ),
    );
  }
}
