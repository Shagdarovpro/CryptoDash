import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../core/graphql/graphql_client.dart';
import '../../data/models/coin_model.dart';
import 'dart:developer' as developer;

const topCoinsQuery = r'''
query {
  ethereum: markets(limit: 10, orderBy: {marketCapRank: asc}) {
    baseCurrency {
      name
      symbol
    }
    ticker {
      lastPrice
    }
  }
}
''';

final cryptoProvider = FutureProvider.autoDispose<List<CoinModel>>((ref) async {
  final client = ref.watch(graphQLClientProvider);
  final result = await client.query(QueryOptions(document: gql(topCoinsQuery)));

  if (result.hasException) {
    developer.log('GraphQL Error: ${result.exception}');
    throw Exception(result.exception.toString());
  }

  final data = result.data?['ethereum'] as List<dynamic>;
  return data.map((e) => CoinModel.fromGraphQL(e)).toList();
});
