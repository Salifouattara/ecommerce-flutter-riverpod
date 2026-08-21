import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cart_item.dart';
import '../providers/app_providers.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartNotifierProvider);
    final total = ref.watch(cartTotalProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your bag', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text(
              '${items.length} ${items.length == 1 ? 'item' : 'items'} ready to go',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('Your bag is waiting for something special.'),
                    )
                  : ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                      itemBuilder: (_, index) =>
                          CartItemTile(item: items[index]),
                    ),
            ),
            if (items.isNotEmpty) ...[
              const Divider(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: Theme.of(context).textTheme.titleLarge),
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Checkout is ready for your order.'),
                    ),
                  ),
                  child: const Text('Continue to checkout'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class CartItemTile extends ConsumerWidget {
  const CartItemTile({required this.item, super.key});
  final CartItem item;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          item.product.imageUrl,
          width: 82,
          height: 82,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const ColoredBox(
            color: Color(0xFFE3E8E2),
            child: SizedBox(
              width: 82,
              height: 82,
              child: Icon(Icons.image_outlined),
            ),
          ),
        ),
      ),
      const SizedBox(width: 13),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 5),
            Text(
              '\$${item.product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton.filledTonal(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 30,
                    height: 30,
                  ),
                  onPressed: () => ref
                      .read(cartNotifierProvider.notifier)
                      .updateQuantity(item.product.id, item.quantity - 1),
                  icon: const Icon(Icons.remove, size: 16),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('${item.quantity}'),
                ),
                IconButton.filledTonal(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 30,
                    height: 30,
                  ),
                  onPressed: () => ref
                      .read(cartNotifierProvider.notifier)
                      .updateQuantity(item.product.id, item.quantity + 1),
                  icon: const Icon(Icons.add, size: 16),
                ),
              ],
            ),
          ],
        ),
      ),
      IconButton(
        onPressed: () =>
            ref.read(cartNotifierProvider.notifier).remove(item.product.id),
        icon: const Icon(Icons.close_rounded),
      ),
    ],
  );
}
