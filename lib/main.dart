import 'package:flutter/material.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/pages/home_page.dart';
import 'package:pierfrancesco_blancato_recipe_explorer/routing/app_route.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomePage.route,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
