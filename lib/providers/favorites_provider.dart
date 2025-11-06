import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/app_database.dart';
import '../../data/models/favorite_coin_model.dart';
import 'database_provider.dart';

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<FavoriteCoinModel>>((ref) {
  final db = ref.watch(databaseProvider);
  return FavoritesNotifier(db);
});

class FavoritesNotifier extends StateNotifier<List<FavoriteCoinModel>> {
  final AppDatabase db;
  FavoritesNotifier(this.db) : super([]) {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final favorites = await db.getAllFavorites();
    state = favorites
        .map((coin) => FavoriteCoinModel(
              id: coin.id,
              name: coin.name,
              symbol: coin.symbol,
              price: coin.price,
            ))
        .toList();
  }

  Future<void> toggleFavorite(FavoriteCoinModel coin) async {
    final exists = await db.isFavorite(coin.id);
    if (exists) {
      await db.removeFavorite(coin.id);
    } else {
      await db.addFavorite(FavoriteCoin(
        id: coin.id,
        name: coin.name,
        symbol: coin.symbol,
        price: coin.price,
      ));
    }
    await loadFavorites();
  }

  Future<void> removeFavorite(String symbol) async {
    final existing = state.firstWhere(
      (c) => c.symbol == symbol,
      orElse: () => FavoriteCoinModel(id: '', name: '', symbol: '', price: 0),
    );
    if (existing.id.isNotEmpty) {
      await db.removeFavorite(existing.id);
      await loadFavorites();
    }
  }

  bool isFavorite(String id) => state.any((c) => c.id == id);
}
