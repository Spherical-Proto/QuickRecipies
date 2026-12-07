import 'package:flutter/material.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(const QuickRecipesApp());
}

class QuickRecipesApp extends StatelessWidget {
  const QuickRecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FavoritesScreen(),
    );
  }
}