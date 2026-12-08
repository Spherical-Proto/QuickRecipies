
import 'package:flutter_test/flutter_test.dart';
import 'package:adt_recipe_project/main.dart';

void main() {
  testWidgets('QuickRecipies home screen loads',
      (WidgetTester tester) async {
    await tester.pumpWidget(const QuickRecipiesApp());

    expect(find.text('Welcome to QuickRecipies!'), findsOneWidget);
    expect(
      find.text('Discover delicious recipes anytime.'),
      findsOneWidget,
    );
  });
}
