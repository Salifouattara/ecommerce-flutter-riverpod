import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ecommerce_app/providers/app_providers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('toggle adds a product to favorites', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(favoritesProvider.notifier).toggle('p1');
    expect(container.read(favoritesProvider), contains('p1'));
  });

  test('toggle removes an existing favorite', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(favoritesProvider.notifier);
    notifier.toggle('p1');
    notifier.toggle('p1');
    expect(container.read(favoritesProvider), isEmpty);
  });

  test('restores persisted favorites', () async {
    SharedPreferences.setMockInitialValues({
      'favorite_product_ids': ['p2', 'p4'],
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(favoritesProvider);
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(favoritesProvider), containsAll(['p2', 'p4']));
  });
}
