import 'package:quick_recipes/widgets/my_app_bar.dart';
import 'package:quick_recipes/widgets/screens/favorites_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:quick_recipes/widgets/screens/home_page/home_page.dart';
import 'package:quick_recipes/widgets/nav_bar.dart';
import 'package:quick_recipes/widgets/screens/recipe_details_page/recipe_details_page.dart';

final router = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) => const Scaffold(
    body: Center(child: Text('Page not found')),
  ),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return Scaffold(
          appBar: MyAppBar(
            title: navigationShell.currentIndex == 0 ? 'QuickRecipes' : 'My Favorites',
          ),
          body: navigationShell,
          bottomNavigationBar: NavBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) {
              navigationShell.goBranch(index);
            },
          ),
        );
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              builder: (context, state) => const FavoritesPage(),
            ),
          ],
        )
      ]
    ),

    GoRoute(
      path: '/recipe/:id',
      builder: (context, state) {
        final recipeId =  int.parse(state.pathParameters['id']!);
        return RecipeDetailsPage(
          recipeId: recipeId,
        );
      }
    ),
  ]
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<String>('recipe_cache');
  await Hive.openBox<String>('favorites');

  runApp(const ProviderScope(child: QuickRecipeApp()));
}

class QuickRecipeApp extends StatelessWidget {
  const QuickRecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QuickRecipes',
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
