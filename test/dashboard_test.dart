import 'package:chess/pages/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('switches dashboard sections and returns home', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    for (final (label, title) in [
      ('Games', 'Game history'),
      ('Profile', 'Player profile'),
      ('Home', 'Dashboard'),
    ]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    }
  });
  testWidgets('opens full sample history from the weekly overview', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    expect(find.text('5 of 7 games played'), findsOneWidget);
    expect(find.text('Arun'), findsNothing);
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(find.text('Arun'), findsOneWidget);
  });
}
