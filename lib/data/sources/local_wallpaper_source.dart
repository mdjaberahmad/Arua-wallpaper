import '../../core/constants/asset_paths.dart';
import '../../core/enums/wallpaper_category.dart';
import '../../core/enums/wallpaper_type.dart';
import '../models/wallpaper_model.dart';

class LocalWallpaperSource {
  LocalWallpaperSource._();

  static final List<WallpaperModel> wallpapers = [
    // Home Category - Static Images
    WallpaperModel(
      id: 'home_1',
      title: 'Midnight Blue',
      category: WallpaperCategory.home,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb1,
      sourceAsset: AssetPaths.animeThumb1,
      isPremium: false,
      isPopular: true,
      tags: ['dark', 'minimal', 'modern'],
    ),
    WallpaperModel(
      id: 'home_2',
      title: 'Neon Lights',
      category: WallpaperCategory.home,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb2,
      sourceAsset: AssetPaths.animeThumb2,
      isPremium: true,
      isPopular: true,
      tags: ['neon', 'dark', 'premium'],
    ),
    WallpaperModel(
      id: 'home_3',
      title: 'Digital Canvas',
      category: WallpaperCategory.home,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb3,
      sourceAsset: AssetPaths.animeThumb3,
      isPremium: false,
      isPopular: false,
      tags: ['abstract', 'art', 'digital'],
    ),

    // Exclusive Category
    WallpaperModel(
      id: 'exclusive_1',
      title: 'Aurora Dream',
      category: WallpaperCategory.exclusive,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb1,
      sourceAsset: AssetPaths.gamingThumb1,
      isPremium: true,
      isExclusive: true,
      isPopular: true,
      tags: ['exclusive', 'premium', 'art'],
    ),
    WallpaperModel(
      id: 'exclusive_2',
      title: 'Cosmic Journey',
      category: WallpaperCategory.exclusive,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb2,
      sourceAsset: AssetPaths.gamingThumb2,
      isPremium: true,
      isExclusive: true,
      tags: ['exclusive', 'space', 'cosmic'],
    ),

    // Parallax Category
    WallpaperModel(
      id: 'parallax_1',
      title: 'Motion Waves',
      category: WallpaperCategory.parallax,
      type: WallpaperType.parallax,
      thumbnailAsset: AssetPaths.gamingThumb3,
      sourceAsset: AssetPaths.gamingThumb3,
      isPremium: false,
      isPopular: true,
      tags: ['parallax', 'motion', 'interactive'],
    ),
    WallpaperModel(
      id: 'parallax_2',
      title: 'Floating Objects',
      category: WallpaperCategory.parallax,
      type: WallpaperType.parallax,
      thumbnailAsset: AssetPaths.animeThumb1,
      sourceAsset: AssetPaths.animeThumb1,
      isPremium: true,
      tags: ['parallax', 'motion', 'premium'],
    ),

    // Video Category
    WallpaperModel(
      id: 'video_1',
      title: 'Ocean Waves',
      category: WallpaperCategory.video,
      type: WallpaperType.video,
      thumbnailAsset: AssetPaths.footballThumb1,
      sourceAsset: AssetPaths.footballVideo1,
      isPremium: false,
      isPopular: true,
      tags: ['video', 'nature', 'calm'],
    ),
    WallpaperModel(
      id: 'video_2',
      title: 'City Lights',
      category: WallpaperCategory.video,
      type: WallpaperType.video,
      thumbnailAsset: AssetPaths.footballThumb2,
      sourceAsset: AssetPaths.footballVideo2,
      isPremium: true,
      tags: ['video', 'urban', 'premium'],
    ),

    // AI Art Category
    WallpaperModel(
      id: 'ai_1',
      title: 'AI Dreams',
      category: WallpaperCategory.aiArt,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb2,
      sourceAsset: AssetPaths.animeThumb2,
      isPremium: true,
      isPopular: true,
      tags: ['ai', 'art', 'generated', 'premium'],
    ),
    WallpaperModel(
      id: 'ai_2',
      title: 'Neural Canvas',
      category: WallpaperCategory.aiArt,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb3,
      sourceAsset: AssetPaths.animeThumb3,
      isPremium: true,
      tags: ['ai', 'abstract', 'premium'],
    ),

    // Football Category
    WallpaperModel(
      id: 'football_1',
      title: 'Goal Celebration',
      category: WallpaperCategory.football,
      type: WallpaperType.video,
      thumbnailAsset: AssetPaths.footballThumb1,
      sourceAsset: AssetPaths.footballVideo1,
      isPremium: false,
      isFootball: true,
      isPopular: true,
      tags: ['football', 'sports', 'video', 'live'],
    ),
    WallpaperModel(
      id: 'football_2',
      title: 'Epic Match',
      category: WallpaperCategory.football,
      type: WallpaperType.video,
      thumbnailAsset: AssetPaths.footballThumb2,
      sourceAsset: AssetPaths.footballVideo2,
      isPremium: true,
      isFootball: true,
      tags: ['football', 'sports', 'video', 'premium'],
    ),
    WallpaperModel(
      id: 'football_3',
      title: 'Player Portrait',
      category: WallpaperCategory.football,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.footballThumb3,
      sourceAsset: AssetPaths.footballThumb3,
      isPremium: false,
      isFootball: true,
      tags: ['football', 'sports', 'portrait'],
    ),

    // Dark Category
    WallpaperModel(
      id: 'dark_1',
      title: 'Shadow Realm',
      category: WallpaperCategory.dark,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb1,
      sourceAsset: AssetPaths.gamingThumb1,
      isPremium: false,
      isPopular: true,
      tags: ['dark', 'moody', 'minimal'],
    ),
    WallpaperModel(
      id: 'dark_2',
      title: 'Obsidian',
      category: WallpaperCategory.dark,
      type: WallpaperType.parallax,
      thumbnailAsset: AssetPaths.gamingThumb2,
      sourceAsset: AssetPaths.gamingThumb2,
      isPremium: true,
      tags: ['dark', 'parallax', 'premium'],
    ),

    // Anime Category
    WallpaperModel(
      id: 'anime_1',
      title: 'Sakura Dreams',
      category: WallpaperCategory.anime,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb1,
      sourceAsset: AssetPaths.animeThumb1,
      isPremium: false,
      isPopular: true,
      tags: ['anime', 'art', 'japanese'],
    ),
    WallpaperModel(
      id: 'anime_2',
      title: 'Neon Genesis',
      category: WallpaperCategory.anime,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.animeThumb2,
      sourceAsset: AssetPaths.animeThumb2,
      isPremium: true,
      tags: ['anime', 'neon', 'premium'],
    ),

    // Gaming Category
    WallpaperModel(
      id: 'gaming_1',
      title: 'Battle Zone',
      category: WallpaperCategory.gaming,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb1,
      sourceAsset: AssetPaths.gamingThumb1,
      isPremium: false,
      isPopular: true,
      tags: ['gaming', 'action', 'esports'],
    ),
    WallpaperModel(
      id: 'gaming_2',
      title: 'Cyber Attack',
      category: WallpaperCategory.gaming,
      type: WallpaperType.video,
      thumbnailAsset: AssetPaths.gamingThumb2,
      sourceAsset: AssetPaths.footballVideo1,
      isPremium: true,
      tags: ['gaming', 'video', 'premium'],
    ),

    // Nature Category
    WallpaperModel(
      id: 'nature_1',
      title: 'Mountain Peak',
      category: WallpaperCategory.nature,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb3,
      sourceAsset: AssetPaths.gamingThumb3,
      isPremium: false,
      tags: ['nature', 'landscape', 'outdoor'],
    ),

    // Abstract Category
    WallpaperModel(
      id: 'abstract_1',
      title: 'Geometric Harmony',
      category: WallpaperCategory.abstract,
      type: WallpaperType.image,
      thumbnailAsset: AssetPaths.gamingThumb1,
      sourceAsset: AssetPaths.gamingThumb1,
      isPremium: false,
      tags: ['abstract', 'geometric', 'modern'],
    ),
  ];

