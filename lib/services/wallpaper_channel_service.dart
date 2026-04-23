import 'package:flutter/services.dart';
import '../core/constants/app_constants.dart';
import '../core/enums/wallpaper_type.dart';
import '../data/models/wallpaper_model.dart';

class WallpaperChannelService {
  static const MethodChannel _channel =
      MethodChannel(AppConstants.wallpaperChannel);

  static const String _wallpaperMethod = 'applyWallpaper';
  static const String _parallaxMethod = 'applyParallax';
  static const String _videoMethod = 'applyVideo';
  static const String _getSensitivityMethod = 'getParallaxSensitivity';
  static const String _setSensitivityMethod = 'setParallaxSensitivity';

  Future<bool> applyWallpaper(WallpaperModel wallpaper) async {
    try {
      if (wallpaper.type == WallpaperType.image) {
        return await _applyImageWallpaper(wallpaper);
      } else if (wallpaper.type == WallpaperType.parallax) {
        return await _applyParallaxWallpaper(wallpaper);
      } else if (wallpaper.type == WallpaperType.video) {
        return await _applyVideoWallpaper(wallpaper);
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> _applyImageWallpaper(WallpaperModel wallpaper) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        _wallpaperMethod,
        {
          'wallpaperId': wallpaper.id,
          'title': wallpaper.title,
          'assetPath': wallpaper.sourceAsset,
          'isPremium': wallpaper.isPremium,
        },
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> _applyParallaxWallpaper(WallpaperModel wallpaper) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        _parallaxMethod,
        {
          'wallpaperId': wallpaper.id,
          'title': wallpaper.title,
          'assetPath': wallpaper.sourceAsset,
          'isPremium': wallpaper.isPremium,
        },
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> _applyVideoWallpaper(WallpaperModel wallpaper) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        _videoMethod,
        {
          'wallpaperId': wallpaper.id,
          'title': wallpaper.title,
          'assetPath': wallpaper.sourceAsset,
          'isPremium': wallpaper.isPremium,
        },
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<double> getParallaxSensitivity() async {
    try {
      final result = await _channel.invokeMethod<double>(
        _getSensitivityMethod,
      );
      return result ?? AppConstants.defaultParallaxSensitivity;
    } on PlatformException {
      return AppConstants.defaultParallaxSensitivity;
    }
  }

  Future<bool> setParallaxSensitivity(double sensitivity) async {
    try {
      final clamped = sensitivity.clamp(
        AppConstants.minParallaxSensitivity,
        AppConstants.maxParallaxSensitivity,
      );
      final result = await _channel.invokeMethod<bool>(
        _setSensitivityMethod,
        {'sensitivity': clamped},
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  void addMethodCallHandler(
    Future<dynamic> Function(MethodCall call) handler,
  ) {
    _channel.setMethodCallHandler(handler);
  }
}
