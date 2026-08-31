import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/providers/app_providers.dart';

void main() {
  const product = Product(
    id: 'test-product',
    name: 'Test product',
    price: 25,
    imageUrl: 'https://example.com/product.jpg',
    category: 'Test',
    description: 'A product used by the cart unit test.',
    rating: 5,
  );

  test('adds products and increments an existing line', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final cart = container.read(cartNotifierProvider.notifier);

    cart.add(product);
    cart.add(product);

    final items = container.read(cartNotifierProvider);
    expect(items, hasLength(1));
    expect(items.single.quantity, 2);
    expect(container.read(cartTotalProvider), 50);
  });

  test('updates quantity and removes a line at zero', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final cart = container.read(cartNotifierProvider.notifier);

    cart.add(product);
    cart.updateQuantity(product.id, 4);
    expect(container.read(cartNotifierProvider).single.quantity, 4);

    cart.updateQuantity(product.id, 0);
    expect(container.read(cartNotifierProvider), isEmpty);
  });

  test('removes a selected line and clear empties the cart', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final cart = container.read(cartNotifierProvider.notifier);
    cart.add(product);
    cart.remove(product.id);
    expect(container.read(cartNotifierProvider), isEmpty);
    cart.add(product);
    cart.clear();
    expect(container.read(cartTotalProvider), 0);
  });
}