  static List<WallpaperModel> getAll() => List.from(wallpapers);

  static List<WallpaperModel> getByCategory(WallpaperCategory category) {
    return wallpapers.where((w) => w.category == category).toList();
  }

  static List<WallpaperModel> getPopular() {
    return wallpapers.where((w) => w.isPopular).toList();
  }

  static List<WallpaperModel> getPremium() {
    return wallpapers.where((w) => w.isPremium).toList();
  }

  static List<WallpaperModel> getVideoWallpapers() {
    return wallpapers.where((w) => w.isVideo).toList();
  }

  static List<WallpaperModel> getParallaxWallpapers() {
    return wallpapers.where((w) => w.isParallax).toList();
  }

  static List<WallpaperModel> getFootballWallpapers() {
    return wallpapers.where((w) => w.isFootball).toList();
  }

  static WallpaperModel? getById(String id) {
    try {
      return wallpapers.firstWhere((w) => w.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<WallpaperModel> searchByTitle(String query) {
    final lowerQuery = query.toLowerCase();
    return wallpapers
        .where((w) => w.title.toLowerCase().contains(lowerQuery))
        .toList();
  }

  static List<WallpaperModel> getByTags(List<String> tags) {
    return wallpapers
        .where((w) => tags.any((tag) => w.tags.contains(tag)))
        .toList();
  }
}
