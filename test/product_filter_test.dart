import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/models/product.dart';
import 'package:ecommerce_app/providers/app_providers.dart';

const products = [
  Product(
    id: '1',
    name: 'Red Shoe',
    price: 80,
    imageUrl: '',
    category: 'Shoes',
    description: 'Light runner',
    rating: 4.2,
  ),
  Product(
    id: '2',
    name: 'Blue Shirt',
    price: 30,
    imageUrl: '',
    category: 'Clothing',
    description: 'Soft cotton',
    rating: 4.9,
  ),
  Product(
    id: '3',
    name: 'Desk Lamp',
    price: 50,
    imageUrl: '',
    category: 'Home',
    description: 'RED ceramic',
    rating: 4.5,
  ),
];

ProviderContainer createContainer() => ProviderContainer(
  overrides: [productsProvider.overrideWith((ref) async => products)],
);

Future<List<Product>> filtered(ProviderContainer container) async {
  await container.read(productsProvider.future);
  return container.read(filteredProductsProvider).requireValue;
}

void main() {
  test('search matches product names case-insensitively', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    container.read(searchQueryProvider.notifier).state = 'rEd';
    expect((await filtered(container)).map((p) => p.id), ['1', '3']);
  });

  test('category filter keeps only matching products', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    container.read(categoryFilterProvider.notifier).state = 'Home';
    expect((await filtered(container)).single.id, '3');
  });

  test('sorts prices from low to high', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    container.read(sortProvider.notifier).state = 'Price: low';
    expect((await filtered(container)).map((p) => p.price), [30, 50, 80]);
  });

  test('sorts by rating and price descending', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    container.read(sortProvider.notifier).state = 'Top rated';
    expect((await filtered(container)).first.id, '2');
    container.read(sortProvider.notifier).state = 'Price: high';
    expect((await filtered(container)).first.id, '1');
  });
}
