import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    primaryColor: AppColors.goldAccent,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.goldAccent,
      onPrimary: AppColors.premiumBadgeText,
      secondary: AppColors.videoIndicator,
      onSecondary: AppColors.darkBackground,
      tertiary: AppColors.parallaxIndicator,
      onTertiary: Colors.white,
      surface: AppColors.darkCardBackground,
      onSurface: AppColors.textPrimary,
      surfaceContainerHighest: AppColors.darkBackgroundSecondary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      titleTextStyle: AppTextStyles.headlineMedium,
      centerTitle: false,
    ),
    cardTheme: CardTheme(
      color: AppColors.darkCardBackground,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.borderColor, width: 0.5),
      ),
      clipBehavior: Clip.antiAlias,
    ),
    textTheme: AppTextStyles.textTheme,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.goldAccent,
        foregroundColor: AppColors.premiumBadgeText,
        disabledBackgroundColor: AppColors.textTertiary,
        disabledForegroundColor: AppColors.textHint,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        elevation: 0,
        textStyle: AppTextStyles.buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.goldAccent,
        side: const BorderSide(color: AppColors.goldAccent, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        textStyle: AppTextStyles.buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.goldAccent,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        textStyle: AppTextStyles.titleSmall,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.textPrimary,
      size: 24,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkCardBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderColor, width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.borderColor, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.goldAccent, width: 1.5),
      ),
      hintStyle: AppTextStyles.bodySmall,
      labelStyle: AppTextStyles.bodyMedium,
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    ),
    dividerColor: AppColors.dividerColor,
    dividerTheme: const DividerThemeData(
      color: AppColors.dividerColor,
      thickness: 0.5,
      space: 16,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.darkCardBackground,
      side: const BorderSide(color: AppColors.borderColor, width: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      labelStyle: AppTextStyles.bodySmall,
      selectedColor: AppColors.goldAccent,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      secondaryLabelStyle: AppTextStyles.bodySmall.copyWith(
        color: AppColors.premiumBadgeText,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.darkCardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      elevation: 8,
    ),
    dialogTheme: DialogTheme(
      backgroundColor: AppColors.darkCardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      titleTextStyle: AppTextStyles.titleLarge,
      contentTextStyle: AppTextStyles.bodyMedium,
    ),
  );

  static final ThemeData lightTheme = darkTheme;
}
