import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/home_page.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/recipes.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/details.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case HomePage.route:
      return MaterialPageRoute(builder: (context) => const HomePage());

    case RecipePage.route:
      return MaterialPageRoute(builder: (context) => const RecipePage());

    case DetailPage.route:
      return MaterialPageRoute(
        builder: (context) => const DetailPage(),
        settings: settings,
      );

    default:
      return MaterialPageRoute(
        builder: (context) => const Scaffold(body: Center(child: Text("404"))),
      );
  }
}
