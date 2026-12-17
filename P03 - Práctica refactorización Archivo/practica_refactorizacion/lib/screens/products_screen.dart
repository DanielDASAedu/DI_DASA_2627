import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';

class ProductsScreen extends StatelessWidget {
  final List<Product> products;
  final VoidCallback? updateScreen;
  final Set<int> favoriteIds;
    final Function toggleFavorite;

  const ProductsScreen({super.key, required this.products, required this.updateScreen, required this.favoriteIds, required this.toggleFavorite});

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
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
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
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF858397),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Tarjetas de todos los productos.
            ...products.map((product) {
              final isFavorite = favoriteIds.contains(product.id);

              return Card(
                color: Colors.white,
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE9E8F0)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: product.color,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      product.icon,
                      size: 29,
                      color: const Color(0xFF373452),
                    ),
                  ),
                  title: Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF25243A),
                    ),
                  ),
                  subtitle: Text(
                    '${product.category} · ${product.description}\n€${(product.price).toStringAsFixed(2)}',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Color(0xFF77768A),
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () => toggleFavorite(product.id),
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite
                          ? const Color(0xFFE45172)
                          : const Color(0xFF9291A2),
                    ),
                  ),
                ),
              );
            }),
          ],
        );
  }
}