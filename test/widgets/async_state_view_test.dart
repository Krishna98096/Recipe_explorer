import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/widgets/async_state_view.dart';

void main() {
  testWidgets('error view shows the message and calls Retry', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoadErrorView(
            message: 'Check your connection and try again.',
            onRetry: () => retries++,
          ),
        ),
      ),
    );

    expect(find.text('Check your connection and try again.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retries, 1);
  });

  testWidgets('empty view shows its title and message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyStateView(title: 'No results', message: 'Try another name.'),
        ),
      ),
    );

    expect(find.text('No results'), findsOneWidget);
    expect(find.text('Try another name.'), findsOneWidget);
  });
}
