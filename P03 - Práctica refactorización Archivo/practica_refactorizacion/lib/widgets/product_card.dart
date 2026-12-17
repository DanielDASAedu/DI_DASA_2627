import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';

class ProductCard extends StatelessWidget {
  const new({
    super.key,
    required this.toggleFavorite,
    required this.isFavorite,
    required this.product
  });

  final Function toggleFavorite;
  final bool isFavorite;
  final Product product;

  @override
  Widget build(BuildContext context) {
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
  }
}
