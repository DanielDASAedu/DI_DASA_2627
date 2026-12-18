import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';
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
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon:  Icon(icon),
      label:  Text(
        data,
        style: AppTextStyles.primaryButton ,
      ),
    );
  }
}
