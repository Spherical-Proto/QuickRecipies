import 'package:adt_recipe_project/widgets/screens/favorites_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:adt_recipe_project/widgets/screens/home_page/home_page.dart';
import 'package:adt_recipe_project/widgets/screens/recipe_details_page/recipe_details_page.dart';

final router = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('Page not found')),
  ),
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
    GoRoute(
      path: '/recipe/:id',
      builder: (context, state) {
        final recipeId =  int.parse(state.pathParameters['id']!);
        final fromFavorites = state.uri.queryParameters['from'] == 'favorites';
        return RecipeDetailsPage(
          recipeId: recipeId,
          selectedIndex: fromFavorites ? 1 : 0,
        );
      }
    ),
  ]
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<String>('recipe_cache');

  runApp(const ProviderScope(child: QuickRecipeApp()));
}

class QuickRecipeApp extends StatelessWidget {
  const QuickRecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QuickRecipe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          brightness: Brightness.light,
        ),
      ),
      routerConfig: router,
    );
  }
}

