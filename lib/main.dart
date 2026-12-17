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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE8743B),
          primary: const Color(0xFFC2521F),
          surface: const Color(0xFFFFF8F2),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8F2),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Color(0xFFC2521F),
        ),
      ),
      initialRoute: HomePage.route,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
