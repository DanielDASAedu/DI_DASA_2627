import 'package:material_ui/material_ui.dart';
import 'package:practica_refactorizacion/theme/app_colors.dart';

abstract class AppTextStyles {
  static const TextStyle bannerTitle = TextStyle(
    fontSize: 23,
    height: 1.15,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle title = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle pageTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyTitle = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle favoriteTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );
  static const TextStyle bannerSubtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textSubtle,
  );
  static const TextStyle favoriteSubtitle = TextStyle(
    fontSize: 13,
    color: AppColors.textSecondary,
  );

  static const TextStyle totalProducts = TextStyle(
    fontSize: 12,
    color: AppColors.textMuted,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 12,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  static const TextStyle link = TextStyle(
    color: AppColors.backgroundPrimary,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle primaryButton = TextStyle(fontWeight: FontWeight.w600);
}
