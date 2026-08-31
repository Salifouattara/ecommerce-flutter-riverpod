import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/product.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_providers.dart';
import 'product_detail_screen.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final products = ref.watch(filteredProductsProvider);
    final selectedCategory = ref.watch(categoryFilterProvider);
    final selectedSort = ref.watch(sortProvider);
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.greeting,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.discover,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        radius: 24,
                        backgroundImage: const NetworkImage(
                          'https://i.pravatar.cc/100?img=47',
                        ),
                        onBackgroundImageError: (_, _) {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  TextField(
                    onChanged: (value) =>
                        ref.read(searchQueryProvider.notifier).state = value,
                    decoration: InputDecoration(
                      hintText: l10n.searchProducts,
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: const Icon(Icons.tune_rounded),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.freshFinds,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      PopupMenuButton<String>(
                        initialValue: selectedSort,
                        onSelected: (value) =>
                            ref.read(sortProvider.notifier).state = value,
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'Featured',
                            child: Text('Featured'),
                          ),
                          PopupMenuItem(
                            value: 'Top rated',
                            child: Text('Top rated'),
                          ),
                          PopupMenuItem(
                            value: 'Price: low',
                            child: Text('Price: low'),
                          ),
                          PopupMenuItem(
                            value: 'Price: high',
                            child: Text('Price: high'),
                          ),
                        ],
                        child: Row(
                          children: [
                            Text(
                              selectedSort,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const Icon(Icons.keyboard_arrow_down_rounded),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedCategory,
                    decoration: InputDecoration(
                      labelText: l10n.filterByCategory,
                      prefixIcon: const Icon(Icons.category_outlined),
                    ),
                    items:
                        const [
                          'All',
                          'Clothing',
                          'Shoes',
                          'Home',
                          'Accessories',
                          'Tech',
                        ].map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                    onChanged: (category) {
                      if (category != null) {
                        ref.read(categoryFilterProvider.notifier).state =
                            category;
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          products.when(
            loading: () => const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, _) => SliverFillRemaining(
              child: _ErrorState(
                onRetry: () => ref.invalidate(productsProvider),
              ),
            ),
            data: (items) => items.isEmpty
                ? SliverFillRemaining(
                    child: Center(child: Text(l10n.noProducts)),
                  )
                : SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 18,
                            childAspectRatio: .69,
                          ),
                      itemCount: items.length,
                      itemBuilder: (_, index) =>
                          ProductCard(product: items[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends ConsumerWidget {
  const ProductCard({required this.product, super.key});
  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isFavorite = ref.watch(favoritesProvider).contains(product.id);
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(productId: product.id),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Semantics(
                      image: true,
                      label: l10n.productImage(product.name),
                      child: Image.network(
                        product.imageUrl,
                        excludeFromSemantics: true,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const ColoredBox(
                          color: Color(0xFFE3E8E2),
                          child: Icon(Icons.image_outlined, size: 38),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton.filledTonal(
                    tooltip: isFavorite
                        ? l10n.favoriteRemove(product.name)
                        : l10n.favoriteAdd(product.name),
                    onPressed: () =>
                        ref.read(favoritesProvider.notifier).toggle(product.id),
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.deepOrange : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 3),
          Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFFE66E4E),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Icon(Icons.cloud_off_rounded, size: 42),
      const SizedBox(height: 12),
      const Text('We could not load the catalog.'),
      TextButton(onPressed: onRetry, child: const Text('Try again')),
    ],
  );
}
