import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$Customer {
  factory Variables$Query$Customer({required String id}) =>
      Variables$Query$Customer._({
        r'id': id,
      });

  Variables$Query$Customer._(this._$data);

  factory Variables$Query$Customer.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$Customer._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$Customer<Variables$Query$Customer> get copyWith =>
      CopyWith$Variables$Query$Customer(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$Customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    return Object.hashAll([l$id]);
  }
}

abstract class CopyWith$Variables$Query$Customer<TRes> {
  factory CopyWith$Variables$Query$Customer(
    Variables$Query$Customer instance,
    TRes Function(Variables$Query$Customer) then,
  ) = _CopyWithImpl$Variables$Query$Customer;

  factory CopyWith$Variables$Query$Customer.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$Customer;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$Customer<TRes>
    implements CopyWith$Variables$Query$Customer<TRes> {
  _CopyWithImpl$Variables$Query$Customer(
    this._instance,
    this._then,
  );

  final Variables$Query$Customer _instance;

  final TRes Function(Variables$Query$Customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(Variables$Query$Customer._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$Customer<TRes>
    implements CopyWith$Variables$Query$Customer<TRes> {
  _CopyWithStubImpl$Variables$Query$Customer(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$Customer {
  Query$Customer({
    this.customer,
    this.$__typename = 'QueryRoot',
  });

  factory Query$Customer.fromJson(Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Query$Customer(
      customer: l$customer == null
          ? null
          : Query$Customer$customer.fromJson(
              (l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Customer$customer? customer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customer = customer;
    _resultData['customer'] = l$customer?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customer = customer;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customer,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer on Query$Customer {
  CopyWith$Query$Customer<Query$Customer> get copyWith =>
      CopyWith$Query$Customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Customer<TRes> {
  factory CopyWith$Query$Customer(
    Query$Customer instance,
    TRes Function(Query$Customer) then,
  ) = _CopyWithImpl$Query$Customer;

  factory CopyWith$Query$Customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer;

  TRes call({
    Query$Customer$customer? customer,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer<TRes> get customer;
}

class _CopyWithImpl$Query$Customer<TRes>
    implements CopyWith$Query$Customer<TRes> {
  _CopyWithImpl$Query$Customer(
    this._instance,
    this._then,
  );

  final Query$Customer _instance;

  final TRes Function(Query$Customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer(
        customer: customer == _undefined
            ? _instance.customer
            : (customer as Query$Customer$customer?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Query$Customer$customer.stub(_then(_instance))
        : CopyWith$Query$Customer$customer(
            local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Query$Customer<TRes>
    implements CopyWith$Query$Customer<TRes> {
  _CopyWithStubImpl$Query$Customer(this._res);

  TRes _res;

  call({
    Query$Customer$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer<TRes> get customer =>
      CopyWith$Query$Customer$customer.stub(_res);
}

const documentNodeQueryCustomer = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'Customer'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'id')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customer'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'id'),
            value: VariableNode(name: NameNode(value: 'id')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'subscriptionContracts'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: IntValueNode(value: '10'),
              )
            ],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'nodes'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'createdAt'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'lines'),
                    alias: null,
                    arguments: [
                      ArgumentNode(
                        name: NameNode(value: 'first'),
                        value: IntValueNode(value: '5'),
                      )
                    ],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'quantity'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'productId'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'title'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'variantImage'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: SelectionSetNode(selections: [
                              FieldNode(
                                name: NameNode(value: 'url'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              FieldNode(
                                name: NameNode(value: '__typename'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                            ]),
                          ),
                          FieldNode(
                            name: NameNode(value: 'variantId'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'sellingPlanId'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'sellingPlanName'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: '__typename'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                        ]),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ]),
                  ),
                  FieldNode(
                    name: NameNode(value: 'nextBillingDate'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'status'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'updatedAt'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'lastPaymentStatus'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'id'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'customerPaymentMethod'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ]),
                  ),
                  FieldNode(
                    name: NameNode(value: 'billingAttempts'),
                    alias: null,
                    arguments: [
                      ArgumentNode(
                        name: NameNode(value: 'first'),
                        value: IntValueNode(value: '5'),
                      ),
                      ArgumentNode(
                        name: NameNode(value: 'reverse'),
                        value: BooleanValueNode(value: true),
                      ),
                    ],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'nodes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'id'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'errorCode'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'createdAt'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'completedAt'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'errorMessage'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'nextActionUrl'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: '__typename'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                        ]),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ]),
                  ),
                  FieldNode(
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ]),
              ),
              FieldNode(
                name: NameNode(value: 'pageInfo'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'hasNextPage'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'hasPreviousPage'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'endCursor'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'startCursor'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ]),
              ),
              FieldNode(
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'id'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'unsubscribeUrl'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ]),
      ),
      FieldNode(
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Query$Customer _parserFn$Query$Customer(Map<String, dynamic> data) =>
    Query$Customer.fromJson(data);
typedef OnQueryComplete$Query$Customer = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$Customer?,
);

class Options$Query$Customer extends graphql.QueryOptions<Query$Customer> {
  Options$Query$Customer({
    String? operationName,
    required Variables$Query$Customer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Customer? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Customer? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn$Query$Customer(data),
                  ),
          onError: onError,
          document: documentNodeQueryCustomer,
          parserFn: _parserFn$Query$Customer,
        );

  final OnQueryComplete$Query$Customer? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$Customer
    extends graphql.WatchQueryOptions<Query$Customer> {
  WatchOptions$Query$Customer({
    String? operationName,
    required Variables$Query$Customer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Customer? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryCustomer,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$Customer,
        );
}

class FetchMoreOptions$Query$Customer extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Customer({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$Customer variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryCustomer,
        );
}

extension ClientExtension$Query$Customer on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Customer>> query$Customer(
          Options$Query$Customer options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$Customer> watchQuery$Customer(
          WatchOptions$Query$Customer options) =>
      this.watchQuery(options);

  void writeQuery$Customer({
    required Query$Customer data,
    required Variables$Query$Customer variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryCustomer),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Customer? readQuery$Customer({
    required Variables$Query$Customer variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryCustomer),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Customer.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Customer> useQuery$Customer(
        Options$Query$Customer options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$Customer> useWatchQuery$Customer(
        WatchOptions$Query$Customer options) =>
    graphql_flutter.useWatchQuery(options);

class Query$Customer$Widget extends graphql_flutter.Query<Query$Customer> {
  Query$Customer$Widget({
    widgets.Key? key,
    required Options$Query$Customer options,
    required graphql_flutter.QueryBuilder<Query$Customer> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$Customer$customer {
  Query$Customer$customer({
    required this.subscriptionContracts,
    required this.id,
    required this.unsubscribeUrl,
    this.$__typename = 'Customer',
  });

  factory Query$Customer$customer.fromJson(Map<String, dynamic> json) {
    final l$subscriptionContracts = json['subscriptionContracts'];
    final l$id = json['id'];
    final l$unsubscribeUrl = json['unsubscribeUrl'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer(
      subscriptionContracts:
          Query$Customer$customer$subscriptionContracts.fromJson(
              (l$subscriptionContracts as Map<String, dynamic>)),
      id: (l$id as String),
      unsubscribeUrl: (l$unsubscribeUrl as String),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Customer$customer$subscriptionContracts subscriptionContracts;

  final String id;

  final String unsubscribeUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionContracts = subscriptionContracts;
    _resultData['subscriptionContracts'] = l$subscriptionContracts.toJson();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$unsubscribeUrl = unsubscribeUrl;
    _resultData['unsubscribeUrl'] = l$unsubscribeUrl;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionContracts = subscriptionContracts;
    final l$id = id;
    final l$unsubscribeUrl = unsubscribeUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionContracts,
      l$id,
      l$unsubscribeUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionContracts = subscriptionContracts;
    final lOther$subscriptionContracts = other.subscriptionContracts;
    if (l$subscriptionContracts != lOther$subscriptionContracts) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$unsubscribeUrl = unsubscribeUrl;
    final lOther$unsubscribeUrl = other.unsubscribeUrl;
    if (l$unsubscribeUrl != lOther$unsubscribeUrl) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer on Query$Customer$customer {
  CopyWith$Query$Customer$customer<Query$Customer$customer> get copyWith =>
      CopyWith$Query$Customer$customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Customer$customer<TRes> {
  factory CopyWith$Query$Customer$customer(
    Query$Customer$customer instance,
    TRes Function(Query$Customer$customer) then,
  ) = _CopyWithImpl$Query$Customer$customer;

  factory CopyWith$Query$Customer$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer$customer;

  TRes call({
    Query$Customer$customer$subscriptionContracts? subscriptionContracts,
    String? id,
    String? unsubscribeUrl,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$subscriptionContracts<TRes>
      get subscriptionContracts;
}

class _CopyWithImpl$Query$Customer$customer<TRes>
    implements CopyWith$Query$Customer$customer<TRes> {
  _CopyWithImpl$Query$Customer$customer(
    this._instance,
    this._then,
  );

  final Query$Customer$customer _instance;

  final TRes Function(Query$Customer$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionContracts = _undefined,
    Object? id = _undefined,
    Object? unsubscribeUrl = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer(
        subscriptionContracts:
            subscriptionContracts == _undefined || subscriptionContracts == null
                ? _instance.subscriptionContracts
                : (subscriptionContracts
                    as Query$Customer$customer$subscriptionContracts),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        unsubscribeUrl: unsubscribeUrl == _undefined || unsubscribeUrl == null
            ? _instance.unsubscribeUrl
            : (unsubscribeUrl as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$subscriptionContracts<TRes>
      get subscriptionContracts {
    final local$subscriptionContracts = _instance.subscriptionContracts;
    return CopyWith$Query$Customer$customer$subscriptionContracts(
        local$subscriptionContracts, (e) => call(subscriptionContracts: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer<TRes>
    implements CopyWith$Query$Customer$customer<TRes> {
  _CopyWithStubImpl$Query$Customer$customer(this._res);

  TRes _res;

  call({
    Query$Customer$customer$subscriptionContracts? subscriptionContracts,
    String? id,
    String? unsubscribeUrl,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$subscriptionContracts<TRes>
      get subscriptionContracts =>
          CopyWith$Query$Customer$customer$subscriptionContracts.stub(_res);
}

class Query$Customer$customer$subscriptionContracts {
  Query$Customer$customer$subscriptionContracts({
    required this.nodes,
    required this.pageInfo,
    this.$__typename = 'SubscriptionContractConnection',
  });

  factory Query$Customer$customer$subscriptionContracts.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Customer$customer$subscriptionContracts$nodes.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      pageInfo: Query$Customer$customer$subscriptionContracts$pageInfo.fromJson(
          (l$pageInfo as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Customer$customer$subscriptionContracts$nodes> nodes;

  final Query$Customer$customer$subscriptionContracts$pageInfo pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$nodes.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer$subscriptionContracts) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts
    on Query$Customer$customer$subscriptionContracts {
  CopyWith$Query$Customer$customer$subscriptionContracts<
          Query$Customer$customer$subscriptionContracts>
      get copyWith => CopyWith$Query$Customer$customer$subscriptionContracts(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts<TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts(
    Query$Customer$customer$subscriptionContracts instance,
    TRes Function(Query$Customer$customer$subscriptionContracts) then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts;

  factory CopyWith$Query$Customer$customer$subscriptionContracts.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts;

  TRes call({
    List<Query$Customer$customer$subscriptionContracts$nodes>? nodes,
    Query$Customer$customer$subscriptionContracts$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Customer$customer$subscriptionContracts$nodes> Function(
              Iterable<
                  CopyWith$Query$Customer$customer$subscriptionContracts$nodes<
                      Query$Customer$customer$subscriptionContracts$nodes>>)
          _fn);
  CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<TRes>
      get pageInfo;
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts<TRes>
    implements CopyWith$Query$Customer$customer$subscriptionContracts<TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts _instance;

  final TRes Function(Query$Customer$customer$subscriptionContracts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes
                as List<Query$Customer$customer$subscriptionContracts$nodes>),
        pageInfo: pageInfo == _undefined || pageInfo == null
            ? _instance.pageInfo
            : (pageInfo
                as Query$Customer$customer$subscriptionContracts$pageInfo),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Customer$customer$subscriptionContracts$nodes> Function(
                  Iterable<
                      CopyWith$Query$Customer$customer$subscriptionContracts$nodes<
                          Query$Customer$customer$subscriptionContracts$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Customer$customer$subscriptionContracts$nodes(
                e,
                (i) => i,
              ))).toList());

  CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<TRes>
      get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo(
        local$pageInfo, (e) => call(pageInfo: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts<TRes>
    implements CopyWith$Query$Customer$customer$subscriptionContracts<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts(this._res);

  TRes _res;

  call({
    List<Query$Customer$customer$subscriptionContracts$nodes>? nodes,
    Query$Customer$customer$subscriptionContracts$pageInfo? pageInfo,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;

  CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<TRes>
      get pageInfo =>
          CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo.stub(
              _res);
}

class Query$Customer$customer$subscriptionContracts$nodes {
  Query$Customer$customer$subscriptionContracts$nodes({
    required this.createdAt,
    required this.lines,
    this.nextBillingDate,
    required this.status,
    required this.updatedAt,
    this.lastPaymentStatus,
    required this.id,
    this.customerPaymentMethod,
    required this.billingAttempts,
    this.$__typename = 'SubscriptionContract',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$createdAt = json['createdAt'];
    final l$lines = json['lines'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$status = json['status'];
    final l$updatedAt = json['updatedAt'];
    final l$lastPaymentStatus = json['lastPaymentStatus'];
    final l$id = json['id'];
    final l$customerPaymentMethod = json['customerPaymentMethod'];
    final l$billingAttempts = json['billingAttempts'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes(
      createdAt: (l$createdAt as String),
      lines: Query$Customer$customer$subscriptionContracts$nodes$lines.fromJson(
          (l$lines as Map<String, dynamic>)),
      nextBillingDate: (l$nextBillingDate as String?),
      status: fromJson$Enum$SubscriptionContractSubscriptionStatus(
          (l$status as String)),
      updatedAt: (l$updatedAt as String),
      lastPaymentStatus: l$lastPaymentStatus == null
          ? null
          : fromJson$Enum$SubscriptionContractLastPaymentStatus(
              (l$lastPaymentStatus as String)),
      id: (l$id as String),
      customerPaymentMethod: l$customerPaymentMethod == null
          ? null
          : Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
              .fromJson((l$customerPaymentMethod as Map<String, dynamic>)),
      billingAttempts:
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
              .fromJson((l$billingAttempts as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String createdAt;

  final Query$Customer$customer$subscriptionContracts$nodes$lines lines;

  final String? nextBillingDate;

  final Enum$SubscriptionContractSubscriptionStatus status;

  final String updatedAt;

  final Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus;

  final String id;

  final Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod?
      customerPaymentMethod;

  final Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
      billingAttempts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$lines = lines;
    _resultData['lines'] = l$lines.toJson();
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
    final l$status = status;
    _resultData['status'] =
        toJson$Enum$SubscriptionContractSubscriptionStatus(l$status);
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$lastPaymentStatus = lastPaymentStatus;
    _resultData['lastPaymentStatus'] = l$lastPaymentStatus == null
        ? null
        : toJson$Enum$SubscriptionContractLastPaymentStatus(
            l$lastPaymentStatus);
    final l$id = id;
    _resultData['id'] = l$id;
    final l$customerPaymentMethod = customerPaymentMethod;
    _resultData['customerPaymentMethod'] = l$customerPaymentMethod?.toJson();
    final l$billingAttempts = billingAttempts;
    _resultData['billingAttempts'] = l$billingAttempts.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createdAt = createdAt;
    final l$lines = lines;
    final l$nextBillingDate = nextBillingDate;
    final l$status = status;
    final l$updatedAt = updatedAt;
    final l$lastPaymentStatus = lastPaymentStatus;
    final l$id = id;
    final l$customerPaymentMethod = customerPaymentMethod;
    final l$billingAttempts = billingAttempts;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$lines,
      l$nextBillingDate,
      l$status,
      l$updatedAt,
      l$lastPaymentStatus,
      l$id,
      l$customerPaymentMethod,
      l$billingAttempts,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer$subscriptionContracts$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (l$lines != lOther$lines) {
      return false;
    }
    final l$nextBillingDate = nextBillingDate;
    final lOther$nextBillingDate = other.nextBillingDate;
    if (l$nextBillingDate != lOther$nextBillingDate) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$lastPaymentStatus = lastPaymentStatus;
    final lOther$lastPaymentStatus = other.lastPaymentStatus;
    if (l$lastPaymentStatus != lOther$lastPaymentStatus) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$customerPaymentMethod = customerPaymentMethod;
    final lOther$customerPaymentMethod = other.customerPaymentMethod;
    if (l$customerPaymentMethod != lOther$customerPaymentMethod) {
      return false;
    }
    final l$billingAttempts = billingAttempts;
    final lOther$billingAttempts = other.billingAttempts;
    if (l$billingAttempts != lOther$billingAttempts) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes
    on Query$Customer$customer$subscriptionContracts$nodes {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes<
          Query$Customer$customer$subscriptionContracts$nodes>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes(
    Query$Customer$customer$subscriptionContracts$nodes instance,
    TRes Function(Query$Customer$customer$subscriptionContracts$nodes) then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes;

  TRes call({
    String? createdAt,
    Query$Customer$customer$subscriptionContracts$nodes$lines? lines,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? updatedAt,
    Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus,
    String? id,
    Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod?
        customerPaymentMethod,
    Query$Customer$customer$subscriptionContracts$nodes$billingAttempts?
        billingAttempts,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<TRes>
      get lines;
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
      TRes> get customerPaymentMethod;
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
      TRes> get billingAttempts;
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes<TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes<TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes _instance;

  final TRes Function(Query$Customer$customer$subscriptionContracts$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? lines = _undefined,
    Object? nextBillingDate = _undefined,
    Object? status = _undefined,
    Object? updatedAt = _undefined,
    Object? lastPaymentStatus = _undefined,
    Object? id = _undefined,
    Object? customerPaymentMethod = _undefined,
    Object? billingAttempts = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts$nodes(
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines
                as Query$Customer$customer$subscriptionContracts$nodes$lines),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        status: status == _undefined || status == null
            ? _instance.status
            : (status as Enum$SubscriptionContractSubscriptionStatus),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        lastPaymentStatus: lastPaymentStatus == _undefined
            ? _instance.lastPaymentStatus
            : (lastPaymentStatus
                as Enum$SubscriptionContractLastPaymentStatus?),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        customerPaymentMethod: customerPaymentMethod == _undefined
            ? _instance.customerPaymentMethod
            : (customerPaymentMethod
                as Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod?),
        billingAttempts: billingAttempts == _undefined ||
                billingAttempts == null
            ? _instance.billingAttempts
            : (billingAttempts
                as Query$Customer$customer$subscriptionContracts$nodes$billingAttempts),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<TRes>
      get lines {
    final local$lines = _instance.lines;
    return CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines(
        local$lines, (e) => call(lines: e));
  }

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
      TRes> get customerPaymentMethod {
    final local$customerPaymentMethod = _instance.customerPaymentMethod;
    return local$customerPaymentMethod == null
        ? CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
            .stub(_then(_instance))
        : CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
            local$customerPaymentMethod, (e) => call(customerPaymentMethod: e));
  }

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
      TRes> get billingAttempts {
    final local$billingAttempts = _instance.billingAttempts;
    return CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
        local$billingAttempts, (e) => call(billingAttempts: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes(
      this._res);

  TRes _res;

  call({
    String? createdAt,
    Query$Customer$customer$subscriptionContracts$nodes$lines? lines,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? updatedAt,
    Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus,
    String? id,
    Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod?
        customerPaymentMethod,
    Query$Customer$customer$subscriptionContracts$nodes$billingAttempts?
        billingAttempts,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<TRes>
      get lines =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines
              .stub(_res);

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
          TRes>
      get customerPaymentMethod =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
              .stub(_res);

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
          TRes>
      get billingAttempts =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
              .stub(_res);
}

class Query$Customer$customer$subscriptionContracts$nodes$lines {
  Query$Customer$customer$subscriptionContracts$nodes$lines({
    required this.nodes,
    this.$__typename = 'SubscriptionLineConnection',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$lines.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$lines(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Customer$customer$subscriptionContracts$nodes$lines$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>
      nodes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$nodes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer$subscriptionContracts$nodes$lines) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$lines
    on Query$Customer$customer$subscriptionContracts$nodes$lines {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<
          Query$Customer$customer$subscriptionContracts$nodes$lines>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines(
    Query$Customer$customer$subscriptionContracts$nodes$lines instance,
    TRes Function(Query$Customer$customer$subscriptionContracts$nodes$lines)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines;

  TRes call({
    List<Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Customer$customer$subscriptionContracts$nodes$lines$nodes> Function(
              Iterable<
                  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
                      Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$lines _instance;

  final TRes Function(Query$Customer$customer$subscriptionContracts$nodes$lines)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts$nodes$lines(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Customer$customer$subscriptionContracts$nodes$lines$nodes> Function(
                  Iterable<
                      CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
                          Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines(
      this._res);

  TRes _res;

  call({
    List<Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$Customer$customer$subscriptionContracts$nodes$lines$nodes {
  Query$Customer$customer$subscriptionContracts$nodes$lines$nodes({
    required this.quantity,
    this.productId,
    required this.title,
    this.variantImage,
    this.variantId,
    this.sellingPlanId,
    this.sellingPlanName,
    this.$__typename = 'SubscriptionLine',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$lines$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$quantity = json['quantity'];
    final l$productId = json['productId'];
    final l$title = json['title'];
    final l$variantImage = json['variantImage'];
    final l$variantId = json['variantId'];
    final l$sellingPlanId = json['sellingPlanId'];
    final l$sellingPlanName = json['sellingPlanName'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
      quantity: (l$quantity as int),
      productId: (l$productId as String?),
      title: (l$title as String),
      variantImage: l$variantImage == null
          ? null
          : Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
              .fromJson((l$variantImage as Map<String, dynamic>)),
      variantId: (l$variantId as String?),
      sellingPlanId: (l$sellingPlanId as String?),
      sellingPlanName: (l$sellingPlanName as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final int quantity;

  final String? productId;

  final String title;

  final Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage?
      variantImage;

  final String? variantId;

  final String? sellingPlanId;

  final String? sellingPlanName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$productId = productId;
    _resultData['productId'] = l$productId;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$variantImage = variantImage;
    _resultData['variantImage'] = l$variantImage?.toJson();
    final l$variantId = variantId;
    _resultData['variantId'] = l$variantId;
    final l$sellingPlanId = sellingPlanId;
    _resultData['sellingPlanId'] = l$sellingPlanId;
    final l$sellingPlanName = sellingPlanName;
    _resultData['sellingPlanName'] = l$sellingPlanName;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$quantity = quantity;
    final l$productId = productId;
    final l$title = title;
    final l$variantImage = variantImage;
    final l$variantId = variantId;
    final l$sellingPlanId = sellingPlanId;
    final l$sellingPlanName = sellingPlanName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$quantity,
      l$productId,
      l$title,
      l$variantImage,
      l$variantId,
      l$sellingPlanId,
      l$sellingPlanName,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Customer$customer$subscriptionContracts$nodes$lines$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$productId = productId;
    final lOther$productId = other.productId;
    if (l$productId != lOther$productId) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$variantImage = variantImage;
    final lOther$variantImage = other.variantImage;
    if (l$variantImage != lOther$variantImage) {
      return false;
    }
    final l$variantId = variantId;
    final lOther$variantId = other.variantId;
    if (l$variantId != lOther$variantId) {
      return false;
    }
    final l$sellingPlanId = sellingPlanId;
    final lOther$sellingPlanId = other.sellingPlanId;
    if (l$sellingPlanId != lOther$sellingPlanId) {
      return false;
    }
    final l$sellingPlanName = sellingPlanName;
    final lOther$sellingPlanName = other.sellingPlanName;
    if (l$sellingPlanName != lOther$sellingPlanName) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes
    on Query$Customer$customer$subscriptionContracts$nodes$lines$nodes {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
          Query$Customer$customer$subscriptionContracts$nodes$lines$nodes>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
    Query$Customer$customer$subscriptionContracts$nodes$lines$nodes instance,
    TRes Function(
            Query$Customer$customer$subscriptionContracts$nodes$lines$nodes)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes;

  TRes call({
    int? quantity,
    String? productId,
    String? title,
    Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage?
        variantImage,
    String? variantId,
    String? sellingPlanId,
    String? sellingPlanName,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
      TRes> get variantImage;
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$lines$nodes
      _instance;

  final TRes Function(
      Query$Customer$customer$subscriptionContracts$nodes$lines$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? quantity = _undefined,
    Object? productId = _undefined,
    Object? title = _undefined,
    Object? variantImage = _undefined,
    Object? variantId = _undefined,
    Object? sellingPlanId = _undefined,
    Object? sellingPlanName = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        productId: productId == _undefined
            ? _instance.productId
            : (productId as String?),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        variantImage: variantImage == _undefined
            ? _instance.variantImage
            : (variantImage
                as Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage?),
        variantId: variantId == _undefined
            ? _instance.variantId
            : (variantId as String?),
        sellingPlanId: sellingPlanId == _undefined
            ? _instance.sellingPlanId
            : (sellingPlanId as String?),
        sellingPlanName: sellingPlanName == _undefined
            ? _instance.sellingPlanName
            : (sellingPlanName as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
      TRes> get variantImage {
    final local$variantImage = _instance.variantImage;
    return local$variantImage == null
        ? CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
            .stub(_then(_instance))
        : CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
            local$variantImage, (e) => call(variantImage: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes(
      this._res);

  TRes _res;

  call({
    int? quantity,
    String? productId,
    String? title,
    Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage?
        variantImage,
    String? variantId,
    String? sellingPlanId,
    String? sellingPlanName,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
          TRes>
      get variantImage =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
              .stub(_res);
}

class Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage {
  Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage({
    required this.url,
    this.$__typename = 'Image',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
      url: (l$url as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
    on Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
          Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
    Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
        instance,
    TRes Function(
            Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage;

  TRes call({
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage
      _instance;

  final TRes Function(
          Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$lines$nodes$variantImage(
      this._res);

  TRes _res;

  call({
    String? url,
    String? $__typename,
  }) =>
      _res;
}

class Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod {
  Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod({
    required this.id,
    this.$__typename = 'CustomerPaymentMethod',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
    on Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
          Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
    Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
        instance,
    TRes Function(
            Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod
      _instance;

  final TRes Function(
          Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$customerPaymentMethod(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$Customer$customer$subscriptionContracts$nodes$billingAttempts {
  Query$Customer$customer$subscriptionContracts$nodes$billingAttempts({
    required this.nodes,
    this.$__typename = 'SubscriptionBillingAttemptConnection',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$billingAttempts.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>
      nodes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$nodes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Customer$customer$subscriptionContracts$nodes$billingAttempts) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
    on Query$Customer$customer$subscriptionContracts$nodes$billingAttempts {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
    Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
        instance,
    TRes Function(
            Query$Customer$customer$subscriptionContracts$nodes$billingAttempts)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts;

  TRes call({
    List<Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes> Function(
              Iterable<
                  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
                      Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$billingAttempts
      _instance;

  final TRes Function(
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes> Function(
                  Iterable<
                      CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
                          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts(
      this._res);

  TRes _res;

  call({
    List<Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes {
  Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes({
    required this.id,
    this.errorCode,
    required this.createdAt,
    this.completedAt,
    this.errorMessage,
    this.nextActionUrl,
    this.$__typename = 'SubscriptionBillingAttempt',
  });

  factory Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$errorCode = json['errorCode'];
    final l$createdAt = json['createdAt'];
    final l$completedAt = json['completedAt'];
    final l$errorMessage = json['errorMessage'];
    final l$nextActionUrl = json['nextActionUrl'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
      id: (l$id as String),
      errorCode: l$errorCode == null
          ? null
          : fromJson$Enum$SubscriptionBillingAttemptErrorCode(
              (l$errorCode as String)),
      createdAt: (l$createdAt as String),
      completedAt: (l$completedAt as String?),
      errorMessage: (l$errorMessage as String?),
      nextActionUrl: (l$nextActionUrl as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$SubscriptionBillingAttemptErrorCode? errorCode;

  final String createdAt;

  final String? completedAt;

  final String? errorMessage;

  final String? nextActionUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$errorCode = errorCode;
    _resultData['errorCode'] = l$errorCode == null
        ? null
        : toJson$Enum$SubscriptionBillingAttemptErrorCode(l$errorCode);
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$completedAt = completedAt;
    _resultData['completedAt'] = l$completedAt;
    final l$errorMessage = errorMessage;
    _resultData['errorMessage'] = l$errorMessage;
    final l$nextActionUrl = nextActionUrl;
    _resultData['nextActionUrl'] = l$nextActionUrl;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$errorCode = errorCode;
    final l$createdAt = createdAt;
    final l$completedAt = completedAt;
    final l$errorMessage = errorMessage;
    final l$nextActionUrl = nextActionUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$errorCode,
      l$createdAt,
      l$completedAt,
      l$errorMessage,
      l$nextActionUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$errorCode = errorCode;
    final lOther$errorCode = other.errorCode;
    if (l$errorCode != lOther$errorCode) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$completedAt = completedAt;
    final lOther$completedAt = other.completedAt;
    if (l$completedAt != lOther$completedAt) {
      return false;
    }
    final l$errorMessage = errorMessage;
    final lOther$errorMessage = other.errorMessage;
    if (l$errorMessage != lOther$errorMessage) {
      return false;
    }
    final l$nextActionUrl = nextActionUrl;
    final lOther$nextActionUrl = other.nextActionUrl;
    if (l$nextActionUrl != lOther$nextActionUrl) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes
    on Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes {
  CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
    Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes
        instance,
    TRes Function(
            Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes;

  TRes call({
    String? id,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? createdAt,
    String? completedAt,
    String? errorMessage,
    String? nextActionUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes
      _instance;

  final TRes Function(
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? errorCode = _undefined,
    Object? createdAt = _undefined,
    Object? completedAt = _undefined,
    Object? errorMessage = _undefined,
    Object? nextActionUrl = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        errorCode: errorCode == _undefined
            ? _instance.errorCode
            : (errorCode as Enum$SubscriptionBillingAttemptErrorCode?),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        completedAt: completedAt == _undefined
            ? _instance.completedAt
            : (completedAt as String?),
        errorMessage: errorMessage == _undefined
            ? _instance.errorMessage
            : (errorMessage as String?),
        nextActionUrl: nextActionUrl == _undefined
            ? _instance.nextActionUrl
            : (nextActionUrl as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$nodes$billingAttempts$nodes(
      this._res);

  TRes _res;

  call({
    String? id,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? createdAt,
    String? completedAt,
    String? errorMessage,
    String? nextActionUrl,
    String? $__typename,
  }) =>
      _res;
}

class Query$Customer$customer$subscriptionContracts$pageInfo {
  Query$Customer$customer$subscriptionContracts$pageInfo({
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.endCursor,
    this.startCursor,
    this.$__typename = 'PageInfo',
  });

  factory Query$Customer$customer$subscriptionContracts$pageInfo.fromJson(
      Map<String, dynamic> json) {
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$endCursor = json['endCursor'];
    final l$startCursor = json['startCursor'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$subscriptionContracts$pageInfo(
      hasNextPage: (l$hasNextPage as bool),
      hasPreviousPage: (l$hasPreviousPage as bool),
      endCursor: (l$endCursor as String?),
      startCursor: (l$startCursor as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String? endCursor;

  final String? startCursor;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hasNextPage = hasNextPage;
    _resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    _resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$endCursor = endCursor;
    _resultData['endCursor'] = l$endCursor;
    final l$startCursor = startCursor;
    _resultData['startCursor'] = l$startCursor;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$endCursor = endCursor;
    final l$startCursor = startCursor;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$hasNextPage,
      l$hasPreviousPage,
      l$endCursor,
      l$startCursor,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer$subscriptionContracts$pageInfo) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
      return false;
    }
    final l$endCursor = endCursor;
    final lOther$endCursor = other.endCursor;
    if (l$endCursor != lOther$endCursor) {
      return false;
    }
    final l$startCursor = startCursor;
    final lOther$startCursor = other.startCursor;
    if (l$startCursor != lOther$startCursor) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Customer$customer$subscriptionContracts$pageInfo
    on Query$Customer$customer$subscriptionContracts$pageInfo {
  CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<
          Query$Customer$customer$subscriptionContracts$pageInfo>
      get copyWith =>
          CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<
    TRes> {
  factory CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo(
    Query$Customer$customer$subscriptionContracts$pageInfo instance,
    TRes Function(Query$Customer$customer$subscriptionContracts$pageInfo) then,
  ) = _CopyWithImpl$Query$Customer$customer$subscriptionContracts$pageInfo;

  factory CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$pageInfo;

  TRes call({
    bool? hasNextPage,
    bool? hasPreviousPage,
    String? endCursor,
    String? startCursor,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$subscriptionContracts$pageInfo<TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<TRes> {
  _CopyWithImpl$Query$Customer$customer$subscriptionContracts$pageInfo(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$subscriptionContracts$pageInfo _instance;

  final TRes Function(Query$Customer$customer$subscriptionContracts$pageInfo)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? hasNextPage = _undefined,
    Object? hasPreviousPage = _undefined,
    Object? endCursor = _undefined,
    Object? startCursor = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$subscriptionContracts$pageInfo(
        hasNextPage: hasNextPage == _undefined || hasNextPage == null
            ? _instance.hasNextPage
            : (hasNextPage as bool),
        hasPreviousPage:
            hasPreviousPage == _undefined || hasPreviousPage == null
                ? _instance.hasPreviousPage
                : (hasPreviousPage as bool),
        endCursor: endCursor == _undefined
            ? _instance.endCursor
            : (endCursor as String?),
        startCursor: startCursor == _undefined
            ? _instance.startCursor
            : (startCursor as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$pageInfo<
        TRes>
    implements
        CopyWith$Query$Customer$customer$subscriptionContracts$pageInfo<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$subscriptionContracts$pageInfo(
      this._res);

  TRes _res;

  call({
    bool? hasNextPage,
    bool? hasPreviousPage,
    String? endCursor,
    String? startCursor,
    String? $__typename,
  }) =>
      _res;
}
