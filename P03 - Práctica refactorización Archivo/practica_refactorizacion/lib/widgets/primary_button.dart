import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';
import 'package:practica_refactorizacion/theme/app_dimensions.dart';
import 'package:practica_refactorizacion/theme/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback? updateScreen;
  final IconData icon;
  final String data;
  const PrimaryButton({
    super.key,
    required this.updateScreen,
    required this.icon,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: updateScreen,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.backgroundPrimary,
        foregroundColor: AppColors.surface,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.horizontalPrimaryButtonPadding, vertical: AppSpacing.verticalPrimaryButtonPadding),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.primaryButton)),
      ),
      icon:  Icon(icon),
      label:  Text(
        data,
        style: AppTextStyles.primaryButton ,
      ),
    );
  }
}
