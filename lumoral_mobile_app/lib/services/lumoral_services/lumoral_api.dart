import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:graphql/client.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/env.dart';

Future<String?> _getToken() async {
  final token = await FirebaseAuth.instance.currentUser?.getIdToken(true);
  return "Bearer $token";
}

GraphQLClient getLumoralGraphQLClient() {
  final authLink = AuthLink(getToken: _getToken);
  final httpLink = HttpLink(
    Env.lumoralApiUrl,
    defaultHeaders: {'Content-Type': 'application/json'},
  );
  final link = Link.from([authLink, httpLink]);

  return GraphQLClient(
    cache: GraphQLCache(store: HiveStore()),
    link: link,
  );
}

final GraphQLClient lumoralGQLClient = getLumoralGraphQLClient();

ValueNotifier<GraphQLClient> client = ValueNotifier(lumoralGQLClient);
