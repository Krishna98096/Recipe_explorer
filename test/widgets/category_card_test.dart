import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/services/featured_recipes.dart';
import 'package:recipe_explorer/widgets/category_card.dart';

void main() {
  testWidgets('loads the Nepali cuisine image from app assets', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 240,
            width: 240,
            child: CategoryCard(category: nepaliCuisineCategory, onTap: () {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Image), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
