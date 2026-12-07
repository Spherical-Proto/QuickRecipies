import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget{
  const MyAppBar({
    required this.title,
    this.showBackButton = false,
    super.key
  });
  final String title;
  final bool showBackButton;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override 
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
      backgroundColor: Colors.deepOrange, 
      centerTitle: false,
      leading: showBackButton
      ? IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
          icon: const Icon(Icons.arrow_back),
          style: IconButton.styleFrom(foregroundColor: Colors.white),
        )
      : null,
    );
  }
}