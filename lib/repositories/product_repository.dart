import '../models/product.dart';

class ProductRepository {
  static const _products = [
    Product(
      id: 'p1',
      name: 'Cloud Knit Sneakers',
      price: 129.00,
      imageUrl:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900',
      category: 'Shoes',
      description:
          'A lightweight everyday sneaker with a soft knit upper and responsive cushioning.',
      rating: 4.8,
      reviewCount: 124,
    ),
    Product(
      id: 'p2',
      name: 'Linen Weekend Shirt',
      price: 78.00,
      imageUrl:
          'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=900',
      category: 'Clothing',
      description:
          'Relaxed linen tailoring made for slow mornings and warm afternoons.',
      rating: 4.6,
      reviewCount: 86,
    ),
    Product(
      id: 'p3',
      name: 'Arc Ceramic Lamp',
      price: 94.00,
      imageUrl:
          'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=900',
      category: 'Home',
      description:
          'A sculptural ceramic lamp that adds a warm, quiet glow to any room.',
      rating: 4.9,
      reviewCount: 51,
    ),
    Product(
      id: 'p4',
      name: 'Daily Ritual Tote',
      price: 52.00,
      imageUrl:
          'https://images.unsplash.com/photo-1544816155-12df9643f363?w=900',
      category: 'Accessories',
      description:
          'A durable cotton canvas tote with a generous interior for everyday essentials.',
      rating: 4.7,
      reviewCount: 203,
    ),
    Product(
      id: 'p5',
      name: 'Studio Headphones',
      price: 189.00,
      imageUrl:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=900',
      category: 'Tech',
      description:
          'Immersive wireless sound with all-day comfort and a clean studio profile.',
      rating: 4.8,
      reviewCount: 164,
    ),
    Product(
      id: 'p6',
      name: 'Terrazzo Side Table',
      price: 215.00,
      imageUrl:
          'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=900',
      category: 'Home',
      description:
          'A compact terrazzo accent table with a playful finish and solid oak legs.',
      rating: 4.5,
      reviewCount: 39,
    ),
  ];

  Future<List<Product>> fetchProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return _products;
  }

  Future<Product> fetchProduct(String productId) async {
    final products = await fetchProducts();
    return products.firstWhere(
      (product) => product.id == productId,
      orElse: () => throw StateError('Product not found: $productId'),
    );
  }
}
