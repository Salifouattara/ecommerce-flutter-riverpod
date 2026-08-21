import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../repositories/product_repository.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final productsProvider = FutureProvider<List<Product>>((ref) {
  return ref.watch(productRepositoryProvider).fetchProducts();
});

final searchQueryProvider = StateProvider<String>((ref) => '');
final filterQueryProvider = searchQueryProvider;
final categoryFilterProvider = StateProvider<String>((ref) => 'All');
final sortProvider = StateProvider<String>((ref) => 'Featured');

final productDetailProvider = FutureProvider.family<Product, String>((ref, id) {
  return ref.watch(productRepositoryProvider).fetchProduct(id);
});

final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final products = ref.watch(productsProvider);
  final query = ref.watch(searchQueryProvider).trim().toLowerCase();
  final category = ref.watch(categoryFilterProvider);
  final sort = ref.watch(sortProvider);

  return products.whenData((items) {
    final filtered = items.where((product) {
      final matchesQuery =
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);
      return matchesQuery &&
          (category == 'All' || product.category == category);
    }).toList();

    if (sort == 'Price: low') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (sort == 'Price: high') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    } else if (sort == 'Top rated') {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return filtered;
  });
});

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => const [];

  void add(Product product) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      state = [...state, CartItem(product: product)];
    } else {
      updateQuantity(product.id, state[index].quantity + 1);
    }
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity < 1) {
      remove(productId);
      return;
    }
    state = [
      for (final item in state)
        if (item.product.id == productId)
          item.copyWith(quantity: quantity)
        else
          item,
    ];
  }

  void remove(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void clear() => state = const [];
}

final cartNotifierProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartTotalProvider = Provider<double>((ref) {
  return ref
      .watch(cartNotifierProvider)
      .fold(0, (total, item) => total + item.subtotal);
});

class FavoritesNotifier extends Notifier<Set<String>> {
  static const _storageKey = 'favorite_product_ids';
  final _pendingOperations = <String, bool>{};

  @override
  Set<String> build() {
    unawaited(_restore());
    return <String>{};
  }

  Future<void> _restore() async {
    final preferences = await SharedPreferences.getInstance();
    final savedIds = preferences.getStringList(_storageKey) ?? const [];
    final restoredIds = savedIds.toSet();
    for (final operation in _pendingOperations.entries) {
      if (operation.value) {
        restoredIds.add(operation.key);
      } else {
        restoredIds.remove(operation.key);
      }
    }
    state = restoredIds;
    await _persist(restoredIds);
  }

  void toggle(String productId) {
    final nextState = {...state};
    if (nextState.contains(productId)) {
      nextState.remove(productId);
    } else {
      nextState.add(productId);
    }
    state = nextState;
    _pendingOperations[productId] = nextState.contains(productId);
    unawaited(_persist(nextState));
  }

  Future<void> _persist(Set<String> ids) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(_storageKey, ids.toList());
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<String>>(
  FavoritesNotifier.new,
);

final currentUserProvider = Provider<User>((ref) {
  return const User(
    name: 'Maya Laurent',
    email: 'maya.laurent@example.com',
    membership: 'Gold member',
    avatarUrl: 'https://i.pravatar.cc/200?img=47',
  );
});
