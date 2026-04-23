import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/app_constants.dart';

class FavoritesService {
  late final SharedPreferences _preferences;
  Set<String> _favoritesCache = <String>{};
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _preferences = await SharedPreferences.getInstance();
    _favoritesCache = Set.from(
      _preferences.getStringList(AppConstants.preferenceFavoritesKey) ?? [],
    );
    _initialized = true;
  }

  Future<Set<String>> loadFavorites() async {
    await initialize();
    return Set.from(_favoritesCache);
  }

  Future<void> updateFavorites(Set<String> favorites) async {
    await initialize();
    if (favorites.length > AppConstants.maxFavorites) {
      final limited = favorites.toList().take(AppConstants.maxFavorites);
      _favoritesCache = Set.from(limited);
    } else {
      _favoritesCache = Set.from(favorites);
    }
    await _preferences.setStringList(
      AppConstants.preferenceFavoritesKey,
      _favoritesCache.toList(),
    );
  }

  Future<bool> isFavorite(String wallpaperId) async {
    await initialize();
    return _favoritesCache.contains(wallpaperId);
  }

  Future<void> addFavorite(String wallpaperId) async {
    await initialize();
    if (_favoritesCache.length < AppConstants.maxFavorites) {
      _favoritesCache.add(wallpaperId);
      await _preferences.setStringList(
        AppConstants.preferenceFavoritesKey,
        _favoritesCache.toList(),
      );
    }
  }

  Future<void> removeFavorite(String wallpaperId) async {
    await initialize();
    _favoritesCache.remove(wallpaperId);
    await _preferences.setStringList(
      AppConstants.preferenceFavoritesKey,
      _favoritesCache.toList(),
    );
  }

  Future<void> toggleFavorite(String wallpaperId) async {
    final isFav = await isFavorite(wallpaperId);
    if (isFav) {
      await removeFavorite(wallpaperId);
    } else {
      await addFavorite(wallpaperId);
    }
  }

  Future<void> clearFavorites() async {
    await initialize();
    _favoritesCache.clear();
    await _preferences.remove(AppConstants.preferenceFavoritesKey);
  }

  Future<int> getFavoritesCount() async {
    await initialize();
    return _favoritesCache.length;
  }
}
