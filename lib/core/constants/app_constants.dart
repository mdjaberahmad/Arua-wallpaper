class AppConstants {
  AppConstants._();

  // Method Channel
  static const String wallpaperChannel = 'com.aurawallpapers/wallpaper_channel';
  static const String wallpaperApplyMethod = 'applyWallpaper';
  static const String parallaxApplyMethod = 'applyParallax';
  static const String videoApplyMethod = 'applyVideo';

  // Preferences Keys
  static const String preferenceFavoritesKey = 'favorites_list';
  static const String preferenceParallaxEnabledKey = 'parallax_enabled';
  static const String preferenceSensitivityKey = 'parallax_sensitivity';
  static const String preferenceBatterySaverKey = 'battery_saver_enabled';
  static const String preferenceAutoplayKey = 'autoplay_preview';
  static const String preferenceShowPremiumKey = 'show_premium_wallpapers';
  static const String preferenceLastAppliedKey = 'last_applied_wallpaper';

  // Sensitivity Settings
  static const double defaultParallaxSensitivity = 0.50;
  static const double minParallaxSensitivity = 0.0;
  static const double maxParallaxSensitivity = 1.0;

  // Limits
  static const int maxFavorites = 100;
  static const int gridCrossAxisCountCompact = 2;
  static const int gridCrossAxisCountMedium = 3;

  // Sizing
  static const double wallpaperCardHeight = 280;
  static const double wallpaperCardBorderRadius = 12;
  static const double premiumBadgeSize = 40;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);

  // Video Settings
  static const bool videoLooping = true;
  static const bool videoMuted = true;

  // Debug
  static const bool enableDebugLogs = false;
}
