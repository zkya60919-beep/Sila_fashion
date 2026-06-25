import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppDecorations {
  static BoxDecoration get primaryGradient => const BoxDecoration(
        gradient: AppColors.primaryGradient,
      );

  static BoxDecoration get secondaryGradient => const BoxDecoration(
        gradient: AppColors.secondaryGradient,
      );

  static BoxDecoration cardDecoration({Color? color}) => BoxDecoration(
        color: color ?? AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      );

  static BoxDecoration get inputDecoration => BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration buttonDecoration({
    required Color color,
    double borderRadius = 12,
  }) =>
      BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      );

  static BoxDecoration get outlinedDecoration => BoxDecoration(
        border: Border.all(color: AppColors.greyMedium),
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration circleDecoration({
    required Color color,
    double radius = 24,
  }) =>
      BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      );

  static BoxDecoration get shimmerDecoration => BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(12),
      );

  static BoxDecoration badgeDecoration({required Color color}) => BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
      );

  static BoxDecoration get productCardDecoration => BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      );

  static BoxDecoration get bottomNavDecoration => BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      );

  static BoxDecoration get dividerDecoration => BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.greyMedium.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
      );

  static BoxDecoration gradientOverlay({
    required LinearGradient gradient,
  }) =>
      BoxDecoration(
        gradient: gradient,
      );
}
