import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/enums/wallpaper_category.dart';
import '../data/models/wallpaper_model.dart';
import '../data/repositories/wallpaper_repository.dart';
import '../services/wallpaper_channel_service.dart';

final wallpaperRepositoryProvider = Provider<WallpaperRepository>((ref) {
  return WallpaperRepository();
});

final wallpaperChannelServiceProvider = Provider<WallpaperChannelService>((ref) {
  return WallpaperChannelService();
});

final wallpaperListProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getAll();
});

final wallpaperByIdProvider =
    Provider.family<WallpaperModel?, String>((ref, wallpaperId) {
  return ref.read(wallpaperRepositoryProvider).getById(wallpaperId);
});

final wallpaperSearchProvider =
    Provider.family<List<WallpaperModel>, String>((ref, query) {
  if (query.isEmpty) {
    return ref.read(wallpaperListProvider);
  }
  return ref.read(wallpaperRepositoryProvider).search(query);
});

final wallpaperByCategoryProvider = Provider.family<List<WallpaperModel>,
    WallpaperCategory>((ref, category) {
  return ref.read(wallpaperRepositoryProvider).getByCategory(category);
});

final popularWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getPopular();
});

final premiumWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getPremium();
});

final videoWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getVideoWallpapers();
});

final parallaxWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getParallaxWallpapers();
});

final footballWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getFootballWallpapers();
});

final featuredWallpapersProvider = Provider<List<WallpaperModel>>((ref) {
  return ref.read(wallpaperRepositoryProvider).getFeatured();
});

final wallpaperCountProvider = Provider<int>((ref) {
  return ref.read(wallpaperListProvider).length;
});

final videoWallpaperCountProvider = Provider<int>((ref) {
  return ref.read(videoWallpapersProvider).length;
});

final parallaxWallpaperCountProvider = Provider<int>((ref) {
  return ref.read(parallaxWallpapersProvider).length;
});

final applyWallpaperProvider =
    StateNotifierProvider<ApplyWallpaperNotifier, AsyncValue<bool>>((ref) {
  return ApplyWallpaperNotifier(ref.read(wallpaperChannelServiceProvider));
});

class ApplyWallpaperNotifier extends StateNotifier<AsyncValue<bool>> {
  ApplyWallpaperNotifier(this._channelService)
      : super(const AsyncValue.data(false));

  final WallpaperChannelService _channelService;

  Future<void> apply(WallpaperModel wallpaper) async {
    state = const AsyncValue.loading();
    try {
      final result = await _channelService.applyWallpaper(wallpaper);
      state = AsyncValue.data(result);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void reset() {
    state = const AsyncValue.data(false);
  }
}
