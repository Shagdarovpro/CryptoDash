class CoinModel {
  final String id;
  final String name;
  final String symbol;
  final double price;

  CoinModel({
    required this.id,
    required this.name,
    required this.symbol,
    required this.price,
  });

  factory CoinModel.fromGraphQL(Map<String, dynamic> json) {
    final base = json['baseCurrency'];
    final ticker = json['ticker'];

    return CoinModel(
      id: base['symbol'],
      name: base['name'],
      symbol: base['symbol'],
      price: double.tryParse(ticker['lastPrice'].toString()) ?? 0,
    );
  }
}
