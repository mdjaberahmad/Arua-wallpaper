import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../core/enums/wallpaper_category.dart';

class CategoryChip extends StatelessWidget {
  final WallpaperCategory category;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isMainTab;

  const CategoryChip({
    super.key,
    required this.category,
    required this.onTap,
    this.isSelected = false,
    this.isMainTab = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isMainTab) {
      return GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Text(
                category.displayName,
                style: isSelected
                    ? AppTextStyles.tabLabel
                    : AppTextStyles.tabLabelInactive,
              ),
            ),
            if (isSelected)
              Container(
                height: 2,
                width: 30,
                decoration: BoxDecoration(
                  gradient: AppColors.tabUnderlineGradient,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.goldAccent : AppColors.darkCardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.borderColor,
            width: 0.5,
          ),
        ),
        child: Text(
          category.displayName,
          style: AppTextStyles.bodySmall.copyWith(
            color: isSelected ? AppColors.premiumBadgeText : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
