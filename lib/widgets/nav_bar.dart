import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.selectedIndex, this.onDestinationSelected, super.key});
  final int selectedIndex;
  final ValueChanged<int>? onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBarTheme(
      data: NavigationBarThemeData(

        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFFAA3C15));
          }

          return const IconThemeData(color: Color(0xFF857267));
        }),

        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(color: Color(0xFFAA3C15), fontWeight: FontWeight.w500);
          }

          return const TextStyle(color: Color(0xFF857267), fontWeight: FontWeight.w500);
        }),

      ), 

      child: NavigationBar(
        selectedIndex: selectedIndex,
        indicatorColor: const Color(0xFFFFE3D5),
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorites'),
        ],
        onDestinationSelected: (index) {
          if (onDestinationSelected != null) {
            onDestinationSelected!(index);
          } else if (index == 0) {
            context.go('/'); 
          } else {
            context.go('/favorites');
          }
        },
      ),
    );
  }
}

  