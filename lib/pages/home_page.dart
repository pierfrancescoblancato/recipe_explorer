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
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22C2521F),
                      blurRadius: 30,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 216,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                "Recipe Explorer",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF3B2A22),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Scopri nuove ricette",
                style: TextStyle(fontSize: 17, color: Color(0xFF8A6F62)),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  openPage(context, RecipePage.route);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC2521F),
                  foregroundColor: Colors.white,
                  elevation: 3,
                  minimumSize: const Size(256, 54),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: const Text("Esplora le ricette >"),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            "Recipe Explorer • v1.0",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF8A6F62)),
          ),
        ),
      ),
    );
  }
}
