import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/screens/login_screen.dart';
import 'package:recipy_app/stores/auth_store.dart';

void main() {
  group('LoginScreen', () {
    late AuthStore authStore;

    setUp(() {
      authStore = AuthStore();
    });

    testWidgets('displays title', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const LoginScreen(),
          ),
        ),
      );

      expect(find.text('Recipe Book'), findsOneWidget);
    });

    testWidgets('has email and password fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const LoginScreen(),
          ),
        ),
      );

      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('has login button', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const LoginScreen(),
          ),
        ),
      );

      expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    });

    testWidgets('shows error message for invalid email', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const LoginScreen(),
          ),
        ),
      );

      // Enter invalid email
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'invalid-email');
      await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'password123');
      
      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();

      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('shows error message for short password', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const LoginScreen(),
          ),
        ),
      );

      // Enter valid email and short password
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'test@example.com');
      await tester.enterText(find.widgetWithText(TextFormField, 'Password'), '123');
      
      // Tap login button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
      await tester.pump();

      expect(find.text('Password must be at least 6 characters'), findsOneWidget);
    });
  });
}