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
        overrides: [productsProvider.overrideWith((ref) async => products)],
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
        overrides: [productsProvider.overrideWith((ref) async => products)],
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

  testWidgets('product detail adds an item to the cart', (tester) async {
    final container = ProviderContainer(
      overrides: [
        productsProvider.overrideWith((ref) async => products),
        productDetailProvider.overrideWith((ref, id) async => products.single),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const MyApp()),
    );
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -450));
    await tester.pumpAndSettle();
    await tester.tap(
      find
          .ancestor(of: find.text('Widget Sneakers'), matching: find.byType(InkWell))
          .first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Add to bag'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Add to bag'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add to bag'));
    await tester.pump();
    expect(
      container.read(cartNotifierProvider).single.product.id,
      'widget-product',
    );
    expect(find.text('Added to your bag'), findsOneWidget);
  });

  testWidgets('cart renders a product and updates its quantity', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [productsProvider.overrideWith((ref) async => products)],
    );
    addTearDown(container.dispose);
    container.read(cartNotifierProvider.notifier).add(products.single);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const MyApp()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bag'));
    await tester.pumpAndSettle();
    expect(find.text('Widget Sneakers'), findsOneWidget);
    await tester.tap(find.byTooltip('Increase quantity of Widget Sneakers'));
    await tester.pump();
    expect(container.read(cartNotifierProvider).single.quantity, 2);
  });

  testWidgets('favorites displays a saved product', (tester) async {
    final container = ProviderContainer(
      overrides: [productsProvider.overrideWith((ref) async => products)],
    );
    addTearDown(container.dispose);
    container.read(favoritesProvider.notifier).toggle('widget-product');
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const MyApp()),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Saved pieces'), findsOneWidget);
    expect(find.text('Widget Sneakers'), findsOneWidget);
  });

  testWidgets('profile shows user identity and sign-out feedback', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [productsProvider.overrideWith((ref) async => products)],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Maya Laurent'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Sign out'), 300);
    await tester.tap(find.text('Sign out'));
    await tester.pump();
    expect(find.text('You have been safely signed out.'), findsOneWidget);
  });
}
