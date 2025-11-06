import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cryptodash/providers/crypto_provider.dart';
import 'package:cryptodash/providers/favorites_provider.dart';
import '../../data/models/favorite_coin_model.dart';
import 'favorites_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCoins = ref.watch(cryptoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('📊 Cryptodash'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.star_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
      body: asyncCoins.when(
        data: (coins) => ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: coins.length,
          itemBuilder: (context, i) {
            final coin = coins[i];
            final isFav = ref.watch(favoritesProvider
                .select((favs) => favs.any((c) => c.id == coin.id)));

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(coin.name),
                subtitle: Text('${coin.price.toStringAsFixed(2)} USD'),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.star : Icons.star_border,
                    color: isFav ? Colors.amber : Colors.grey,
                  ),
                  onPressed: () {
                    ref.read(favoritesProvider.notifier).toggleFavorite(
                          FavoriteCoinModel(
                            id: coin.id,
                            name: coin.name,
                            symbol: coin.symbol,
                            price: coin.price,
                          ),
                        );
                  },
                ),
              ),
            );
          },
        ),
        error: (err, _) => Center(child: Text('Ошибка: $err')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
