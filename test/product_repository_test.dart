import 'package:flutter_test/flutter_test.dart';
import 'package:ecommerce_app/repositories/product_repository.dart';

void main() {
  late ProductRepository repository;
  setUp(() => repository = ProductRepository());

  test('fetchProducts returns the complete catalog', () async {
    final products = await repository.fetchProducts();
    expect(products, hasLength(6));
    expect(products.map((p) => p.id).toSet(), hasLength(6));
  });

  test('fetchProduct returns the matching product', () async {
    final product = await repository.fetchProduct('p3');
    expect(product.name, 'Arc Ceramic Lamp');
    expect(product.category, 'Home');
  });

  test('fetchProduct throws for an unknown id', () {
    expect(repository.fetchProduct('missing'), throwsStateError);
  });
}
