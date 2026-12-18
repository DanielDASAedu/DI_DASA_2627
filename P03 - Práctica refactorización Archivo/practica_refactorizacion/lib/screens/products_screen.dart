import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/widgets/primary_button.dart';
import 'package:practica_refactorizacion/widgets/product_card.dart';
import 'package:practica_refactorizacion/widgets/section_title.dart';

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
        SectionTitle(
          title: "Todos los productos",
          subtitle: "Encuentra el producto que mejor se adapta a ti.",
        ),
        
        const SizedBox(height: 16),

        PrimaryButton(
          updateScreen: updateScreen,
          icon: Icons.favorite_border_rounded,
          data: "Ver mis favoritos",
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
