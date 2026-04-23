import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Background
  static const Color darkBackground = Color(0xFF0a0e27);
  static const Color darkBackgroundSecondary = Color(0xFF131829);
  static const Color darkCardBackground = Color(0xFF1a1f3a);

  // Accent Colors
  static const Color goldAccent = Color(0xFFD4AF37);
  static const Color goldAccentLight = Color(0xFFE6C547);
  static const Color goldAccentDark = Color(0xFFC9A227);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textTertiary = Color(0xFF808080);
  static const Color textHint = Color(0xFF606060);

  // Border & Divider
  static const Color borderColor = Color(0xFF2a2f47);
  static const Color dividerColor = Color(0xFF1f2335);

  // Status Colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color errorRed = Color(0xFFE74C3C);
  static const Color warningOrange = Color(0xFFF39C12);
  static const Color infoBlue = Color(0xFF3498DB);

  // Premium Badge
  static const Color premiumBadgeBackground = Color(0xFFD4AF37);
  static const Color premiumBadgeText = Color(0xFF0a0e27);

  // Premium Gradient
  static const List<Color> premiumGradient = [
    Color(0xFFD4AF37),
    Color(0xFFE6C547),
  ];

  // Parallax Indicator
  static const Color parallaxIndicator = Color(0xFF7D7DFF);

  // Video Indicator
  static const Color videoIndicator = Color(0xFF00E5FF);

  // Semi-transparent overlays
  static const Color overlayDark = Color(0x99000000);
  static const Color overlayLight = Color(0x33FFFFFF);

  // Gradient backgrounds
  static const LinearGradient darkGradientBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0a0e27),
      Color(0xFF131829),
    ],
  );

  static const LinearGradient premiumCardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1f1f3f),
      Color(0xFF0a0e27),
    ],
  );

  static const LinearGradient tabUnderlineGradient = LinearGradient(
    colors: [
      Color(0xFFD4AF37),
      Color(0xFFE6C547),
    ],
  );
}
