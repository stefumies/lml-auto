import 'package:flutter/material.dart';
import 'package:graphql/client.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/env.dart';

GraphQLClient getFinnishShopifyGraphQLClient() {
  Link link = HttpLink(
    // @TODO: we can pipe all shopify requests to the shopify app /app/graphql
    '${Env.fiShopifyStore}/api/2026-04/graphql.json',
    defaultHeaders: {
      'X-Shopify-Storefront-Access-Token': Env.fiStorefrontAccessToken,
      'Content-Type': 'application/json'
    },
  );

  return GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
}

GraphQLClient getSwedishShopifyGraphQLClient() {
  Link link = HttpLink(
    // @TODO: we can pipe all shopify requests to the shopify app /app/graphql
    '${Env.seShopifyStore}/api/2026-04/graphql.json',
    defaultHeaders: {
      'X-Shopify-Storefront-Access-Token': Env.seStorefrontAccessToken,
      'Content-Type': 'application/json'
    },
  );

  return GraphQLClient(
    cache: GraphQLCache(),
    link: link,
  );
}

final GraphQLClient finnishShopifyGQLClient = getFinnishShopifyGraphQLClient();
final GraphQLClient swedishShopifyGQLClient = getSwedishShopifyGraphQLClient();

ValueNotifier<GraphQLClient>? storefrontClient =
    ValueNotifier(finnishShopifyGQLClient);

updateStorefrontClient(countryCode) {
  if (countryCode == "fi") {
    storefrontClient = ValueNotifier(finnishShopifyGQLClient);
  } else if (countryCode == "se") {
    storefrontClient = ValueNotifier(swedishShopifyGQLClient);
  } else {
    storefrontClient = null;
  }
}
