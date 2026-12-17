import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Product> favoriteProducts;
    final Set<int> favoriteIds;
  final VoidCallback? updateScreen;
  final Function toggleFavorite;
  const FavoritesScreen({
    super.key,
    required this.favoriteProducts,
    required this.favoriteIds,
    required this.updateScreen,
    required this.toggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        const Text(
          'Tus favoritos',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF25243A),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Aquí encontrarás los productos que has guardado.',
          style: TextStyle(fontSize: 14, color: Color(0xFF77768A)),
        ),
        const SizedBox(height: 22),
        if (favoriteIds.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE9E8F0)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.favorite_border_rounded,
                  size: 48,
                  color: Color(0xFFAAA9BA),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Todavía no tienes favoritos',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF25243A),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Pulsa el corazón de un producto para guardarlo aquí.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Color(0xFF77768A)),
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
                  icon: const Icon(Icons.storefront_outlined),
                  label: const Text(
                    'Ir al catálogo',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          )
        else ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Productos guardados',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF25243A),
                ),
              ),
              Text(
                '${favoriteProducts.length} productos',
                style: const TextStyle(fontSize: 12, color: Color(0xFF858397)),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Tarjetas de los productos favoritos.
          ...favoriteProducts.map((product) {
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
      ],
    );
  }
}
