import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spice_and_pickle_nepal/pages/dashboard_page.dart';

void main() {
  testWidgets('bottom navigation opens each dashboard section', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Bring home the flavour.'), findsOneWidget);

    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    expect(find.text('A jar for every craving.'), findsOneWidget);

    await tester.tap(find.text('Orders'));
    await tester.pumpAndSettle();
    expect(find.text('Your orders'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Your profile'), findsOneWidget);
  });

  testWidgets('shop search filters products by name', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Gundruk');
    await tester.pumpAndSettle();

    expect(find.text('Homestyle Gundruk'), findsOneWidget);
    expect(find.text('Timur Chili Pickle'), findsNothing);
  });
}
