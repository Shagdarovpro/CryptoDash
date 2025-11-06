import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cryptodash/providers/crypto_provider.dart';


class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coinsAsync = ref.watch(cryptoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CryptoDash'),
        centerTitle: true,
      ),
      body: coinsAsync.when(
        data: (coins) => ListView.builder(
          itemCount: coins.length,
          itemBuilder: (context, index) {
            final coin = coins[index];
            return ListTile(
              leading: Image.network(coin.imageUrl, width: 40, height: 40),
              title: Text(coin.name),
              subtitle: Text(coin.symbol.toUpperCase()),
              trailing: Text('\$${coin.priceUsd.toStringAsFixed(2)}'),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Ошибка: $err')),
      ),
    );
  }
}
