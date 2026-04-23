import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';

class SettingsData {
  final bool parallaxEnabled;
  final bool batterySaverEnabled;
  final double parallaxSensitivity;
  final bool autoplayPreview;
  final bool showPremiumWallpapers;

  const SettingsData({
    required this.parallaxEnabled,
    required this.batterySaverEnabled,
    required this.parallaxSensitivity,
    required this.autoplayPreview,
    required this.showPremiumWallpapers,
  });

  SettingsData copyWith({
    bool? parallaxEnabled,
    bool? batterySaverEnabled,
    double? parallaxSensitivity,
    bool? autoplayPreview,
    bool? showPremiumWallpapers,
  }) {
    return SettingsData(
      parallaxEnabled: parallaxEnabled ?? this.parallaxEnabled,
      batterySaverEnabled: batterySaverEnabled ?? this.batterySaverEnabled,
      parallaxSensitivity: parallaxSensitivity ?? this.parallaxSensitivity,
      autoplayPreview: autoplayPreview ?? this.autoplayPreview,
      showPremiumWallpapers: showPremiumWallpapers ?? this.showPremiumWallpapers,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsData &&
          runtimeType == other.runtimeType &&
          parallaxEnabled == other.parallaxEnabled &&
          batterySaverEnabled == other.batterySaverEnabled &&
          parallaxSensitivity == other.parallaxSensitivity &&
          autoplayPreview == other.autoplayPreview &&
          showPremiumWallpapers == other.showPremiumWallpapers;

  @override
  int get hashCode =>
      parallaxEnabled.hashCode ^
      batterySaverEnabled.hashCode ^
      parallaxSensitivity.hashCode ^
      autoplayPreview.hashCode ^
      showPremiumWallpapers.hashCode;

  @override
  String toString() {
    return 'SettingsData('
        'parallaxEnabled: $parallaxEnabled, '
        'batterySaverEnabled: $batterySaverEnabled, '
        'parallaxSensitivity: $parallaxSensitivity, '
        'autoplayPreview: $autoplayPreview, '
        'showPremiumWallpapers: $showPremiumWallpapers)';
  }
}

class SettingsService {
  late final SharedPreferences _preferences;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _preferences = await SharedPreferences.getInstance();
    _initialized = true;
  }

  Future<SettingsData> loadSettings() async {
    await initialize();
    final parallaxEnabled =
        _preferences.getBool(AppConstants.preferenceParallaxEnabledKey) ?? true;
    final batterySaverEnabled =
        _preferences.getBool(AppConstants.preferenceBatterySaverKey) ?? false;
    final parallaxSensitivity =
        _preferences.getDouble(AppConstants.preferenceSensitivityKey) ??
            AppConstants.defaultParallaxSensitivity;
    final autoplayPreview =
        _preferences.getBool(AppConstants.preferenceAutoplayKey) ?? true;
    final showPremiumWallpapers =
        _preferences.getBool(AppConstants.preferenceShowPremiumKey) ?? true;

    return SettingsData(
      parallaxEnabled: parallaxEnabled,
      batterySaverEnabled: batterySaverEnabled,
      parallaxSensitivity: parallaxSensitivity,
      autoplayPreview: autoplayPreview,
      showPremiumWallpapers: showPremiumWallpapers,
    );
  }

  Future<void> setParallaxEnabled(bool value) async {
    await initialize();
    await _preferences.setBool(AppConstants.preferenceParallaxEnabledKey, value);
  }

  Future<void> setBatterySaverEnabled(bool value) async {
    await initialize();
    await _preferences.setBool(AppConstants.preferenceBatterySaverKey, value);
  }

  Future<void> setParallaxSensitivity(double value) async {
    await initialize();
    final clamped = value.clamp(
      AppConstants.minParallaxSensitivity,
      AppConstants.maxParallaxSensitivity,
    );
    await _preferences.setDouble(AppConstants.preferenceSensitivityKey, clamped);
  }

  Future<void> setAutoplayPreview(bool value) async {
    await initialize();
    await _preferences.setBool(AppConstants.preferenceAutoplayKey, value);
  }

  Future<void> setShowPremiumWallpapers(bool value) async {
    await initialize();
    await _preferences.setBool(AppConstants.preferenceShowPremiumKey, value);
  }

  Future<bool> getParallaxEnabled() async {
    final settings = await loadSettings();
    return settings.parallaxEnabled;
  }

  Future<bool> getBatterySaverEnabled() async {
    final settings = await loadSettings();
    return settings.batterySaverEnabled;
  }

  Future<double> getParallaxSensitivity() async {
    final settings = await loadSettings();
    return settings.parallaxSensitivity;
  }

  Future<bool> getAutoplayPreview() async {
    final settings = await loadSettings();
    return settings.autoplayPreview;
  }

  Future<bool> getShowPremiumWallpapers() async {
    final settings = await loadSettings();
    return settings.showPremiumWallpapers;
  }

  Future<void> resetToDefaults() async {
    await initialize();
    await _preferences.remove(AppConstants.preferenceParallaxEnabledKey);
    await _preferences.remove(AppConstants.preferenceBatterySaverKey);
    await _preferences.remove(AppConstants.preferenceSensitivityKey);
    await _preferences.remove(AppConstants.preferenceAutoplayKey);
    await _preferences.remove(AppConstants.preferenceShowPremiumKey);
  }
}
