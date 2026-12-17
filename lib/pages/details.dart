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

  static const _sectionStyle = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.bold,
    color: Color(0xFFC2521F),
  );
  static const _bodyStyle = TextStyle(
    fontSize: 16,
    height: 1.5,
    color: Color(0xFF3B2A22),
  );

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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(recipe.image!, height: 240),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  recipe.name!,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF3B2A22),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${recipe.cuisine} • ${recipe.difficulty}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF8A6F62),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCE6D8),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    "${recipe.prepTimeMinutes} min | ${recipe.servings} porzioni | ${recipe.rating}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8F3A12),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                const Text("Ingredienti", style: _sectionStyle),
                const SizedBox(height: 8),
                for (int i = 0; i < recipe.ingredients!.length; i++)
                  Text("• ${recipe.ingredients![i]}", style: _bodyStyle),
                const SizedBox(height: 26),
                const Text("Preparazione", style: _sectionStyle),
                const SizedBox(height: 8),
                for (int i = 0; i < recipe.instructions!.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      "${i + 1}. ${recipe.instructions![i]}",
                      style: _bodyStyle,
                    ),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
