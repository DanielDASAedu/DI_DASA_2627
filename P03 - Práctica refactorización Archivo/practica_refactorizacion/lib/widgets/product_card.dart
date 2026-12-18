import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';
import 'package:practica_refactorizacion/theme/app_text_styles.dart';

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
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color:AppColors.border),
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
            color: AppColors.iconPrimary,
          ),
        ),
        title: Text(
          product.name,
          style: AppTextStyles.cardTitle
        ),
        subtitle: Text(
          '${product.category} · ${product.description}\n€${(product.price).toStringAsFixed(2)}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.cardSubtitle
        ),
        trailing: IconButton(
          onPressed: () => toggleFavorite(product.id),
          icon: Icon(
            isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            color: isFavorite
                ? AppColors.favorite
                : AppColors.iconUnSelected,
          ),
        ),
      ),
    );
  }
}
