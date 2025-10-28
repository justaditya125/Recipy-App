import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipy_app/widgets/search_bar.dart';

void main() {
  group('CustomSearchBar', () {
    testWidgets('displays hint text', (WidgetTester tester) async {
      final controller = TextEditingController();
      addTearDown(() => controller.dispose());
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomSearchBar(
              hintText: 'Search recipes...',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.text('Search recipes...'), findsOneWidget);
    });

    testWidgets('calls onChanged when text is entered', (WidgetTester tester) async {
      String? changedText;
      final controller = TextEditingController();
      addTearDown(() => controller.dispose());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomSearchBar(
              hintText: 'Search recipes...',
              controller: controller,
              onChanged: (value) => changedText = value,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'pizza');
      await tester.pump();

      expect(changedText, 'pizza');
    });

    testWidgets('calls onClear when clear button is pressed', (WidgetTester tester) async {
      bool cleared = false;
      final controller = TextEditingController(text: 'pizza');
      addTearDown(() => controller.dispose());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomSearchBar(
              hintText: 'Search recipes...',
              controller: controller,
              onClear: () => cleared = true,
            ),
          ),
        ),
      );

      // Ensure there's text in the field to show the clear button
      expect(find.byIcon(Icons.clear), findsOneWidget);
      
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pump();

      expect(cleared, true);
    });

    testWidgets('clear button is visible when text is present', (WidgetTester tester) async {
      final controller = TextEditingController(text: 'pizza');
      addTearDown(() => controller.dispose());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomSearchBar(
              hintText: 'Search recipes...',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.clear), findsOneWidget);
    });

    testWidgets('clear button is hidden when text is empty', (WidgetTester tester) async {
      final controller = TextEditingController();
      addTearDown(() => controller.dispose());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomSearchBar(
              hintText: 'Search recipes...',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.clear), findsNothing);
    });
  });
}