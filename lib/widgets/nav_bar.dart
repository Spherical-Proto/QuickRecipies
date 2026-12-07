import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.selectedIndex, super.key});
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
      ],
      onDestinationSelected: (int index) {
        if (index == 0) {
          context.go('/'); 
        } else if (index == 1) {
          context.go('/favorites');
        }
      },
    );
  }
}

  