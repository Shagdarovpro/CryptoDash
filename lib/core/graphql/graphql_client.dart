import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final graphQLClientProvider = Provider<GraphQLClient>((ref) {
  final link = HttpLink('https://api.blocktap.io/graphql'); // пример GraphQL API
  return GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
});
