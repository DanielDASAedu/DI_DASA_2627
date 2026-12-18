import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/theme/app_dimensions.dart';
import 'package:practica_refactorizacion/theme/app_text_styles.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const SectionTitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(title, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.xxs),
        Text(subtitle, style: AppTextStyles.subtitle),
      ],
    );
  }
}
