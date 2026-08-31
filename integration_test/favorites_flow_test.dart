import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('customer saves and removes a favorite', (tester) async {
    SharedPreferences.setMockInitialValues({});
    app.main();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add Cloud Knit Sneakers to favorites'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Cloud Knit Sneakers'), findsOneWidget);
    await tester.tap(
      find.byTooltip('Remove Cloud Knit Sneakers from favorites'),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Tap the heart on a product to save it here.'),
      findsOneWidget,
    );
  });
}
