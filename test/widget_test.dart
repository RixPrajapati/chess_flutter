import 'package:chess/pages/login.dart';
import 'package:chess/pages/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginPage', () {
    testWidgets('shows the login form and validates required fields', (
      tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      expect(find.text('Chess Coach AI'), findsOneWidget);
      expect(
        find.text('Welcome back! Sign in to continue your\nchess learning.'),
        findsOneWidget,
      );
      expect(find.byType(TextFormField), findsNWidgets(2));

      await tester.tap(find.widgetWithText(FilledButton, 'Login'));
      await tester.pumpAndSettle();

      expect(find.text('Enter your email'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);
    });

    testWidgets('toggles password visibility', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      expect(
        tester
            .widget<EditableText>(
              find.descendant(
                of: find.byType(TextFormField).last,
                matching: find.byType(EditableText),
              ),
            )
            .obscureText,
        isTrue,
      );

      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();

      expect(find.byTooltip('Hide password'), findsOneWidget);
      expect(
        tester
            .widget<EditableText>(
              find.descendant(
                of: find.byType(TextFormField).last,
                matching: find.byType(EditableText),
              ),
            )
            .obscureText,
        isFalse,
      );
    });

    testWidgets('navigates to registration and back to login', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();
      expect(find.byType(RegisterPage), findsOneWidget);

      final loginButton = find.widgetWithText(TextButton, 'Login');
      await tester.ensureVisible(loginButton);
      await tester.tap(loginButton);
      await tester.pumpAndSettle();

      expect(find.byType(RegisterPage), findsNothing);
      expect(
        find.text('Welcome back! Sign in to continue your\nchess learning.'),
        findsOneWidget,
      );
    });
  });
}
