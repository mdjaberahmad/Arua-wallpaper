enum WallpaperType {
  image,
  video,
  parallax,
}

extension WallpaperTypeExtensions on WallpaperType {
  String get displayName {
    switch (this) {
      case WallpaperType.image:
        return 'Image';
      case WallpaperType.video:
        return 'Video';
      case WallpaperType.parallax:
        return 'Parallax';
    }
  }
}
