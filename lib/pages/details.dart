import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/custom_widget/custom_appbar.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_args.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/model/recipe_model.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/request/request_http_recipe.dart';

class DetailPage extends StatefulWidget {
  static const route = "/recipe-detail";
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<RecipeModel> recipeFuture;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as RecipeArgs;

    recipeFuture = RequestHttpRecipe.getRecipeById(args.id);

    return Scaffold(
      appBar: CustomAppbar(exTitle: "Dettaglio ricetta"),
      body: FutureBuilder<RecipeModel>(
        future: recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Errore: ${snapshot.error}"));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text("Non ci sono dati"));
          }

          final recipe = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(016),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.network(recipe.image!, height: 220)),
                Text(
                  recipe.name!,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("${recipe.cuisine} • ${recipe.difficulty}"),
                Text(
                  "${recipe.prepTimeMinutes} min | ${recipe.servings} porzioni | ${recipe.rating}",
                ),
                const Text(
                  "Ingredienti",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                for (int i = 0; i < recipe.ingredients!.length; i++)
                  Text("• ${recipe.ingredients![i]}"),
                const Text(
                  "Preparazione",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                for (int i = 0; i < recipe.instructions!.length; i++)
                  Text("${i + 1}. ${recipe.instructions![i]}"),
              ],
            ),
          );
        },
      ),
    );
  }
}
