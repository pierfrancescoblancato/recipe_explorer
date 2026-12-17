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
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: Colors.white,
        elevation: 2,
        shadowColor: const Color(0x33C2521F),
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              recipeModel.image!,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            recipeModel.name!,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF3B2A22),
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              "${recipeModel.cuisine} • ${recipeModel.prepTimeMinutes} min",
              style: const TextStyle(color: Color(0xFF8A6F62)),
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFFC2521F)),
          onTap: () {
            openPage(
              context,
              DetailPage.route,
              arguments: RecipeArgs(id: recipeModel.id!),
            );
          },
        ),
      ),
    );
  }
}
