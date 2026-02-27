// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:advicely/widgets/traduire_button.dart';

import 'package:advicely/main.dart';

void main() {
  testWidgets('app displays title and main page', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the main title and page are shown.
    expect(find.text('Advicely'), findsOneWidget);
    expect(find.text('Conseil de vie'), findsOneWidget);
  });

  testWidgets('generate button produces a quote and translate toggles', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // no quote initially
    expect(find.text('Appuyez sur générer'), findsOneWidget);

    // tap generate – scroll into view first
    await tester.scrollUntilVisible(find.text('generer'), 500);
    await tester.tap(find.text('generer'));
    await tester.pumpAndSettle();

    // quote should change from placeholder
    expect(find.text('Appuyez sur générer'), findsNothing);
    expect(find.byType(TraduireButton), findsOneWidget);

    // tap translate -> should display french version (starts with La vie or Être)
    await tester.tap(find.text('traduire'));
    await tester.pumpAndSettle();

    final quoteFinder =
        find.textContaining('La vie').evaluate().isNotEmpty ||
        find.textContaining('Être').evaluate().isNotEmpty;
    expect(quoteFinder, true);
  });
}
