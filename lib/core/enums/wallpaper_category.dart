enum WallpaperCategory {
  home,
  exclusive,
  parallax,
  video,
  aiArt,
  football,
  dark,
  anime,
  gaming,
  nature,
  abstract,
}

extension WallpaperCategoryExtensions on WallpaperCategory {
  String get displayName {
    switch (this) {
      case WallpaperCategory.home:
        return 'HOME';
      case WallpaperCategory.exclusive:
        return 'EXCLUSIVE';
      case WallpaperCategory.parallax:
        return 'PARALLAX';
      case WallpaperCategory.video:
        return 'VIDEO';
      case WallpaperCategory.aiArt:
        return 'AI ART';
      case WallpaperCategory.football:
        return 'Football';
      case WallpaperCategory.dark:
        return 'Dark';
      case WallpaperCategory.anime:
        return 'Anime';
      case WallpaperCategory.gaming:
        return 'Gaming';
      case WallpaperCategory.nature:
        return 'Nature';
      case WallpaperCategory.abstract:
        return 'Abstract';
    }
  }

  bool get isMainTab {
    return [
      WallpaperCategory.home,
      WallpaperCategory.exclusive,
      WallpaperCategory.parallax,
      WallpaperCategory.video,
      WallpaperCategory.aiArt,
    ].contains(this);
  }
}
