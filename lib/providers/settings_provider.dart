import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/settings_service.dart';

final settingsServiceProvider = Provider<SettingsService>((ref) {
  return SettingsService();
});

class SettingsNotifier extends StateNotifier<AsyncValue<SettingsData>> {
  SettingsNotifier(this._service) : super(const AsyncValue.loading()) {
    _loadSettings();
  }

  final SettingsService _service;

  Future<void> _loadSettings() async {
    try {
      final settings = await _service.loadSettings();
      state = AsyncValue.data(settings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> setParallaxEnabled(bool value) async {
    final current = state.value ?? const SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(current.copyWith(parallaxEnabled: value));
    await _service.setParallaxEnabled(value);
  }

  Future<void> setBatterySaverEnabled(bool value) async {
    final current = state.value ?? const SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(current.copyWith(batterySaverEnabled: value));
    await _service.setBatterySaverEnabled(value);
  }

  Future<void> setParallaxSensitivity(double value) async {
    final current = state.value ?? const SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(current.copyWith(parallaxSensitivity: value));
    await _service.setParallaxSensitivity(value);
  }

  Future<void> setAutoplayPreview(bool value) async {
    final current = state.value ?? const SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(current.copyWith(autoplayPreview: value));
    await _service.setAutoplayPreview(value);
  }

  Future<void> setShowPremiumWallpapers(bool value) async {
    final current = state.value ?? const SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(current.copyWith(showPremiumWallpapers: value));
    await _service.setShowPremiumWallpapers(value);
  }

  Future<void> resetToDefaults() async {
    const defaults = SettingsData(
      parallaxEnabled: true,
      batterySaverEnabled: false,
      parallaxSensitivity: 0.5,
      autoplayPreview: true,
      showPremiumWallpapers: true,
    );
    state = AsyncValue.data(defaults);
    await _service.resetToDefaults();
  }

  Future<void> reload() async {
    await _loadSettings();
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<SettingsData>>((ref) {
  return SettingsNotifier(ref.read(settingsServiceProvider));
});

final parallaxEnabledProvider = FutureProvider<bool>((ref) async {
  final service = ref.read(settingsServiceProvider);
  return service.getParallaxEnabled();
});

final batterySaverProvider = FutureProvider<bool>((ref) async {
  final service = ref.read(settingsServiceProvider);
  return service.getBatterySaverEnabled();
});

final parallaxSensitivityProvider = FutureProvider<double>((ref) async {
  final service = ref.read(settingsServiceProvider);
  return service.getParallaxSensitivity();
});

final autoplayPreviewProvider = FutureProvider<bool>((ref) async {
  final service = ref.read(settingsServiceProvider);
  return service.getAutoplayPreview();
});

final showPremiumWallpapersProvider = FutureProvider<bool>((ref) async {
  final service = ref.read(settingsServiceProvider);
  return service.getShowPremiumWallpapers();
});
