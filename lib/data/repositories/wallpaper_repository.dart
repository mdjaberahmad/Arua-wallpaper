import '../../core/enums/wallpaper_category.dart';
import '../models/wallpaper_model.dart';
import '../sources/local_wallpaper_source.dart';

class WallpaperRepository {
  WallpaperRepository();

  List<WallpaperModel> getAll() {
    return LocalWallpaperSource.getAll();
  }

  WallpaperModel? getById(String id) {
    return LocalWallpaperSource.getById(id);
  }

  List<WallpaperModel> getByCategory(WallpaperCategory category) {
    return LocalWallpaperSource.getByCategory(category);
  }

  List<WallpaperModel> getPopular() {
    return LocalWallpaperSource.getPopular();
  }

  List<WallpaperModel> getPremium() {
    return LocalWallpaperSource.getPremium();
  }

  List<WallpaperModel> getVideoWallpapers() {
    return LocalWallpaperSource.getVideoWallpapers();
  }

  List<WallpaperModel> getParallaxWallpapers() {
    return LocalWallpaperSource.getParallaxWallpapers();
  }

  List<WallpaperModel> getFootballWallpapers() {
    return LocalWallpaperSource.getFootballWallpapers();
  }

  List<WallpaperModel> search(String query) {
    return LocalWallpaperSource.searchByTitle(query);
  }

  List<WallpaperModel> getByTags(List<String> tags) {
    return LocalWallpaperSource.getByTags(tags);
  }

  List<WallpaperModel> getFeatured() {
    final popular = getPopular();
    final exclusive = getByCategory(WallpaperCategory.exclusive);
    return [
      ...exclusive.take(2),
      ...popular.where((w) => !exclusive.contains(w)).take(4),
    ].take(6).toList();
  }

  List<WallpaperModel> getMainTabWallpapers(WallpaperCategory tab) {
    if (tab == WallpaperCategory.home) {
      return getPopular();
    } else if (tab == WallpaperCategory.exclusive) {
      return getByCategory(WallpaperCategory.exclusive);
    } else if (tab == WallpaperCategory.parallax) {
      return getParallaxWallpapers();
    } else if (tab == WallpaperCategory.video) {
      return getVideoWallpapers();
    } else if (tab == WallpaperCategory.aiArt) {
      return getByCategory(WallpaperCategory.aiArt);
    }
    return [];
  }
}
