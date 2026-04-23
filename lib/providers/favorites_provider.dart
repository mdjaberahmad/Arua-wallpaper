import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/favorites_service.dart';

final favoritesServiceProvider = Provider<FavoritesService>((ref) {
  return FavoritesService();
});

class FavoritesNotifier extends StateNotifier<AsyncValue<Set<String>>> {
  FavoritesNotifier(this._service) : super(const AsyncValue.loading()) {
    _loadFavorites();
  }

  final FavoritesService _service;

  Future<void> _loadFavorites() async {
    try {
      final favorites = await _service.loadFavorites();
      state = AsyncValue.data(favorites);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleFavorite(String wallpaperId) async {
    final current = state.value ?? <String>{};
    final isFavorited = current.contains(wallpaperId);

    if (isFavorited) {
      final updated = current.difference({wallpaperId});
      state = AsyncValue.data(updated);
      await _service.removeFavorite(wallpaperId);
    } else {
      final updated = {...current, wallpaperId};
      state = AsyncValue.data(updated);
      await _service.addFavorite(wallpaperId);
    }
  }

  Future<void> addFavorite(String wallpaperId) async {
    final current = state.value ?? <String>{};
    if (!current.contains(wallpaperId)) {
      final updated = {...current, wallpaperId};
      state = AsyncValue.data(updated);
      await _service.addFavorite(wallpaperId);
    }
  }

  Future<void> removeFavorite(String wallpaperId) async {
    final current = state.value ?? <String>{};
    if (current.contains(wallpaperId)) {
      final updated = current.difference({wallpaperId});
      state = AsyncValue.data(updated);
      await _service.removeFavorite(wallpaperId);
    }
  }

  Future<void> clearFavorites() async {
    state = const AsyncValue.data(<String>{});
    await _service.clearFavorites();
  }

  Future<void> reload() async {
    await _loadFavorites();
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, AsyncValue<Set<String>>>((ref) {
  return FavoritesNotifier(ref.read(favoritesServiceProvider));
});

final isFavoritedProvider =
    FutureProvider.family<bool, String>((ref, wallpaperId) async {
  final favorites = await ref.read(favoritesProvider.future);
  return favorites.contains(wallpaperId);
});

final favoritesCountProvider = FutureProvider<int>((ref) async {
  final service = ref.read(favoritesServiceProvider);
  return service.getFavoritesCount();
});
