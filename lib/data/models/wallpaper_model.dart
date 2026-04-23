import '../../core/enums/wallpaper_category.dart';
import '../../core/enums/wallpaper_type.dart';

class WallpaperModel {
  final String id;
  final String title;
  final WallpaperCategory category;
  final WallpaperType type;
  final String thumbnailAsset;
  final String sourceAsset;
  final bool isPremium;
  final List<String> tags;
  final bool isPopular;
  final bool isExclusive;
  final bool isFootball;

  const WallpaperModel({
    required this.id,
    required this.title,
    required this.category,
    required this.type,
    required this.thumbnailAsset,
    required this.sourceAsset,
    this.isPremium = false,
    this.tags = const [],
    this.isPopular = false,
    this.isExclusive = false,
    this.isFootball = false,
  });

  bool get isVideo => type == WallpaperType.video;
  bool get isParallax => type == WallpaperType.parallax;
  bool get isImage => type == WallpaperType.image;
  bool get isLiveWallpaper => isVideo || isParallax;

  WallpaperModel copyWith({
    String? id,
    String? title,
    WallpaperCategory? category,
    WallpaperType? type,
    String? thumbnailAsset,
    String? sourceAsset,
    bool? isPremium,
    List<String>? tags,
    bool? isPopular,
    bool? isExclusive,
    bool? isFootball,
  }) {
    return WallpaperModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      type: type ?? this.type,
      thumbnailAsset: thumbnailAsset ?? this.thumbnailAsset,
      sourceAsset: sourceAsset ?? this.sourceAsset,
      isPremium: isPremium ?? this.isPremium,
      tags: tags ?? this.tags,
      isPopular: isPopular ?? this.isPopular,
      isExclusive: isExclusive ?? this.isExclusive,
      isFootball: isFootball ?? this.isFootball,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WallpaperModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'WallpaperModel('
        'id: $id, '
        'title: $title, '
        'category: $category, '
        'type: $type, '
        'isPremium: $isPremium, '
        'isPopular: $isPopular)';
  }
}
