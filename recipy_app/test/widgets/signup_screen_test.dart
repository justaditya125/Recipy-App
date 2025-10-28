import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:recipy_app/screens/signup_screen.dart';
import 'package:recipy_app/stores/auth_store.dart';

void main() {
  group('SignupScreen', () {
    late AuthStore authStore;

    setUp(() {
      authStore = AuthStore();
    });

    testWidgets('displays title', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      expect(find.text('Create Account'), findsOneWidget);
      expect(find.text('Create Account'), findsOneWidget);
    });

    testWidgets('has name, email and password fields', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('Full Name'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('has signup button', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      expect(find.widgetWithText(ElevatedButton, 'Sign Up'), findsOneWidget);
    });

    testWidgets('shows error message for empty name', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      // Enter empty name
      await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), '');
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'test@example.com');
      await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'password123');
      
      // Tap signup button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign Up'));
      await tester.pump();

      expect(find.text('Please enter your name'), findsOneWidget);
    });

    testWidgets('shows error message for invalid email', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      // Enter invalid email
      await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), 'Test User');
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'invalid-email');
      await tester.enterText(find.widgetWithText(TextFormField, 'Password'), 'password123');
      
      // Tap signup button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign Up'));
      await tester.pump();

      expect(find.text('Please enter a valid email'), findsOneWidget);
    });

    testWidgets('shows error message for short password', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Provider<AuthStore>.value(
            value: authStore,
            child: const SignupScreen(),
          ),
        ),
      );

      // Enter valid data with short password
      await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), 'Test User');
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'test@example.com');
      await tester.enterText(find.widgetWithText(TextFormField, 'Password'), '123');
      
      // Tap signup button
      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign Up'));
      await tester.pump();

      expect(find.text('Password must be at least 6 characters'), findsOneWidget);
    });
  });
}