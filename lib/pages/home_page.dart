import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/custom_widget/custom_appbar.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/recipes.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/routing/open_page.dart';

class HomePage extends StatelessWidget {
  static const route = "/";

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(exTitle: "Recipe Explorer"),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 256,
                fit: BoxFit.contain,
              ),
              const Text("Recipe Explorer", style: TextStyle(fontSize: 32)),
              const Text(
                "Scopri nuove ricette",
                style: TextStyle(fontSize: 16),
              ),
              ElevatedButton(
                onPressed: () {
                  openPage(context, RecipePage.route);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 31, 31, 31),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(256, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Esplora le ricette >"),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const Padding(
        padding: EdgeInsets.all(12),
        child: Text("Recipe Explorer • v1.0", textAlign: TextAlign.center),
      ),
    );
  }
}
