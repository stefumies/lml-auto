import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$cart {
  factory Variables$Query$cart({required String cartId}) =>
      Variables$Query$cart._({
        r'cartId': cartId,
      });

  Variables$Query$cart._(this._$data);

  factory Variables$Query$cart.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$cartId = data['cartId'];
    result$data['cartId'] = (l$cartId as String);
    return Variables$Query$cart._(result$data);
  }

  Map<String, dynamic> _$data;

  String get cartId => (_$data['cartId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$cartId = cartId;
    result$data['cartId'] = l$cartId;
    return result$data;
  }

  CopyWith$Variables$Query$cart<Variables$Query$cart> get copyWith =>
      CopyWith$Variables$Query$cart(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$cart) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartId = cartId;
    final lOther$cartId = other.cartId;
    if (l$cartId != lOther$cartId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$cartId = cartId;
    return Object.hashAll([l$cartId]);
  }
}

abstract class CopyWith$Variables$Query$cart<TRes> {
  factory CopyWith$Variables$Query$cart(
    Variables$Query$cart instance,
    TRes Function(Variables$Query$cart) then,
  ) = _CopyWithImpl$Variables$Query$cart;

  factory CopyWith$Variables$Query$cart.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$cart;

  TRes call({String? cartId});
}

class _CopyWithImpl$Variables$Query$cart<TRes>
    implements CopyWith$Variables$Query$cart<TRes> {
  _CopyWithImpl$Variables$Query$cart(
    this._instance,
    this._then,
  );

  final Variables$Query$cart _instance;

  final TRes Function(Variables$Query$cart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? cartId = _undefined}) => _then(Variables$Query$cart._({
        ..._instance._$data,
        if (cartId != _undefined && cartId != null)
          'cartId': (cartId as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$cart<TRes>
    implements CopyWith$Variables$Query$cart<TRes> {
  _CopyWithStubImpl$Variables$Query$cart(this._res);

  TRes _res;

  call({String? cartId}) => _res;
}

class Query$cart {
  Query$cart({
    this.cart,
    this.$__typename = 'QueryRoot',
  });

  factory Query$cart.fromJson(Map<String, dynamic> json) {
    final l$cart = json['cart'];
    final l$$__typename = json['__typename'];
    return Query$cart(
      cart: l$cart == null
          ? null
          : Query$cart$cart.fromJson((l$cart as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart? cart;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cart = cart;
    _resultData['cart'] = l$cart?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cart = cart;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$cart,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$cart = cart;
    final lOther$cart = other.cart;
    if (l$cart != lOther$cart) {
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

extension UtilityExtension$Query$cart on Query$cart {
  CopyWith$Query$cart<Query$cart> get copyWith => CopyWith$Query$cart(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$cart<TRes> {
  factory CopyWith$Query$cart(
    Query$cart instance,
    TRes Function(Query$cart) then,
  ) = _CopyWithImpl$Query$cart;

  factory CopyWith$Query$cart.stub(TRes res) = _CopyWithStubImpl$Query$cart;

  TRes call({
    Query$cart$cart? cart,
    String? $__typename,
  });
  CopyWith$Query$cart$cart<TRes> get cart;
}

class _CopyWithImpl$Query$cart<TRes> implements CopyWith$Query$cart<TRes> {
  _CopyWithImpl$Query$cart(
    this._instance,
    this._then,
  );

  final Query$cart _instance;

  final TRes Function(Query$cart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cart = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart(
        cart: cart == _undefined ? _instance.cart : (cart as Query$cart$cart?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart<TRes> get cart {
    final local$cart = _instance.cart;
    return local$cart == null
        ? CopyWith$Query$cart$cart.stub(_then(_instance))
        : CopyWith$Query$cart$cart(local$cart, (e) => call(cart: e));
  }
}

class _CopyWithStubImpl$Query$cart<TRes> implements CopyWith$Query$cart<TRes> {
  _CopyWithStubImpl$Query$cart(this._res);

  TRes _res;

  call({
    Query$cart$cart? cart,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart<TRes> get cart =>
      CopyWith$Query$cart$cart.stub(_res);
}

const documentNodeQuerycart = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'cart'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'cartId')),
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
        name: NameNode(value: 'cart'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'id'),
            value: VariableNode(name: NameNode(value: 'cartId')),
          )
        ],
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
            name: NameNode(value: 'createdAt'),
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
            name: NameNode(value: 'lines'),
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
                name: NameNode(value: 'edges'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'node'),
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
                        name: NameNode(value: 'quantity'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'merchandise'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          InlineFragmentNode(
                            typeCondition: TypeConditionNode(
                                on: NamedTypeNode(
                              name: NameNode(value: 'ProductVariant'),
                              isNonNull: false,
                            )),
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
                                name: NameNode(value: 'image'),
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
                                name: NameNode(value: 'price'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(selections: [
                                  FieldNode(
                                    name: NameNode(value: 'amount'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'currencyCode'),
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
                                name: NameNode(value: 'title'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              FieldNode(
                                name: NameNode(value: 'sellingPlanAllocations'),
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
                                        name: NameNode(value: 'sellingPlan'),
                                        alias: null,
                                        arguments: [],
                                        directives: [],
                                        selectionSet:
                                            SelectionSetNode(selections: [
                                          FieldNode(
                                            name: NameNode(value: 'id'),
                                            alias: null,
                                            arguments: [],
                                            directives: [],
                                            selectionSet: null,
                                          ),
                                          FieldNode(
                                            name: NameNode(value: 'name'),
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
                                name: NameNode(value: 'product'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: SelectionSetNode(selections: [
                                  FieldNode(
                                    name: NameNode(value: 'title'),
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
                        name: NameNode(value: 'sellingPlanAllocation'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'sellingPlan'),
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
                                name: NameNode(value: 'name'),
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
                        name: NameNode(value: 'attributes'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'key'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'value'),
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
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'attributes'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'key'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'value'),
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
            name: NameNode(value: 'buyerIdentity'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'email'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'phone'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'customer'),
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
                name: NameNode(value: 'countryCode'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'deliveryAddressPreferences'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  InlineFragmentNode(
                    typeCondition: TypeConditionNode(
                        on: NamedTypeNode(
                      name: NameNode(value: 'MailingAddress'),
                      isNonNull: false,
                    )),
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'address1'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'address2'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'city'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'provinceCode'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'countryCodeV2'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'zip'),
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
            name: NameNode(value: 'checkoutUrl'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'cost'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'totalAmount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'amount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'currencyCode'),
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
                name: NameNode(value: 'subtotalAmount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'amount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'currencyCode'),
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
                name: NameNode(value: 'totalTaxAmount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'amount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'currencyCode'),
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
                name: NameNode(value: 'totalDutyAmount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'amount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'currencyCode'),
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
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Query$cart _parserFn$Query$cart(Map<String, dynamic> data) =>
    Query$cart.fromJson(data);
typedef OnQueryComplete$Query$cart = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$cart?,
);

class Options$Query$cart extends graphql.QueryOptions<Query$cart> {
  Options$Query$cart({
    String? operationName,
    required Variables$Query$cart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$cart? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$cart? onComplete,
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
                    data == null ? null : _parserFn$Query$cart(data),
                  ),
          onError: onError,
          document: documentNodeQuerycart,
          parserFn: _parserFn$Query$cart,
        );

  final OnQueryComplete$Query$cart? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$cart extends graphql.WatchQueryOptions<Query$cart> {
  WatchOptions$Query$cart({
    String? operationName,
    required Variables$Query$cart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$cart? typedOptimisticResult,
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
          document: documentNodeQuerycart,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$cart,
        );
}

class FetchMoreOptions$Query$cart extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$cart({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$cart variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQuerycart,
        );
}

extension ClientExtension$Query$cart on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$cart>> query$cart(
          Options$Query$cart options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$cart> watchQuery$cart(
          WatchOptions$Query$cart options) =>
      this.watchQuery(options);

  void writeQuery$cart({
    required Query$cart data,
    required Variables$Query$cart variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQuerycart),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$cart? readQuery$cart({
    required Variables$Query$cart variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQuerycart),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$cart.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$cart> useQuery$cart(
        Options$Query$cart options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$cart> useWatchQuery$cart(
        WatchOptions$Query$cart options) =>
    graphql_flutter.useWatchQuery(options);

class Query$cart$Widget extends graphql_flutter.Query<Query$cart> {
  Query$cart$Widget({
    widgets.Key? key,
    required Options$Query$cart options,
    required graphql_flutter.QueryBuilder<Query$cart> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$cart$cart {
  Query$cart$cart({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.lines,
    required this.attributes,
    required this.buyerIdentity,
    required this.checkoutUrl,
    required this.cost,
    this.$__typename = 'Cart',
  });

  factory Query$cart$cart.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$lines = json['lines'];
    final l$attributes = json['attributes'];
    final l$buyerIdentity = json['buyerIdentity'];
    final l$checkoutUrl = json['checkoutUrl'];
    final l$cost = json['cost'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart(
      id: (l$id as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      lines: Query$cart$cart$lines.fromJson((l$lines as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$attributes.fromJson((e as Map<String, dynamic>)))
          .toList(),
      buyerIdentity: Query$cart$cart$buyerIdentity.fromJson(
          (l$buyerIdentity as Map<String, dynamic>)),
      checkoutUrl: (l$checkoutUrl as String),
      cost: Query$cart$cart$cost.fromJson((l$cost as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String createdAt;

  final String updatedAt;

  final Query$cart$cart$lines lines;

  final List<Query$cart$cart$attributes> attributes;

  final Query$cart$cart$buyerIdentity buyerIdentity;

  final String checkoutUrl;

  final Query$cart$cart$cost cost;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$lines = lines;
    _resultData['lines'] = l$lines.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$buyerIdentity = buyerIdentity;
    _resultData['buyerIdentity'] = l$buyerIdentity.toJson();
    final l$checkoutUrl = checkoutUrl;
    _resultData['checkoutUrl'] = l$checkoutUrl;
    final l$cost = cost;
    _resultData['cost'] = l$cost.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$lines = lines;
    final l$attributes = attributes;
    final l$buyerIdentity = buyerIdentity;
    final l$checkoutUrl = checkoutUrl;
    final l$cost = cost;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$createdAt,
      l$updatedAt,
      l$lines,
      Object.hashAll(l$attributes.map((v) => v)),
      l$buyerIdentity,
      l$checkoutUrl,
      l$cost,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (l$lines != lOther$lines) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
        return false;
      }
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    final l$checkoutUrl = checkoutUrl;
    final lOther$checkoutUrl = other.checkoutUrl;
    if (l$checkoutUrl != lOther$checkoutUrl) {
      return false;
    }
    final l$cost = cost;
    final lOther$cost = other.cost;
    if (l$cost != lOther$cost) {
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

extension UtilityExtension$Query$cart$cart on Query$cart$cart {
  CopyWith$Query$cart$cart<Query$cart$cart> get copyWith =>
      CopyWith$Query$cart$cart(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$cart$cart<TRes> {
  factory CopyWith$Query$cart$cart(
    Query$cart$cart instance,
    TRes Function(Query$cart$cart) then,
  ) = _CopyWithImpl$Query$cart$cart;

  factory CopyWith$Query$cart$cart.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart;

  TRes call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Query$cart$cart$lines? lines,
    List<Query$cart$cart$attributes>? attributes,
    Query$cart$cart$buyerIdentity? buyerIdentity,
    String? checkoutUrl,
    Query$cart$cart$cost? cost,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines<TRes> get lines;
  TRes attributes(
      Iterable<Query$cart$cart$attributes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$attributes<
                      Query$cart$cart$attributes>>)
          _fn);
  CopyWith$Query$cart$cart$buyerIdentity<TRes> get buyerIdentity;
  CopyWith$Query$cart$cart$cost<TRes> get cost;
}

class _CopyWithImpl$Query$cart$cart<TRes>
    implements CopyWith$Query$cart$cart<TRes> {
  _CopyWithImpl$Query$cart$cart(
    this._instance,
    this._then,
  );

  final Query$cart$cart _instance;

  final TRes Function(Query$cart$cart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? lines = _undefined,
    Object? attributes = _undefined,
    Object? buyerIdentity = _undefined,
    Object? checkoutUrl = _undefined,
    Object? cost = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines as Query$cart$cart$lines),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<Query$cart$cart$attributes>),
        buyerIdentity: buyerIdentity == _undefined || buyerIdentity == null
            ? _instance.buyerIdentity
            : (buyerIdentity as Query$cart$cart$buyerIdentity),
        checkoutUrl: checkoutUrl == _undefined || checkoutUrl == null
            ? _instance.checkoutUrl
            : (checkoutUrl as String),
        cost: cost == _undefined || cost == null
            ? _instance.cost
            : (cost as Query$cart$cart$cost),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines<TRes> get lines {
    final local$lines = _instance.lines;
    return CopyWith$Query$cart$cart$lines(local$lines, (e) => call(lines: e));
  }

  TRes attributes(
          Iterable<Query$cart$cart$attributes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$attributes<
                          Query$cart$cart$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes
              .map((e) => CopyWith$Query$cart$cart$attributes(
                    e,
                    (i) => i,
                  ))).toList());

  CopyWith$Query$cart$cart$buyerIdentity<TRes> get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return CopyWith$Query$cart$cart$buyerIdentity(
        local$buyerIdentity, (e) => call(buyerIdentity: e));
  }

  CopyWith$Query$cart$cart$cost<TRes> get cost {
    final local$cost = _instance.cost;
    return CopyWith$Query$cart$cart$cost(local$cost, (e) => call(cost: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart<TRes>
    implements CopyWith$Query$cart$cart<TRes> {
  _CopyWithStubImpl$Query$cart$cart(this._res);

  TRes _res;

  call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Query$cart$cart$lines? lines,
    List<Query$cart$cart$attributes>? attributes,
    Query$cart$cart$buyerIdentity? buyerIdentity,
    String? checkoutUrl,
    Query$cart$cart$cost? cost,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines<TRes> get lines =>
      CopyWith$Query$cart$cart$lines.stub(_res);

  attributes(_fn) => _res;

  CopyWith$Query$cart$cart$buyerIdentity<TRes> get buyerIdentity =>
      CopyWith$Query$cart$cart$buyerIdentity.stub(_res);

  CopyWith$Query$cart$cart$cost<TRes> get cost =>
      CopyWith$Query$cart$cart$cost.stub(_res);
}

class Query$cart$cart$lines {
  Query$cart$cart$lines({
    required this.edges,
    this.$__typename = 'BaseCartLineConnection',
  });

  factory Query$cart$cart$lines.fromJson(Map<String, dynamic> json) {
    final l$edges = json['edges'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines(
      edges: (l$edges as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges.fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$cart$cart$lines$edges> edges;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$edges = edges;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$edges.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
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

extension UtilityExtension$Query$cart$cart$lines on Query$cart$cart$lines {
  CopyWith$Query$cart$cart$lines<Query$cart$cart$lines> get copyWith =>
      CopyWith$Query$cart$cart$lines(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$cart$cart$lines<TRes> {
  factory CopyWith$Query$cart$cart$lines(
    Query$cart$cart$lines instance,
    TRes Function(Query$cart$cart$lines) then,
  ) = _CopyWithImpl$Query$cart$cart$lines;

  factory CopyWith$Query$cart$cart$lines.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines;

  TRes call({
    List<Query$cart$cart$lines$edges>? edges,
    String? $__typename,
  });
  TRes edges(
      Iterable<Query$cart$cart$lines$edges> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges<
                      Query$cart$cart$lines$edges>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines<TRes>
    implements CopyWith$Query$cart$cart$lines<TRes> {
  _CopyWithImpl$Query$cart$cart$lines(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines _instance;

  final TRes Function(Query$cart$cart$lines) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? edges = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines(
        edges: edges == _undefined || edges == null
            ? _instance.edges
            : (edges as List<Query$cart$cart$lines$edges>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes edges(
          Iterable<Query$cart$cart$lines$edges> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges<
                          Query$cart$cart$lines$edges>>)
              _fn) =>
      call(
          edges: _fn(
              _instance.edges.map((e) => CopyWith$Query$cart$cart$lines$edges(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines<TRes>
    implements CopyWith$Query$cart$cart$lines<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines(this._res);

  TRes _res;

  call({
    List<Query$cart$cart$lines$edges>? edges,
    String? $__typename,
  }) =>
      _res;

  edges(_fn) => _res;
}

class Query$cart$cart$lines$edges {
  Query$cart$cart$lines$edges({
    required this.node,
    this.$__typename = 'BaseCartLineEdge',
  });

  factory Query$cart$cart$lines$edges.fromJson(Map<String, dynamic> json) {
    final l$node = json['node'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges(
      node: Query$cart$cart$lines$edges$node.fromJson(
          (l$node as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node node;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$node = node;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$node,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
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

extension UtilityExtension$Query$cart$cart$lines$edges
    on Query$cart$cart$lines$edges {
  CopyWith$Query$cart$cart$lines$edges<Query$cart$cart$lines$edges>
      get copyWith => CopyWith$Query$cart$cart$lines$edges(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges<TRes> {
  factory CopyWith$Query$cart$cart$lines$edges(
    Query$cart$cart$lines$edges instance,
    TRes Function(Query$cart$cart$lines$edges) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges;

  factory CopyWith$Query$cart$cart$lines$edges.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges;

  TRes call({
    Query$cart$cart$lines$edges$node? node,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node<TRes> get node;
}

class _CopyWithImpl$Query$cart$cart$lines$edges<TRes>
    implements CopyWith$Query$cart$cart$lines$edges<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges _instance;

  final TRes Function(Query$cart$cart$lines$edges) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? node = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges(
        node: node == _undefined || node == null
            ? _instance.node
            : (node as Query$cart$cart$lines$edges$node),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node<TRes> get node {
    final local$node = _instance.node;
    return CopyWith$Query$cart$cart$lines$edges$node(
        local$node, (e) => call(node: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges<TRes>
    implements CopyWith$Query$cart$cart$lines$edges<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges(this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node? node,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node<TRes> get node =>
      CopyWith$Query$cart$cart$lines$edges$node.stub(_res);
}

class Query$cart$cart$lines$edges$node {
  Query$cart$cart$lines$edges$node({
    required this.id,
    required this.quantity,
    required this.merchandise,
    this.sellingPlanAllocation,
    required this.attributes,
    required this.$__typename,
  });

  factory Query$cart$cart$lines$edges$node.fromJson(Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "CartLine":
        return Query$cart$cart$lines$edges$node$$CartLine.fromJson(json);

      case "ComponentizableCartLine":
        return Query$cart$cart$lines$edges$node$$ComponentizableCartLine
            .fromJson(json);

      default:
        final l$id = json['id'];
        final l$quantity = json['quantity'];
        final l$merchandise = json['merchandise'];
        final l$sellingPlanAllocation = json['sellingPlanAllocation'];
        final l$attributes = json['attributes'];
        final l$$__typename = json['__typename'];
        return Query$cart$cart$lines$edges$node(
          id: (l$id as String),
          quantity: (l$quantity as int),
          merchandise: Query$cart$cart$lines$edges$node$merchandise.fromJson(
              (l$merchandise as Map<String, dynamic>)),
          sellingPlanAllocation: l$sellingPlanAllocation == null
              ? null
              : Query$cart$cart$lines$edges$node$sellingPlanAllocation.fromJson(
                  (l$sellingPlanAllocation as Map<String, dynamic>)),
          attributes: (l$attributes as List<dynamic>)
              .map((e) => Query$cart$cart$lines$edges$node$attributes.fromJson(
                  (e as Map<String, dynamic>)))
              .toList(),
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String id;

  final int quantity;

  final Query$cart$cart$lines$edges$node$merchandise merchandise;

  final Query$cart$cart$lines$edges$node$sellingPlanAllocation?
      sellingPlanAllocation;

  final List<Query$cart$cart$lines$edges$node$attributes> attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$sellingPlanAllocation = sellingPlanAllocation;
    _resultData['sellingPlanAllocation'] = l$sellingPlanAllocation?.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      l$sellingPlanAllocation,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final lOther$sellingPlanAllocation = other.sellingPlanAllocation;
    if (l$sellingPlanAllocation != lOther$sellingPlanAllocation) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node
    on Query$cart$cart$lines$edges$node {
  CopyWith$Query$cart$cart$lines$edges$node<Query$cart$cart$lines$edges$node>
      get copyWith => CopyWith$Query$cart$cart$lines$edges$node(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(Query$cart$cart$lines$edges$node$$CartLine) cartLine,
    required _T Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine)
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        return cartLine(this as Query$cart$cart$lines$edges$node$$CartLine);

      case "ComponentizableCartLine":
        return componentizableCartLine(
            this as Query$cart$cart$lines$edges$node$$ComponentizableCartLine);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Query$cart$cart$lines$edges$node$$CartLine)? cartLine,
    _T Function(Query$cart$cart$lines$edges$node$$ComponentizableCartLine)?
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        if (cartLine != null) {
          return cartLine(this as Query$cart$cart$lines$edges$node$$CartLine);
        } else {
          return orElse();
        }

      case "ComponentizableCartLine":
        if (componentizableCartLine != null) {
          return componentizableCartLine(this
              as Query$cart$cart$lines$edges$node$$ComponentizableCartLine);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$cart$cart$lines$edges$node<TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node(
    Query$cart$cart$lines$edges$node instance,
    TRes Function(Query$cart$cart$lines$edges$node) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node;

  factory CopyWith$Query$cart$cart$lines$edges$node.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node;

  TRes call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$merchandise? merchandise,
    Query$cart$cart$lines$edges$node$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$attributes>? attributes,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> get merchandise;
  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes>
      get sellingPlanAllocation;
  TRes attributes(
      Iterable<Query$cart$cart$lines$edges$node$attributes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$attributes<
                      Query$cart$cart$lines$edges$node$attributes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node _instance;

  final TRes Function(Query$cart$cart$lines$edges$node) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? sellingPlanAllocation = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise as Query$cart$cart$lines$edges$node$merchandise),
        sellingPlanAllocation: sellingPlanAllocation == _undefined
            ? _instance.sellingPlanAllocation
            : (sellingPlanAllocation
                as Query$cart$cart$lines$edges$node$sellingPlanAllocation?),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<Query$cart$cart$lines$edges$node$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Query$cart$cart$lines$edges$node$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes>
      get sellingPlanAllocation {
    final local$sellingPlanAllocation = _instance.sellingPlanAllocation;
    return local$sellingPlanAllocation == null
        ? CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation.stub(
            _then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation(
            local$sellingPlanAllocation, (e) => call(sellingPlanAllocation: e));
  }

  TRes attributes(
          Iterable<Query$cart$cart$lines$edges$node$attributes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$attributes<
                          Query$cart$cart$lines$edges$node$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes
              .map((e) => CopyWith$Query$cart$cart$lines$edges$node$attributes(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node(this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$merchandise? merchandise,
    Query$cart$cart$lines$edges$node$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$attributes>? attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> get merchandise =>
      CopyWith$Query$cart$cart$lines$edges$node$merchandise.stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes>
      get sellingPlanAllocation =>
          CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation.stub(
              _res);

  attributes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$merchandise {
  Query$cart$cart$lines$edges$node$merchandise({required this.$__typename});

  factory Query$cart$cart$lines$edges$node$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$cart$cart$lines$edges$node$merchandise(
            $__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$merchandise) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise
    on Query$cart$cart$lines$edges$node$merchandise {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise<
          Query$cart$cart$lines$edges$node$merchandise>
      get copyWith => CopyWith$Query$cart$cart$lines$edges$node$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Query$cart$cart$lines$edges$node$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise(
    Query$cart$cart$lines$edges$node$merchandise instance,
    TRes Function(Query$cart$cart$lines$edges$node$merchandise) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$merchandise) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) =>
      _then(Query$cart$cart$lines$edges$node$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$merchandise<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant
    implements Query$cart$cart$lines$edges$node$merchandise {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.price,
    required this.title,
    required this.sellingPlanAllocations,
    required this.product,
    this.$__typename = 'ProductVariant',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$price = json['price'];
    final l$title = json['title'];
    final l$sellingPlanAllocations = json['sellingPlanAllocations'];
    final l$product = json['product'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      price: Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price
          .fromJson((l$price as Map<String, dynamic>)),
      title: (l$title as String),
      sellingPlanAllocations:
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
              .fromJson((l$sellingPlanAllocations as Map<String, dynamic>)),
      product:
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
              .fromJson((l$product as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image?
      image;

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price
      price;

  final String title;

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
      sellingPlanAllocations;

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
      product;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$price = price;
    _resultData['price'] = l$price.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    _resultData['sellingPlanAllocations'] = l$sellingPlanAllocations.toJson();
    final l$product = product;
    _resultData['product'] = l$product.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$price = price;
    final l$title = title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final l$product = product;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$price,
      l$title,
      l$sellingPlanAllocations,
      l$product,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final lOther$sellingPlanAllocations = other.sellingPlanAllocations;
    if (l$sellingPlanAllocations != lOther$sellingPlanAllocations) {
      return false;
    }
    final l$product = product;
    final lOther$product = other.product;
    if (l$product != lOther$product) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant instance,
    TRes Function(Query$cart$cart$lines$edges$node$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image? image,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price? price,
    String? title,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
      TRes> get price;
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations;
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
      TRes> get product;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant _instance;

  final TRes Function(
      Query$cart$cart$lines$edges$node$merchandise$$ProductVariant) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? price = _undefined,
    Object? title = _undefined,
    Object? sellingPlanAllocations = _undefined,
    Object? product = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image?),
        price: price == _undefined || price == null
            ? _instance.price
            : (price
                as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        sellingPlanAllocations: sellingPlanAllocations == _undefined ||
                sellingPlanAllocations == null
            ? _instance.sellingPlanAllocations
            : (sellingPlanAllocations
                as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations),
        product: product == _undefined || product == null
            ? _instance.product
            : (product
                as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
      TRes> get price {
    final local$price = _instance.price;
    return CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
        local$price, (e) => call(price: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations {
    final local$sellingPlanAllocations = _instance.sellingPlanAllocations;
    return CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
        local$sellingPlanAllocations, (e) => call(sellingPlanAllocations: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
      TRes> get product {
    final local$product = _instance.product;
    return CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
        local$product, (e) => call(product: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image? image,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price? price,
    String? title,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
          TRes>
      get price =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
          TRes>
      get sellingPlanAllocations =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
          TRes>
      get product =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
      Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price
      _instance;

  final TRes Function(
      Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$price(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations({
    required this.nodes,
    this.$__typename = 'SellingPlanAllocationConnection',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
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
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations) ||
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations;

  TRes call({
    List<Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                      Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations(
      this._res);

  TRes _res;

  call({
    List<Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      sellingPlan:
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  TRes call({
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product {
  Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product({
    required this.title,
    this.$__typename = 'Product',
  });

  factory Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product.fromJson(
      Map<String, dynamic> json) {
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
    on Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product {
  CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
    Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product;

  factory CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product;

  TRes call({
    String? title,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$merchandise$$ProductVariant$product(
      this._res);

  TRes _res;

  call({
    String? title,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$sellingPlanAllocation {
  Query$cart$cart$lines$edges$node$sellingPlanAllocation({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$sellingPlanAllocation.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$sellingPlanAllocation(
      sellingPlan:
          Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$sellingPlanAllocation) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$sellingPlanAllocation
    on Query$cart$cart$lines$edges$node$sellingPlanAllocation {
  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<
          Query$cart$cart$lines$edges$node$sellingPlanAllocation>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation(
    Query$cart$cart$lines$edges$node$sellingPlanAllocation instance,
    TRes Function(Query$cart$cart$lines$edges$node$sellingPlanAllocation) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation;

  factory CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation;

  TRes call({
    Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$sellingPlanAllocation _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$sellingPlanAllocation)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$sellingPlanAllocation(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan {
  Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan
    on Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
          Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
    Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan
      _instance;

  final TRes Function(
      Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$attributes {
  Query$cart$cart$lines$edges$node$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Query$cart$cart$lines$edges$node$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$attributes
    on Query$cart$cart$lines$edges$node$attributes {
  CopyWith$Query$cart$cart$lines$edges$node$attributes<
          Query$cart$cart$lines$edges$node$attributes>
      get copyWith => CopyWith$Query$cart$cart$lines$edges$node$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$attributes<TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$attributes(
    Query$cart$cart$lines$edges$node$attributes instance,
    TRes Function(Query$cart$cart$lines$edges$node$attributes) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$attributes;

  factory CopyWith$Query$cart$cart$lines$edges$node$attributes.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$attributes<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$attributes<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$attributes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$attributes _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$attributes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$attributes<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$attributes<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$attributes(this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine
    implements Query$cart$cart$lines$edges$node {
  Query$cart$cart$lines$edges$node$$CartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    this.sellingPlanAllocation,
    required this.attributes,
    this.$__typename = 'CartLine',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$sellingPlanAllocation = json['sellingPlanAllocation'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Query$cart$cart$lines$edges$node$$CartLine$merchandise.fromJson(
              (l$merchandise as Map<String, dynamic>)),
      sellingPlanAllocation: l$sellingPlanAllocation == null
          ? null
          : Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
              .fromJson((l$sellingPlanAllocation as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges$node$$CartLine$attributes.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise merchandise;

  final Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation?
      sellingPlanAllocation;

  final List<Query$cart$cart$lines$edges$node$$CartLine$attributes> attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$sellingPlanAllocation = sellingPlanAllocation;
    _resultData['sellingPlanAllocation'] = l$sellingPlanAllocation?.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      l$sellingPlanAllocation,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$$CartLine) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final lOther$sellingPlanAllocation = other.sellingPlanAllocation;
    if (l$sellingPlanAllocation != lOther$sellingPlanAllocation) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine
    on Query$cart$cart$lines$edges$node$$CartLine {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine<
          Query$cart$cart$lines$edges$node$$CartLine>
      get copyWith => CopyWith$Query$cart$cart$lines$edges$node$$CartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine<TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine(
    Query$cart$cart$lines$edges$node$$CartLine instance,
    TRes Function(Query$cart$cart$lines$edges$node$$CartLine) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine;

  TRes call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise? merchandise,
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$$CartLine$attributes>? attributes,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes>
      get merchandise;
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
      TRes> get sellingPlanAllocation;
  TRes attributes(
      Iterable<Query$cart$cart$lines$edges$node$$CartLine$attributes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<
                      Query$cart$cart$lines$edges$node$$CartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$$CartLine<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$$CartLine) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? sellingPlanAllocation = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$$CartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise),
        sellingPlanAllocation: sellingPlanAllocation == _undefined
            ? _instance.sellingPlanAllocation
            : (sellingPlanAllocation
                as Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation?),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes
                as List<Query$cart$cart$lines$edges$node$$CartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes>
      get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
      TRes> get sellingPlanAllocation {
    final local$sellingPlanAllocation = _instance.sellingPlanAllocation;
    return local$sellingPlanAllocation == null
        ? CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
            .stub(_then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
            local$sellingPlanAllocation, (e) => call(sellingPlanAllocation: e));
  }

  TRes attributes(
          Iterable<Query$cart$cart$lines$edges$node$$CartLine$attributes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<
                          Query$cart$cart$lines$edges$node$$CartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine<TRes>
    implements CopyWith$Query$cart$cart$lines$edges$node$$CartLine<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine(this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise? merchandise,
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$$CartLine$attributes>? attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes>
      get merchandise =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise.stub(
              _res);

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
          TRes>
      get sellingPlanAllocation =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
              .stub(_res);

  attributes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise
    implements Query$cart$cart$lines$edges$node$merchandise {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise(
      {required this.$__typename});

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$cart$cart$lines$edges$node$$CartLine$merchandise(
            $__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$$CartLine$merchandise) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise instance,
    TRes Function(Query$cart$cart$lines$edges$node$$CartLine$merchandise) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$$CartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) =>
      _then(Query$cart$cart$lines$edges$node$$CartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    implements Query$cart$cart$lines$edges$node$$CartLine$merchandise {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.price,
    required this.title,
    required this.sellingPlanAllocations,
    required this.product,
    this.$__typename = 'ProductVariant',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$price = json['price'];
    final l$title = json['title'];
    final l$sellingPlanAllocations = json['sellingPlanAllocations'];
    final l$product = json['product'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      price:
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
              .fromJson((l$price as Map<String, dynamic>)),
      title: (l$title as String),
      sellingPlanAllocations:
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
              .fromJson((l$sellingPlanAllocations as Map<String, dynamic>)),
      product:
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
              .fromJson((l$product as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
      image;

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
      price;

  final String title;

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
      sellingPlanAllocations;

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
      product;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$price = price;
    _resultData['price'] = l$price.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    _resultData['sellingPlanAllocations'] = l$sellingPlanAllocations.toJson();
    final l$product = product;
    _resultData['product'] = l$product.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$price = price;
    final l$title = title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final l$product = product;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$price,
      l$title,
      l$sellingPlanAllocations,
      l$product,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final lOther$sellingPlanAllocations = other.sellingPlanAllocations;
    if (l$sellingPlanAllocations != lOther$sellingPlanAllocations) {
      return false;
    }
    final l$product = product;
    final lOther$product = other.product;
    if (l$product != lOther$product) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price?
        price,
    String? title,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
      TRes> get price;
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations;
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
      TRes> get product;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? price = _undefined,
    Object? title = _undefined,
    Object? sellingPlanAllocations = _undefined,
    Object? product = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?),
        price: price == _undefined || price == null
            ? _instance.price
            : (price
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        sellingPlanAllocations: sellingPlanAllocations == _undefined ||
                sellingPlanAllocations == null
            ? _instance.sellingPlanAllocations
            : (sellingPlanAllocations
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations),
        product: product == _undefined || product == null
            ? _instance.product
            : (product
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
      TRes> get price {
    final local$price = _instance.price;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
        local$price, (e) => call(price: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations {
    final local$sellingPlanAllocations = _instance.sellingPlanAllocations;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
        local$sellingPlanAllocations, (e) => call(sellingPlanAllocations: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
      TRes> get product {
    final local$product = _instance.product;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
        local$product, (e) => call(product: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price?
        price,
    String? title,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
          TRes>
      get price =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
          TRes>
      get sellingPlanAllocations =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
          TRes>
      get product =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$price(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations({
    required this.nodes,
    this.$__typename = 'SellingPlanAllocationConnection',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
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
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations) ||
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations;

  TRes call({
    List<Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                      Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations(
      this._res);

  TRes _res;

  call({
    List<Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      sellingPlan:
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  TRes call({
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product {
  Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product({
    required this.title,
    this.$__typename = 'Product',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product.fromJson(
      Map<String, dynamic> json) {
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
    on Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
    Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product;

  TRes call({
    String? title,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$product(
      this._res);

  TRes _res;

  call({
    String? title,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
    implements Query$cart$cart$lines$edges$node$sellingPlanAllocation {
  Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
      sellingPlan:
          Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
    on Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
          Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation;

  TRes call({
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation
      _instance;

  final TRes Function(
      Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
    implements
        Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan {
  Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
    on Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
          Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
    Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$CartLine$attributes
    implements Query$cart$cart$lines$edges$node$attributes {
  Query$cart$cart$lines$edges$node$$CartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Query$cart$cart$lines$edges$node$$CartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$CartLine$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$$CartLine$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$CartLine$attributes
    on Query$cart$cart$lines$edges$node$$CartLine$attributes {
  CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<
          Query$cart$cart$lines$edges$node$$CartLine$attributes>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes(
    Query$cart$cart$lines$edges$node$$CartLine$attributes instance,
    TRes Function(Query$cart$cart$lines$edges$node$$CartLine$attributes) then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes;

  factory CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes<TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$CartLine$attributes _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$$CartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$$CartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$CartLine$attributes<TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$CartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine
    implements Query$cart$cart$lines$edges$node {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    this.sellingPlanAllocation,
    required this.attributes,
    this.$__typename = 'ComponentizableCartLine',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$sellingPlanAllocation = json['sellingPlanAllocation'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .fromJson((l$merchandise as Map<String, dynamic>)),
      sellingPlanAllocation: l$sellingPlanAllocation == null
          ? null
          : Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
              .fromJson((l$sellingPlanAllocation as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      merchandise;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation?
      sellingPlanAllocation;

  final List<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>
      attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$sellingPlanAllocation = sellingPlanAllocation;
    _resultData['sellingPlanAllocation'] = l$sellingPlanAllocation?.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      l$sellingPlanAllocation,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$lines$edges$node$$ComponentizableCartLine) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$sellingPlanAllocation = sellingPlanAllocation;
    final lOther$sellingPlanAllocation = other.sellingPlanAllocation;
    if (l$sellingPlanAllocation != lOther$sellingPlanAllocation) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine instance,
    TRes Function(Query$cart$cart$lines$edges$node$$ComponentizableCartLine)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine;

  TRes call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise;
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
      TRes> get sellingPlanAllocation;
  TRes attributes(
      Iterable<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                      Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine _instance;

  final TRes Function(Query$cart$cart$lines$edges$node$$ComponentizableCartLine)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? sellingPlanAllocation = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise),
        sellingPlanAllocation: sellingPlanAllocation == _undefined
            ? _instance.sellingPlanAllocation
            : (sellingPlanAllocation
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation?),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
      TRes> get sellingPlanAllocation {
    final local$sellingPlanAllocation = _instance.sellingPlanAllocation;
    return local$sellingPlanAllocation == null
        ? CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
            .stub(_then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
            local$sellingPlanAllocation, (e) => call(sellingPlanAllocation: e));
  }

  TRes attributes(
          Iterable<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation?
        sellingPlanAllocation,
    List<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
          TRes>
      get sellingPlanAllocation =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
              .stub(_res);

  attributes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    implements Query$cart$cart$lines$edges$node$merchandise {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      {required this.$__typename});

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
            $__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    implements
        Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.price,
    required this.title,
    required this.sellingPlanAllocations,
    required this.product,
    this.$__typename = 'ProductVariant',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$price = json['price'];
    final l$title = json['title'];
    final l$sellingPlanAllocations = json['sellingPlanAllocations'];
    final l$product = json['product'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      price:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
              .fromJson((l$price as Map<String, dynamic>)),
      title: (l$title as String),
      sellingPlanAllocations:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
              .fromJson((l$sellingPlanAllocations as Map<String, dynamic>)),
      product:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
              .fromJson((l$product as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
      image;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
      price;

  final String title;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
      sellingPlanAllocations;

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
      product;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$price = price;
    _resultData['price'] = l$price.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    _resultData['sellingPlanAllocations'] = l$sellingPlanAllocations.toJson();
    final l$product = product;
    _resultData['product'] = l$product.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$price = price;
    final l$title = title;
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final l$product = product;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$price,
      l$title,
      l$sellingPlanAllocations,
      l$product,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$sellingPlanAllocations = sellingPlanAllocations;
    final lOther$sellingPlanAllocations = other.sellingPlanAllocations;
    if (l$sellingPlanAllocations != lOther$sellingPlanAllocations) {
      return false;
    }
    final l$product = product;
    final lOther$product = other.product;
    if (l$product != lOther$product) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price?
        price,
    String? title,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
      TRes> get price;
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations;
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
      TRes> get product;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? price = _undefined,
    Object? title = _undefined,
    Object? sellingPlanAllocations = _undefined,
    Object? product = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?),
        price: price == _undefined || price == null
            ? _instance.price
            : (price
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        sellingPlanAllocations: sellingPlanAllocations == _undefined ||
                sellingPlanAllocations == null
            ? _instance.sellingPlanAllocations
            : (sellingPlanAllocations
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations),
        product: product == _undefined || product == null
            ? _instance.product
            : (product
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
      TRes> get price {
    final local$price = _instance.price;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
        local$price, (e) => call(price: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
      TRes> get sellingPlanAllocations {
    final local$sellingPlanAllocations = _instance.sellingPlanAllocations;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
        local$sellingPlanAllocations, (e) => call(sellingPlanAllocations: e));
  }

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
      TRes> get product {
    final local$product = _instance.product;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
        local$product, (e) => call(product: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price?
        price,
    String? title,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations?
        sellingPlanAllocations,
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product?
        product,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
          TRes>
      get price =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
          TRes>
      get sellingPlanAllocations =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
              .stub(_res);

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
          TRes>
      get product =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$price(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations({
    required this.nodes,
    this.$__typename = 'SellingPlanAllocationConnection',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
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
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations) ||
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations;

  TRes call({
    List<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
              Iterable<
                  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                      Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
                          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations(
      this._res);

  TRes _res;

  call({
    List<Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      sellingPlan:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes;

  TRes call({
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$sellingPlanAllocations$nodes$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product({
    required this.title,
    this.$__typename = 'Product',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product.fromJson(
      Map<String, dynamic> json) {
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product;

  TRes call({
    String? title,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$product(
      this._res);

  TRes _res;

  call({
    String? title,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
    implements Query$cart$cart$lines$edges$node$sellingPlanAllocation {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation({
    required this.sellingPlan,
    this.$__typename = 'SellingPlanAllocation',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlan = json['sellingPlan'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
      sellingPlan:
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
              .fromJson((l$sellingPlan as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
      sellingPlan;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlan = sellingPlan;
    _resultData['sellingPlan'] = l$sellingPlan.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlan = sellingPlan;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlan,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlan = sellingPlan;
    final lOther$sellingPlan = other.sellingPlan;
    if (l$sellingPlan != lOther$sellingPlan) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation;

  TRes call({
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan;
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlan = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
        sellingPlan: sellingPlan == _undefined || sellingPlan == null
            ? _instance.sellingPlan
            : (sellingPlan
                as Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
      TRes> get sellingPlan {
    final local$sellingPlan = _instance.sellingPlan;
    return CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
        local$sellingPlan, (e) => call(sellingPlan: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation(
      this._res);

  TRes _res;

  call({
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan?
        sellingPlan,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
          TRes>
      get sellingPlan =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
              .stub(_res);
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
    implements
        Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan({
    required this.id,
    required this.name,
    this.$__typename = 'SellingPlan',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
      id: (l$id as String),
      name: (l$name as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan;

  TRes call({
    String? id,
    String? name,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$sellingPlanAllocation$sellingPlan(
      this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes
    implements Query$cart$cart$lines$edges$node$attributes {
  Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes
    on Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes {
  CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes>
      get copyWith =>
          CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
    TRes> {
  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes
        instance,
    TRes Function(
            Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes)
        then,
  ) = _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  factory CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes
      _instance;

  final TRes Function(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$lines$edges$node$$ComponentizableCartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$attributes {
  Query$cart$cart$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Query$cart$cart$attributes.fromJson(Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Query$cart$cart$attributes
    on Query$cart$cart$attributes {
  CopyWith$Query$cart$cart$attributes<Query$cart$cart$attributes>
      get copyWith => CopyWith$Query$cart$cart$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$attributes<TRes> {
  factory CopyWith$Query$cart$cart$attributes(
    Query$cart$cart$attributes instance,
    TRes Function(Query$cart$cart$attributes) then,
  ) = _CopyWithImpl$Query$cart$cart$attributes;

  factory CopyWith$Query$cart$cart$attributes.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$attributes<TRes>
    implements CopyWith$Query$cart$cart$attributes<TRes> {
  _CopyWithImpl$Query$cart$cart$attributes(
    this._instance,
    this._then,
  );

  final Query$cart$cart$attributes _instance;

  final TRes Function(Query$cart$cart$attributes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$attributes<TRes>
    implements CopyWith$Query$cart$cart$attributes<TRes> {
  _CopyWithStubImpl$Query$cart$cart$attributes(this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$buyerIdentity {
  Query$cart$cart$buyerIdentity({
    this.email,
    this.phone,
    this.customer,
    this.countryCode,
    required this.deliveryAddressPreferences,
    this.$__typename = 'CartBuyerIdentity',
  });

  factory Query$cart$cart$buyerIdentity.fromJson(Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$phone = json['phone'];
    final l$customer = json['customer'];
    final l$countryCode = json['countryCode'];
    final l$deliveryAddressPreferences = json['deliveryAddressPreferences'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$buyerIdentity(
      email: (l$email as String?),
      phone: (l$phone as String?),
      customer: l$customer == null
          ? null
          : Query$cart$cart$buyerIdentity$customer.fromJson(
              (l$customer as Map<String, dynamic>)),
      countryCode: l$countryCode == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCode as String)),
      deliveryAddressPreferences: (l$deliveryAddressPreferences
              as List<dynamic>)
          .map((e) =>
              Query$cart$cart$buyerIdentity$deliveryAddressPreferences.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? phone;

  final Query$cart$cart$buyerIdentity$customer? customer;

  final Enum$CountryCode? countryCode;

  final List<Query$cart$cart$buyerIdentity$deliveryAddressPreferences>
      deliveryAddressPreferences;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$customer = customer;
    _resultData['customer'] = l$customer?.toJson();
    final l$countryCode = countryCode;
    _resultData['countryCode'] =
        l$countryCode == null ? null : toJson$Enum$CountryCode(l$countryCode);
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    _resultData['deliveryAddressPreferences'] =
        l$deliveryAddressPreferences.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$phone = phone;
    final l$customer = customer;
    final l$countryCode = countryCode;
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$phone,
      l$customer,
      l$countryCode,
      Object.hashAll(l$deliveryAddressPreferences.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$buyerIdentity) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
      return false;
    }
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (l$countryCode != lOther$countryCode) {
      return false;
    }
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final lOther$deliveryAddressPreferences = other.deliveryAddressPreferences;
    if (l$deliveryAddressPreferences.length !=
        lOther$deliveryAddressPreferences.length) {
      return false;
    }
    for (int i = 0; i < l$deliveryAddressPreferences.length; i++) {
      final l$deliveryAddressPreferences$entry =
          l$deliveryAddressPreferences[i];
      final lOther$deliveryAddressPreferences$entry =
          lOther$deliveryAddressPreferences[i];
      if (l$deliveryAddressPreferences$entry !=
          lOther$deliveryAddressPreferences$entry) {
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

extension UtilityExtension$Query$cart$cart$buyerIdentity
    on Query$cart$cart$buyerIdentity {
  CopyWith$Query$cart$cart$buyerIdentity<Query$cart$cart$buyerIdentity>
      get copyWith => CopyWith$Query$cart$cart$buyerIdentity(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$buyerIdentity<TRes> {
  factory CopyWith$Query$cart$cart$buyerIdentity(
    Query$cart$cart$buyerIdentity instance,
    TRes Function(Query$cart$cart$buyerIdentity) then,
  ) = _CopyWithImpl$Query$cart$cart$buyerIdentity;

  factory CopyWith$Query$cart$cart$buyerIdentity.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$buyerIdentity;

  TRes call({
    String? email,
    String? phone,
    Query$cart$cart$buyerIdentity$customer? customer,
    Enum$CountryCode? countryCode,
    List<Query$cart$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> get customer;
  TRes deliveryAddressPreferences(
      Iterable<Query$cart$cart$buyerIdentity$deliveryAddressPreferences> Function(
              Iterable<
                  CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
                      Query$cart$cart$buyerIdentity$deliveryAddressPreferences>>)
          _fn);
}

class _CopyWithImpl$Query$cart$cart$buyerIdentity<TRes>
    implements CopyWith$Query$cart$cart$buyerIdentity<TRes> {
  _CopyWithImpl$Query$cart$cart$buyerIdentity(
    this._instance,
    this._then,
  );

  final Query$cart$cart$buyerIdentity _instance;

  final TRes Function(Query$cart$cart$buyerIdentity) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? customer = _undefined,
    Object? countryCode = _undefined,
    Object? deliveryAddressPreferences = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$buyerIdentity(
        email: email == _undefined ? _instance.email : (email as String?),
        phone: phone == _undefined ? _instance.phone : (phone as String?),
        customer: customer == _undefined
            ? _instance.customer
            : (customer as Query$cart$cart$buyerIdentity$customer?),
        countryCode: countryCode == _undefined
            ? _instance.countryCode
            : (countryCode as Enum$CountryCode?),
        deliveryAddressPreferences: deliveryAddressPreferences == _undefined ||
                deliveryAddressPreferences == null
            ? _instance.deliveryAddressPreferences
            : (deliveryAddressPreferences as List<
                Query$cart$cart$buyerIdentity$deliveryAddressPreferences>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Query$cart$cart$buyerIdentity$customer.stub(_then(_instance))
        : CopyWith$Query$cart$cart$buyerIdentity$customer(
            local$customer, (e) => call(customer: e));
  }

  TRes deliveryAddressPreferences(
          Iterable<Query$cart$cart$buyerIdentity$deliveryAddressPreferences> Function(
                  Iterable<
                      CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
                          Query$cart$cart$buyerIdentity$deliveryAddressPreferences>>)
              _fn) =>
      call(
          deliveryAddressPreferences: _fn(_instance.deliveryAddressPreferences
              .map((e) =>
                  CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$cart$cart$buyerIdentity<TRes>
    implements CopyWith$Query$cart$cart$buyerIdentity<TRes> {
  _CopyWithStubImpl$Query$cart$cart$buyerIdentity(this._res);

  TRes _res;

  call({
    String? email,
    String? phone,
    Query$cart$cart$buyerIdentity$customer? customer,
    Enum$CountryCode? countryCode,
    List<Query$cart$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> get customer =>
      CopyWith$Query$cart$cart$buyerIdentity$customer.stub(_res);

  deliveryAddressPreferences(_fn) => _res;
}

class Query$cart$cart$buyerIdentity$customer {
  Query$cart$cart$buyerIdentity$customer({
    required this.id,
    this.$__typename = 'Customer',
  });

  factory Query$cart$cart$buyerIdentity$customer.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$buyerIdentity$customer(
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
    if (!(other is Query$cart$cart$buyerIdentity$customer) ||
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

extension UtilityExtension$Query$cart$cart$buyerIdentity$customer
    on Query$cart$cart$buyerIdentity$customer {
  CopyWith$Query$cart$cart$buyerIdentity$customer<
          Query$cart$cart$buyerIdentity$customer>
      get copyWith => CopyWith$Query$cart$cart$buyerIdentity$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> {
  factory CopyWith$Query$cart$cart$buyerIdentity$customer(
    Query$cart$cart$buyerIdentity$customer instance,
    TRes Function(Query$cart$cart$buyerIdentity$customer) then,
  ) = _CopyWithImpl$Query$cart$cart$buyerIdentity$customer;

  factory CopyWith$Query$cart$cart$buyerIdentity$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$buyerIdentity$customer;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$buyerIdentity$customer<TRes>
    implements CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> {
  _CopyWithImpl$Query$cart$cart$buyerIdentity$customer(
    this._instance,
    this._then,
  );

  final Query$cart$cart$buyerIdentity$customer _instance;

  final TRes Function(Query$cart$cart$buyerIdentity$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$buyerIdentity$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$buyerIdentity$customer<TRes>
    implements CopyWith$Query$cart$cart$buyerIdentity$customer<TRes> {
  _CopyWithStubImpl$Query$cart$cart$buyerIdentity$customer(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$buyerIdentity$deliveryAddressPreferences {
  Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
      {required this.$__typename});

  factory Query$cart$cart$buyerIdentity$deliveryAddressPreferences.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "MailingAddress":
        return Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
            $__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$buyerIdentity$deliveryAddressPreferences) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$cart$cart$buyerIdentity$deliveryAddressPreferences
    on Query$cart$cart$buyerIdentity$deliveryAddressPreferences {
  CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
          Query$cart$cart$buyerIdentity$deliveryAddressPreferences>
      get copyWith =>
          CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        return mailingAddress(this
            as Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)?
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        if (mailingAddress != null) {
          return mailingAddress(this
              as Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
    TRes> {
  factory CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
    Query$cart$cart$buyerIdentity$deliveryAddressPreferences instance,
    TRes Function(Query$cart$cart$buyerIdentity$deliveryAddressPreferences)
        then,
  ) = _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences;

  factory CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
    this._instance,
    this._then,
  );

  final Query$cart$cart$buyerIdentity$deliveryAddressPreferences _instance;

  final TRes Function(Query$cart$cart$buyerIdentity$deliveryAddressPreferences)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) =>
      _then(Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    implements Query$cart$cart$buyerIdentity$deliveryAddressPreferences {
  Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress({
    this.address1,
    this.address2,
    this.city,
    this.provinceCode,
    this.countryCodeV2,
    this.zip,
    this.$__typename = 'MailingAddress',
  });

  factory Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$address2 = json['address2'];
    final l$city = json['city'];
    final l$provinceCode = json['provinceCode'];
    final l$countryCodeV2 = json['countryCodeV2'];
    final l$zip = json['zip'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
      address1: (l$address1 as String?),
      address2: (l$address2 as String?),
      city: (l$city as String?),
      provinceCode: (l$provinceCode as String?),
      countryCodeV2: l$countryCodeV2 == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCodeV2 as String)),
      zip: (l$zip as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? address1;

  final String? address2;

  final String? city;

  final String? provinceCode;

  final Enum$CountryCode? countryCodeV2;

  final String? zip;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address1 = address1;
    _resultData['address1'] = l$address1;
    final l$address2 = address2;
    _resultData['address2'] = l$address2;
    final l$city = city;
    _resultData['city'] = l$city;
    final l$provinceCode = provinceCode;
    _resultData['provinceCode'] = l$provinceCode;
    final l$countryCodeV2 = countryCodeV2;
    _resultData['countryCodeV2'] = l$countryCodeV2 == null
        ? null
        : toJson$Enum$CountryCode(l$countryCodeV2);
    final l$zip = zip;
    _resultData['zip'] = l$zip;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address1 = address1;
    final l$address2 = address2;
    final l$city = city;
    final l$provinceCode = provinceCode;
    final l$countryCodeV2 = countryCodeV2;
    final l$zip = zip;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address1,
      l$address2,
      l$city,
      l$provinceCode,
      l$countryCodeV2,
      l$zip,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address1 = address1;
    final lOther$address1 = other.address1;
    if (l$address1 != lOther$address1) {
      return false;
    }
    final l$address2 = address2;
    final lOther$address2 = other.address2;
    if (l$address2 != lOther$address2) {
      return false;
    }
    final l$city = city;
    final lOther$city = other.city;
    if (l$city != lOther$city) {
      return false;
    }
    final l$provinceCode = provinceCode;
    final lOther$provinceCode = other.provinceCode;
    if (l$provinceCode != lOther$provinceCode) {
      return false;
    }
    final l$countryCodeV2 = countryCodeV2;
    final lOther$countryCodeV2 = other.countryCodeV2;
    if (l$countryCodeV2 != lOther$countryCodeV2) {
      return false;
    }
    final l$zip = zip;
    final lOther$zip = other.zip;
    if (l$zip != lOther$zip) {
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

extension UtilityExtension$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    on Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress {
  CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
          Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress>
      get copyWith =>
          CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
    TRes> {
  factory CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
        instance,
    TRes Function(
            Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        then,
  ) = _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

  factory CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.stub(
          TRes res) =
      _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

  TRes call({
    String? address1,
    String? address2,
    String? city,
    String? provinceCode,
    Enum$CountryCode? countryCodeV2,
    String? zip,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    this._instance,
    this._then,
  );

  final Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
      _instance;

  final TRes Function(
          Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? address2 = _undefined,
    Object? city = _undefined,
    Object? provinceCode = _undefined,
    Object? countryCodeV2 = _undefined,
    Object? zip = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
        address1:
            address1 == _undefined ? _instance.address1 : (address1 as String?),
        address2:
            address2 == _undefined ? _instance.address2 : (address2 as String?),
        city: city == _undefined ? _instance.city : (city as String?),
        provinceCode: provinceCode == _undefined
            ? _instance.provinceCode
            : (provinceCode as String?),
        countryCodeV2: countryCodeV2 == _undefined
            ? _instance.countryCodeV2
            : (countryCodeV2 as Enum$CountryCode?),
        zip: zip == _undefined ? _instance.zip : (zip as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithStubImpl$Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
      this._res);

  TRes _res;

  call({
    String? address1,
    String? address2,
    String? city,
    String? provinceCode,
    Enum$CountryCode? countryCodeV2,
    String? zip,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$cost {
  Query$cart$cart$cost({
    required this.totalAmount,
    required this.subtotalAmount,
    this.totalTaxAmount,
    this.totalDutyAmount,
    this.$__typename = 'CartCost',
  });

  factory Query$cart$cart$cost.fromJson(Map<String, dynamic> json) {
    final l$totalAmount = json['totalAmount'];
    final l$subtotalAmount = json['subtotalAmount'];
    final l$totalTaxAmount = json['totalTaxAmount'];
    final l$totalDutyAmount = json['totalDutyAmount'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$cost(
      totalAmount: Query$cart$cart$cost$totalAmount.fromJson(
          (l$totalAmount as Map<String, dynamic>)),
      subtotalAmount: Query$cart$cart$cost$subtotalAmount.fromJson(
          (l$subtotalAmount as Map<String, dynamic>)),
      totalTaxAmount: l$totalTaxAmount == null
          ? null
          : Query$cart$cart$cost$totalTaxAmount.fromJson(
              (l$totalTaxAmount as Map<String, dynamic>)),
      totalDutyAmount: l$totalDutyAmount == null
          ? null
          : Query$cart$cart$cost$totalDutyAmount.fromJson(
              (l$totalDutyAmount as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$cart$cart$cost$totalAmount totalAmount;

  final Query$cart$cart$cost$subtotalAmount subtotalAmount;

  final Query$cart$cart$cost$totalTaxAmount? totalTaxAmount;

  final Query$cart$cart$cost$totalDutyAmount? totalDutyAmount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$totalAmount = totalAmount;
    _resultData['totalAmount'] = l$totalAmount.toJson();
    final l$subtotalAmount = subtotalAmount;
    _resultData['subtotalAmount'] = l$subtotalAmount.toJson();
    final l$totalTaxAmount = totalTaxAmount;
    _resultData['totalTaxAmount'] = l$totalTaxAmount?.toJson();
    final l$totalDutyAmount = totalDutyAmount;
    _resultData['totalDutyAmount'] = l$totalDutyAmount?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$totalAmount = totalAmount;
    final l$subtotalAmount = subtotalAmount;
    final l$totalTaxAmount = totalTaxAmount;
    final l$totalDutyAmount = totalDutyAmount;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$totalAmount,
      l$subtotalAmount,
      l$totalTaxAmount,
      l$totalDutyAmount,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$cost) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$totalAmount = totalAmount;
    final lOther$totalAmount = other.totalAmount;
    if (l$totalAmount != lOther$totalAmount) {
      return false;
    }
    final l$subtotalAmount = subtotalAmount;
    final lOther$subtotalAmount = other.subtotalAmount;
    if (l$subtotalAmount != lOther$subtotalAmount) {
      return false;
    }
    final l$totalTaxAmount = totalTaxAmount;
    final lOther$totalTaxAmount = other.totalTaxAmount;
    if (l$totalTaxAmount != lOther$totalTaxAmount) {
      return false;
    }
    final l$totalDutyAmount = totalDutyAmount;
    final lOther$totalDutyAmount = other.totalDutyAmount;
    if (l$totalDutyAmount != lOther$totalDutyAmount) {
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

extension UtilityExtension$Query$cart$cart$cost on Query$cart$cart$cost {
  CopyWith$Query$cart$cart$cost<Query$cart$cart$cost> get copyWith =>
      CopyWith$Query$cart$cart$cost(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$cart$cart$cost<TRes> {
  factory CopyWith$Query$cart$cart$cost(
    Query$cart$cart$cost instance,
    TRes Function(Query$cart$cart$cost) then,
  ) = _CopyWithImpl$Query$cart$cart$cost;

  factory CopyWith$Query$cart$cart$cost.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$cost;

  TRes call({
    Query$cart$cart$cost$totalAmount? totalAmount,
    Query$cart$cart$cost$subtotalAmount? subtotalAmount,
    Query$cart$cart$cost$totalTaxAmount? totalTaxAmount,
    Query$cart$cart$cost$totalDutyAmount? totalDutyAmount,
    String? $__typename,
  });
  CopyWith$Query$cart$cart$cost$totalAmount<TRes> get totalAmount;
  CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> get subtotalAmount;
  CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> get totalTaxAmount;
  CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> get totalDutyAmount;
}

class _CopyWithImpl$Query$cart$cart$cost<TRes>
    implements CopyWith$Query$cart$cart$cost<TRes> {
  _CopyWithImpl$Query$cart$cart$cost(
    this._instance,
    this._then,
  );

  final Query$cart$cart$cost _instance;

  final TRes Function(Query$cart$cart$cost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? totalAmount = _undefined,
    Object? subtotalAmount = _undefined,
    Object? totalTaxAmount = _undefined,
    Object? totalDutyAmount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$cost(
        totalAmount: totalAmount == _undefined || totalAmount == null
            ? _instance.totalAmount
            : (totalAmount as Query$cart$cart$cost$totalAmount),
        subtotalAmount: subtotalAmount == _undefined || subtotalAmount == null
            ? _instance.subtotalAmount
            : (subtotalAmount as Query$cart$cart$cost$subtotalAmount),
        totalTaxAmount: totalTaxAmount == _undefined
            ? _instance.totalTaxAmount
            : (totalTaxAmount as Query$cart$cart$cost$totalTaxAmount?),
        totalDutyAmount: totalDutyAmount == _undefined
            ? _instance.totalDutyAmount
            : (totalDutyAmount as Query$cart$cart$cost$totalDutyAmount?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$cart$cart$cost$totalAmount<TRes> get totalAmount {
    final local$totalAmount = _instance.totalAmount;
    return CopyWith$Query$cart$cart$cost$totalAmount(
        local$totalAmount, (e) => call(totalAmount: e));
  }

  CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> get subtotalAmount {
    final local$subtotalAmount = _instance.subtotalAmount;
    return CopyWith$Query$cart$cart$cost$subtotalAmount(
        local$subtotalAmount, (e) => call(subtotalAmount: e));
  }

  CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> get totalTaxAmount {
    final local$totalTaxAmount = _instance.totalTaxAmount;
    return local$totalTaxAmount == null
        ? CopyWith$Query$cart$cart$cost$totalTaxAmount.stub(_then(_instance))
        : CopyWith$Query$cart$cart$cost$totalTaxAmount(
            local$totalTaxAmount, (e) => call(totalTaxAmount: e));
  }

  CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> get totalDutyAmount {
    final local$totalDutyAmount = _instance.totalDutyAmount;
    return local$totalDutyAmount == null
        ? CopyWith$Query$cart$cart$cost$totalDutyAmount.stub(_then(_instance))
        : CopyWith$Query$cart$cart$cost$totalDutyAmount(
            local$totalDutyAmount, (e) => call(totalDutyAmount: e));
  }
}

class _CopyWithStubImpl$Query$cart$cart$cost<TRes>
    implements CopyWith$Query$cart$cart$cost<TRes> {
  _CopyWithStubImpl$Query$cart$cart$cost(this._res);

  TRes _res;

  call({
    Query$cart$cart$cost$totalAmount? totalAmount,
    Query$cart$cart$cost$subtotalAmount? subtotalAmount,
    Query$cart$cart$cost$totalTaxAmount? totalTaxAmount,
    Query$cart$cart$cost$totalDutyAmount? totalDutyAmount,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$cart$cart$cost$totalAmount<TRes> get totalAmount =>
      CopyWith$Query$cart$cart$cost$totalAmount.stub(_res);

  CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> get subtotalAmount =>
      CopyWith$Query$cart$cart$cost$subtotalAmount.stub(_res);

  CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> get totalTaxAmount =>
      CopyWith$Query$cart$cart$cost$totalTaxAmount.stub(_res);

  CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> get totalDutyAmount =>
      CopyWith$Query$cart$cart$cost$totalDutyAmount.stub(_res);
}

class Query$cart$cart$cost$totalAmount {
  Query$cart$cart$cost$totalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$cost$totalAmount.fromJson(Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$cost$totalAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$cost$totalAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$cost$totalAmount
    on Query$cart$cart$cost$totalAmount {
  CopyWith$Query$cart$cart$cost$totalAmount<Query$cart$cart$cost$totalAmount>
      get copyWith => CopyWith$Query$cart$cart$cost$totalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$cost$totalAmount<TRes> {
  factory CopyWith$Query$cart$cart$cost$totalAmount(
    Query$cart$cart$cost$totalAmount instance,
    TRes Function(Query$cart$cart$cost$totalAmount) then,
  ) = _CopyWithImpl$Query$cart$cart$cost$totalAmount;

  factory CopyWith$Query$cart$cart$cost$totalAmount.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$cost$totalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$cost$totalAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalAmount<TRes> {
  _CopyWithImpl$Query$cart$cart$cost$totalAmount(
    this._instance,
    this._then,
  );

  final Query$cart$cart$cost$totalAmount _instance;

  final TRes Function(Query$cart$cart$cost$totalAmount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$cost$totalAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$cost$totalAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalAmount<TRes> {
  _CopyWithStubImpl$Query$cart$cart$cost$totalAmount(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$cost$subtotalAmount {
  Query$cart$cart$cost$subtotalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$cost$subtotalAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$cost$subtotalAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$cost$subtotalAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$cost$subtotalAmount
    on Query$cart$cart$cost$subtotalAmount {
  CopyWith$Query$cart$cart$cost$subtotalAmount<
          Query$cart$cart$cost$subtotalAmount>
      get copyWith => CopyWith$Query$cart$cart$cost$subtotalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> {
  factory CopyWith$Query$cart$cart$cost$subtotalAmount(
    Query$cart$cart$cost$subtotalAmount instance,
    TRes Function(Query$cart$cart$cost$subtotalAmount) then,
  ) = _CopyWithImpl$Query$cart$cart$cost$subtotalAmount;

  factory CopyWith$Query$cart$cart$cost$subtotalAmount.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$cost$subtotalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$cost$subtotalAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> {
  _CopyWithImpl$Query$cart$cart$cost$subtotalAmount(
    this._instance,
    this._then,
  );

  final Query$cart$cart$cost$subtotalAmount _instance;

  final TRes Function(Query$cart$cart$cost$subtotalAmount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$cost$subtotalAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$cost$subtotalAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$subtotalAmount<TRes> {
  _CopyWithStubImpl$Query$cart$cart$cost$subtotalAmount(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$cost$totalTaxAmount {
  Query$cart$cart$cost$totalTaxAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$cost$totalTaxAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$cost$totalTaxAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$cost$totalTaxAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$cost$totalTaxAmount
    on Query$cart$cart$cost$totalTaxAmount {
  CopyWith$Query$cart$cart$cost$totalTaxAmount<
          Query$cart$cart$cost$totalTaxAmount>
      get copyWith => CopyWith$Query$cart$cart$cost$totalTaxAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> {
  factory CopyWith$Query$cart$cart$cost$totalTaxAmount(
    Query$cart$cart$cost$totalTaxAmount instance,
    TRes Function(Query$cart$cart$cost$totalTaxAmount) then,
  ) = _CopyWithImpl$Query$cart$cart$cost$totalTaxAmount;

  factory CopyWith$Query$cart$cart$cost$totalTaxAmount.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$cost$totalTaxAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$cost$totalTaxAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> {
  _CopyWithImpl$Query$cart$cart$cost$totalTaxAmount(
    this._instance,
    this._then,
  );

  final Query$cart$cart$cost$totalTaxAmount _instance;

  final TRes Function(Query$cart$cart$cost$totalTaxAmount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$cost$totalTaxAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$cost$totalTaxAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalTaxAmount<TRes> {
  _CopyWithStubImpl$Query$cart$cart$cost$totalTaxAmount(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$cart$cart$cost$totalDutyAmount {
  Query$cart$cart$cost$totalDutyAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$cart$cart$cost$totalDutyAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$cart$cart$cost$totalDutyAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$cart$cart$cost$totalDutyAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Query$cart$cart$cost$totalDutyAmount
    on Query$cart$cart$cost$totalDutyAmount {
  CopyWith$Query$cart$cart$cost$totalDutyAmount<
          Query$cart$cart$cost$totalDutyAmount>
      get copyWith => CopyWith$Query$cart$cart$cost$totalDutyAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> {
  factory CopyWith$Query$cart$cart$cost$totalDutyAmount(
    Query$cart$cart$cost$totalDutyAmount instance,
    TRes Function(Query$cart$cart$cost$totalDutyAmount) then,
  ) = _CopyWithImpl$Query$cart$cart$cost$totalDutyAmount;

  factory CopyWith$Query$cart$cart$cost$totalDutyAmount.stub(TRes res) =
      _CopyWithStubImpl$Query$cart$cart$cost$totalDutyAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$cart$cart$cost$totalDutyAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> {
  _CopyWithImpl$Query$cart$cart$cost$totalDutyAmount(
    this._instance,
    this._then,
  );

  final Query$cart$cart$cost$totalDutyAmount _instance;

  final TRes Function(Query$cart$cart$cost$totalDutyAmount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$cart$cart$cost$totalDutyAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$cart$cart$cost$totalDutyAmount<TRes>
    implements CopyWith$Query$cart$cart$cost$totalDutyAmount<TRes> {
  _CopyWithStubImpl$Query$cart$cart$cost$totalDutyAmount(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}
