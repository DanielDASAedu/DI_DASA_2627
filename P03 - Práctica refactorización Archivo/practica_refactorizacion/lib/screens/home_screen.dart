import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/models/product.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';
import 'package:practica_refactorizacion/theme/app_dimensions.dart';
import 'package:practica_refactorizacion/theme/app_text_styles.dart';
import 'package:practica_refactorizacion/widgets/primary_button.dart';
import 'package:practica_refactorizacion/widgets/product_card.dart';
import 'package:practica_refactorizacion/widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products;
  final VoidCallback? updateScreen;
  final Function toggleFavorite;

  final Set<int> favoriteIds;
  const HomeScreen({
    super.key,
    required this.products,
    required this.updateScreen,
    required this.favoriteIds,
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
          title: "Hola, bienvenido",
          subtitle: "Descubre productos para tu día a día.",
        ),
        const SizedBox(height: AppSpacing.xl),

        // Banner principal.
        Container(
          padding: const EdgeInsets.all(AppSpacing.bannerPadding),
          decoration: BoxDecoration(
            color:  AppColors.indicatorColor,
            borderRadius: BorderRadius.circular(AppRadius.bannerBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'La tecnología que\nva contigo',
                style: AppTextStyles.bannerTitle
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Encuentra tus próximos productos favoritos.',
                style: AppTextStyles.bannerSubtitle,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                updateScreen: updateScreen,
                data: "Explorar catálogo",
                icon: Icons.storefront_outlined,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.x3l),

        // Encabezado de sección.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Productos destacados',
              style: AppTextStyles.bodyTitle
            ),
            TextButton(
              onPressed: updateScreen,
              child: const Text(
                'Ver todos',
                style: AppTextStyles.link
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),

        // Tarjetas de productos destacados.
        ...products.take(2).map((product) {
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
