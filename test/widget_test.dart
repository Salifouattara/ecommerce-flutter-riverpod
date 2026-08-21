// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/main.dart';
import 'package:ecommerce_app/providers/app_providers.dart';

void main() {
  const products = [
    Product(
      id: 'widget-product',
      name: 'Widget Sneakers',
      price: 80,
      imageUrl: 'https://example.com/widget.jpg',
      category: 'Shoes',
      description: 'A product for widget tests.',
      rating: 4.8,
    ),
  ];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('catalog renders and search filters products', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          productsProvider.overrideWith((ref) async => products),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Discover your next favorite'), findsOneWidget);
    expect(find.text('Fresh finds'), findsOneWidget);
    expect(find.text('Widget Sneakers'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'does not exist');
    await tester.pump();
    expect(find.text('No products match your search.'), findsOneWidget);
  });

  testWidgets('category dropdown changes the active filter', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          productsProvider.overrideWith((ref) async => products),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clothing').last);
    await tester.pump();

    expect(find.text('No products match your search.'), findsOneWidget);
  });
}
