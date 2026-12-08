import 'package:flutter/material.dart';
import 'package:graphql/client.dart';
import 'package:flutter/services.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/env.dart';
import 'package:lumoral_mobile_app/utils/url.dart';

GraphQLClient getFinnishShopifyGraphQLClient() {
  final Link link = HttpLink(
    // @TODO: we can pipe all shopify requests to the shopify app /app/graphql
    "${Env.adminUrl}/app/graphql?shop=${shopUrl(Env.fiShopifyStore)}",
    defaultHeaders: {'x-shopify-access-token': Env.adminAccessToken, 'Content-Type': 'application/json'},
  );

  return GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
}

GraphQLClient getSwedishShopifyGraphQLClient() {
  final Link link = HttpLink(
    // @TODO: we can pipe all shopify requests to the shopify app /app/graphql
    "${Env.adminUrl}/app/graphql?shop=${shopUrl(Env.seShopifyStore)}",
    defaultHeaders: {'x-shopify-access-token': Env.adminAccessToken, 'Content-Type': 'application/json'},
  );

  return GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
}

// @TODO remove not needed
Future<String> loadGraphQLQuery(String path) async {
  return await rootBundle.loadString(path);
}

final GraphQLClient finnishShopifyGQLClient = getFinnishShopifyGraphQLClient();
final GraphQLClient swedishShopifyGQLClient = getSwedishShopifyGraphQLClient();

ValueNotifier<GraphQLClient>? adminClient = ValueNotifier(finnishShopifyGQLClient);

updateAdminClient(countryCode) {
  if (countryCode == "fi") {
    adminClient = ValueNotifier(finnishShopifyGQLClient);
  } else if (countryCode == "se") {
    adminClient = ValueNotifier(swedishShopifyGQLClient);
  } else {
    adminClient = null;
  }
}
