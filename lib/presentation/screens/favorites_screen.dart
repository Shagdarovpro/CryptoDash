import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cryptodash/providers/favorites_provider.dart';
import '../../data/models/favorite_coin_model.dart';


class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('⭐ Избранные монеты'),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(child: Text('Пока нет избранных монет'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, i) {
                final FavoriteCoinModel coin = favorites[i];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(coin.name),
                    subtitle: Text('${coin.price.toStringAsFixed(2)} USD'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        ref
                            .read(favoritesProvider.notifier)
                            .removeFavorite(coin.symbol);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
