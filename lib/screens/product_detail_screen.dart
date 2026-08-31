import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/app_providers.dart';
import '../l10n/app_localizations.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({required this.productId, super.key});
  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(productDetailProvider(productId));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: ref.watch(favoritesProvider).contains(productId)
                ? l10n.favoriteRemove(productId)
                : l10n.favoriteAdd(productId),
            onPressed: detail.hasValue
                ? () => ref.read(favoritesProvider.notifier).toggle(productId)
                : null,
            icon: Icon(
              ref.watch(favoritesProvider).contains(productId)
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
          ),
        ],
      ),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => _DetailError(
          message: error.toString(),
          onRetry: () => ref.invalidate(productDetailProvider(productId)),
        ),
        data: (product) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: AspectRatio(
                  aspectRatio: 1.05,
                  child: Semantics(
                    image: true,
                    label: l10n.productImage(product.name),
                    child: Image.network(
                      product.imageUrl,
                      excludeFromSemantics: true,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xFFE3E8E2),
                        child: Icon(Icons.image_outlined, size: 54),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                product.category.toUpperCase(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  letterSpacing: 1.2,
                  color: const Color(0xFFE66E4E),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: const Color(0xFFE66E4E)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(Icons.star_rounded, color: Color(0xFFF1AE45)),
                  const SizedBox(width: 4),
                  Text('${product.rating}  (${product.reviewCount} reviews)'),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                product.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    ref.read(cartNotifierProvider.notifier).add(product);
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(l10n.addedToBag)));
                  },
                  icon: const Icon(Icons.shopping_bag_outlined),
                  label: Text(l10n.addToBag),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailError extends StatelessWidget {
  const _DetailError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded, size: 42),
            const SizedBox(height: 12),
            const Text('Unable to load this product.'),
            const SizedBox(height: 4),
            Text(message, textAlign: TextAlign.center),
            TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
