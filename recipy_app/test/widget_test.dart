import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App framework loads', (WidgetTester tester) async {
    // Build a simple MaterialApp and trigger a frame.
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: Text('Test'),
      ),
    ));

    // Verify that Flutter framework works
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}