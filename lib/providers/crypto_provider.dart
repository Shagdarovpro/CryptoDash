import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

// Модель для криптовалюты
class Coin {
  final String id;
  final String name;
  final String symbol;
  final double priceUsd;
  final String imageUrl;

  Coin({
    required this.id,
    required this.name,
    required this.symbol,
    required this.priceUsd,
    required this.imageUrl,
  });

  factory Coin.fromJson(Map<String, dynamic> json) {
    return Coin(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      priceUsd: (json['current_price'] as num).toDouble(),
      imageUrl: json['image'],
    );
  }
}

// Провайдер списка монет
final cryptoProvider = FutureProvider<List<Coin>>((ref) async {
  final url = Uri.parse(
    'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=10&page=1',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    return data.map((coin) => Coin.fromJson(coin)).toList();
  } else {
    throw Exception('Failed to load coins');
  }
});
