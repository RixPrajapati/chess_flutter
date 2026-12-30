import 'package:chess/pages/login_page.dart';
import 'package:chess/pages/dashboard_page.dart';
import 'package:chess/pages/onboarding_page.dart';
import 'package:chess/pages/onboarding_page_three.dart';
import 'package:chess/pages/onboarding_page_two.dart';
import 'package:chess/pages/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Onboarding', () {
    testWidgets('moves through all three onboarding pages', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));

      expect(find.text('Play & Practice Chess'), findsOneWidget);
      final titleStyle = tester
          .widget<Text>(find.text('Play & Practice Chess'))
          .style;
      expect(titleStyle?.fontFamily, 'OpenSans Variable');
      expect(
        tester
            .widget<Text>(
              find.text(
                'Play games on a clean 8×8 board and practice your moves at your own pace.',
              ),
            )
            .style
            ?.fontFamily,
        'OpenSans Italic',
      );

      await tester.tap(find.widgetWithText(FilledButton, 'Next'));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingPageTwo), findsOneWidget);
      expect(find.text('Learn from Every Move'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Next'));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingPageThree), findsOneWidget);
      expect(find.text('Build Your Chess Skills'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('Skip opens the login page', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginPage), findsOneWidget);
    });
  });

  group('LoginPage', () {
    testWidgets('opens dashboard after valid login', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      await tester.enterText(
        find.byType(TextFormField).first,
        'player@example.com',
      );
      await tester.enterText(find.byType(TextFormField).last, 'password');

      await tester.tap(find.widgetWithText(FilledButton, 'Login'));
      await tester.pumpAndSettle();

      expect(find.byType(DashboardPage), findsOneWidget);
      expect(find.text('Dashboard'), findsOneWidget);
    });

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
