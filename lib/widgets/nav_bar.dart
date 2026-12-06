import 'package:material_ui/material_ui.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentState = 0;
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
      ],
      onDestinationSelected: (int value) {
        setState(() {
          currentState = value;   
        }); 
      },
      selectedIndex: currentState,
    );
  }
}