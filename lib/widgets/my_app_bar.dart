import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget{
  const MyAppBar({
    this.title = 'QuickRecipes',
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
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 28,),),
      backgroundColor: Color(0xFFFF6F3C), 
      foregroundColor: Colors.white,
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
        )
      : null,
    );
  }
}