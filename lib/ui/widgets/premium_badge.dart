import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class PremiumBadge extends StatelessWidget {
  final bool isPremium;
  final double size;
  final EdgeInsets padding;

  const PremiumBadge({
    super.key,
    this.isPremium = true,
    this.size = 32,
    this.padding = const EdgeInsets.all(6),
  });

  @override
  Widget build(BuildContext context) {
    if (!isPremium) {
      return const SizedBox.shrink();
    }

    return Container(
      width: size,
      height: size,
      padding: padding,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.premiumGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.goldAccent.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.star,
          color: AppColors.premiumBadgeText,
          size: size * 0.5,
        ),
      ),
    );
  }
}

class PremiumBadgeLabel extends StatelessWidget {
  final bool isPremium;

  const PremiumBadgeLabel({
    super.key,
    this.isPremium = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isPremium) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.premiumGradient,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.goldAccent.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        'PREMIUM',
        style: AppTextStyles.premiumBadge,
      ),
    );
  }
}
