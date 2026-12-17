import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  final List<Product> products;
  final VoidCallback? updateScreen;
  final Set<int> favoriteIds;
  final Function toggleFavorite;

  const ProductsScreen({
    super.key,
    required this.products,
    required this.updateScreen,
    required this.favoriteIds,
    required this.toggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Todos los productos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Encuentra el producto que mejor se adapta a ti.',
          style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: updateScreen,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF5146D8),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.favorite_border_rounded),
          label: const Text(
            'Ver mis favoritos',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Catálogo completo',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF25243A),
              ),
            ),
            Text(
              '${products.length} productos',
              style: const TextStyle(fontSize: 12, color: Color(0xFF858397)),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Tarjetas de todos los productos.
        ...products.map((product) {
          final isFavorite = favoriteIds.contains(product.id);
          return ProductCard(
            toggleFavorite: toggleFavorite,
            isFavorite: isFavorite,
            product: product,
          );
        }),
      ],
    );
  }
}
