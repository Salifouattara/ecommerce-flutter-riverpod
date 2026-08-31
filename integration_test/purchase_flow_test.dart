import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('customer adds a product and reaches checkout', (tester) async {
    SharedPreferences.setMockInitialValues({});
    app.main();
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .ancestor(
            of: find.text('Cloud Knit Sneakers'),
            matching: find.byType(InkWell),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Add to bag'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add to bag'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bag'));
    await tester.pumpAndSettle();
    expect(find.text('Cloud Knit Sneakers'), findsOneWidget);
    await tester.tap(find.text('Continue to checkout'));
    await tester.pump();
    expect(find.text('Checkout is ready for your order.'), findsOneWidget);
  });
}
