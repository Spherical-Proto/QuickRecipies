import 'package:adt_recipe_project/widgets/my_app_bar.dart';
import 'package:adt_recipe_project/widgets/nav_bar.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: 'My Favorites'),

      bottomNavigationBar: NavBar(selectedIndex: 1),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '2 saved recipes',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Your go-to dishes, all in one place.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            _recipeCard(
              'Chicken Adobo',
              '40 min • Filipino Cuisine',
            ),

            const SizedBox(height: 16),

            _recipeCard(
              'Beef Sinigang',
              '55 min • Filipino Cuisine',
            ),

            const Spacer(),

            const Center(
              child: Text(
                'A little inspiration for your next meal.',
                style: TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _recipeCard(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 5,
            color: Colors.black12,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.orange.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.favorite,
            color: Color(0xFFFF6F3C),
          ),
        ],
      ),
    );
  }
}