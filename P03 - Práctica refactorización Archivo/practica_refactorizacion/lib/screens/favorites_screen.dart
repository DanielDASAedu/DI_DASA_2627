import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';
import 'package:practica_refactorizacion/theme/app_dimensions.dart';
import 'package:practica_refactorizacion/theme/app_text_styles.dart';
import 'package:practica_refactorizacion/widgets/primary_button.dart';
import 'package:practica_refactorizacion/widgets/product_card.dart';
import 'package:practica_refactorizacion/widgets/section_title.dart';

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
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sliderPadding,
        AppSpacing.sliderPadding,
        AppSpacing.sliderPadding,
        AppSpacing.sliderBottomPadding,
      ),
      children: [
        SectionTitle(
          title: "Tus favoritos",
          subtitle: "Aquí encontrarás los productos que has guardado.",
        ),

        const SizedBox(height: AppSpacing.xxl),
        if (favoriteIds.isEmpty)
          Container(
            padding: const EdgeInsets.all(
              AppSpacing.emptyFavoritesMessagePadding,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(
                AppRadius.emptyFavoritesMessageBorder,
              ),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.favorite_border_rounded,
                  size: AppDimension.emptyStateIconSize,
                  color: AppColors.iconUnSelected,
                ),
                const SizedBox(height: AppSpacing.md),
                const Text(
                  'Todavía no tienes favoritos',
                  style: AppTextStyles.favoriteTitle,
                ),
                const SizedBox(height: AppSpacing.xxs),
                const Text(
                  'Pulsa el corazón de un producto para guardarlo aquí.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.favoriteSubtitle,
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  updateScreen: updateScreen,
                  icon: Icons.storefront_outlined,
                  data: "Ir al catálogo",
                ),
              ],
            ),
          )
        else ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Productos guardados', style: AppTextStyles.bodyTitle),
              Text(
                '${favoriteProducts.length} productos',
                style: AppTextStyles.totalProducts,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),

          // Tarjetas de los productos favoritos.
          ...favoriteProducts.map((product) {
            final isFavorite = favoriteIds.contains(product.id);

            return ProductCard(
              toggleFavorite: toggleFavorite,
              isFavorite: isFavorite,
              product: product,
            );
          }),
        ],
      ],
    );
  }
}
