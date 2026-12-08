import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$Subscription {
  factory Variables$Query$Subscription({required String id}) =>
      Variables$Query$Subscription._({
        r'id': id,
      });

  Variables$Query$Subscription._(this._$data);

  factory Variables$Query$Subscription.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$Subscription._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$Subscription<Variables$Query$Subscription>
      get copyWith => CopyWith$Variables$Query$Subscription(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$Subscription) ||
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

abstract class CopyWith$Variables$Query$Subscription<TRes> {
  factory CopyWith$Variables$Query$Subscription(
    Variables$Query$Subscription instance,
    TRes Function(Variables$Query$Subscription) then,
  ) = _CopyWithImpl$Variables$Query$Subscription;

  factory CopyWith$Variables$Query$Subscription.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$Subscription;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$Subscription<TRes>
    implements CopyWith$Variables$Query$Subscription<TRes> {
  _CopyWithImpl$Variables$Query$Subscription(
    this._instance,
    this._then,
  );

  final Variables$Query$Subscription _instance;

  final TRes Function(Variables$Query$Subscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(Variables$Query$Subscription._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$Subscription<TRes>
    implements CopyWith$Variables$Query$Subscription<TRes> {
  _CopyWithStubImpl$Variables$Query$Subscription(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$Subscription {
  Query$Subscription({
    this.subscriptionContract,
    this.$__typename = 'QueryRoot',
  });

  factory Query$Subscription.fromJson(Map<String, dynamic> json) {
    final l$subscriptionContract = json['subscriptionContract'];
    final l$$__typename = json['__typename'];
    return Query$Subscription(
      subscriptionContract: l$subscriptionContract == null
          ? null
          : Query$Subscription$subscriptionContract.fromJson(
              (l$subscriptionContract as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Subscription$subscriptionContract? subscriptionContract;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionContract = subscriptionContract;
    _resultData['subscriptionContract'] = l$subscriptionContract?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionContract = subscriptionContract;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionContract,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionContract = subscriptionContract;
    final lOther$subscriptionContract = other.subscriptionContract;
    if (l$subscriptionContract != lOther$subscriptionContract) {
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

extension UtilityExtension$Query$Subscription on Query$Subscription {
  CopyWith$Query$Subscription<Query$Subscription> get copyWith =>
      CopyWith$Query$Subscription(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Subscription<TRes> {
  factory CopyWith$Query$Subscription(
    Query$Subscription instance,
    TRes Function(Query$Subscription) then,
  ) = _CopyWithImpl$Query$Subscription;

  factory CopyWith$Query$Subscription.stub(TRes res) =
      _CopyWithStubImpl$Query$Subscription;

  TRes call({
    Query$Subscription$subscriptionContract? subscriptionContract,
    String? $__typename,
  });
  CopyWith$Query$Subscription$subscriptionContract<TRes>
      get subscriptionContract;
}

class _CopyWithImpl$Query$Subscription<TRes>
    implements CopyWith$Query$Subscription<TRes> {
  _CopyWithImpl$Query$Subscription(
    this._instance,
    this._then,
  );

  final Query$Subscription _instance;

  final TRes Function(Query$Subscription) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionContract = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription(
        subscriptionContract: subscriptionContract == _undefined
            ? _instance.subscriptionContract
            : (subscriptionContract
                as Query$Subscription$subscriptionContract?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Subscription$subscriptionContract<TRes>
      get subscriptionContract {
    final local$subscriptionContract = _instance.subscriptionContract;
    return local$subscriptionContract == null
        ? CopyWith$Query$Subscription$subscriptionContract.stub(
            _then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract(
            local$subscriptionContract, (e) => call(subscriptionContract: e));
  }
}

class _CopyWithStubImpl$Query$Subscription<TRes>
    implements CopyWith$Query$Subscription<TRes> {
  _CopyWithStubImpl$Query$Subscription(this._res);

  TRes _res;

  call({
    Query$Subscription$subscriptionContract? subscriptionContract,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract<TRes>
      get subscriptionContract =>
          CopyWith$Query$Subscription$subscriptionContract.stub(_res);
}

const documentNodeQuerySubscription = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'Subscription'),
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
        name: NameNode(value: 'subscriptionContract'),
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
            name: NameNode(value: 'deliveryPolicy'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'interval'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'intervalCount'),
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
            name: NameNode(value: 'createdAt'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'billingPolicy'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'interval'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'intervalCount'),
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
                value: IntValueNode(value: '10'),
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
                    name: NameNode(value: 'originTime'),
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
                    name: NameNode(value: 'completedAt'),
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
                    name: NameNode(value: 'errorCode'),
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
            name: NameNode(value: 'id'),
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
            name: NameNode(value: 'lineCount'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'deliveryPrice'),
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
            name: NameNode(value: 'orders'),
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
                    name: NameNode(value: 'displayFulfillmentStatus'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'canMarkAsPaid'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'canNotifyCustomer'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'fulfillments'),
                    alias: null,
                    arguments: [
                      ArgumentNode(
                        name: NameNode(value: 'first'),
                        value: IntValueNode(value: '1'),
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
                        name: NameNode(value: 'trackingInfo'),
                        alias: null,
                        arguments: [
                          ArgumentNode(
                            name: NameNode(value: 'first'),
                            value: IntValueNode(value: '1'),
                          )
                        ],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'number'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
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
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ]),
                  ),
                  FieldNode(
                    name: NameNode(value: 'customer'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'defaultAddress'),
                        alias: null,
                        arguments: [],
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
                            name: NameNode(value: 'country'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'firstName'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'lastName'),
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
                            name: NameNode(value: 'province'),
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
                name: NameNode(value: '__typename'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
            ]),
          ),
          FieldNode(
            name: NameNode(value: 'deliveryMethod'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              InlineFragmentNode(
                typeCondition: TypeConditionNode(
                    on: NamedTypeNode(
                  name: NameNode(
                      value: 'SubscriptionDeliveryMethodLocalDelivery'),
                  isNonNull: false,
                )),
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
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
                        name: NameNode(value: 'city'),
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
                ]),
              ),
              InlineFragmentNode(
                typeCondition: TypeConditionNode(
                    on: NamedTypeNode(
                  name: NameNode(value: 'SubscriptionDeliveryMethodShipping'),
                  isNonNull: false,
                )),
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'address'),
                    alias: null,
                    arguments: [],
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
                        name: NameNode(value: 'city'),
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
Query$Subscription _parserFn$Query$Subscription(Map<String, dynamic> data) =>
    Query$Subscription.fromJson(data);
typedef OnQueryComplete$Query$Subscription = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$Subscription?,
);

class Options$Query$Subscription
    extends graphql.QueryOptions<Query$Subscription> {
  Options$Query$Subscription({
    String? operationName,
    required Variables$Query$Subscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Subscription? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Subscription? onComplete,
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
                    data == null ? null : _parserFn$Query$Subscription(data),
                  ),
          onError: onError,
          document: documentNodeQuerySubscription,
          parserFn: _parserFn$Query$Subscription,
        );

  final OnQueryComplete$Query$Subscription? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$Subscription
    extends graphql.WatchQueryOptions<Query$Subscription> {
  WatchOptions$Query$Subscription({
    String? operationName,
    required Variables$Query$Subscription variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Subscription? typedOptimisticResult,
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
          document: documentNodeQuerySubscription,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$Subscription,
        );
}

class FetchMoreOptions$Query$Subscription extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Subscription({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$Subscription variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQuerySubscription,
        );
}

extension ClientExtension$Query$Subscription on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Subscription>> query$Subscription(
          Options$Query$Subscription options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$Subscription> watchQuery$Subscription(
          WatchOptions$Query$Subscription options) =>
      this.watchQuery(options);

  void writeQuery$Subscription({
    required Query$Subscription data,
    required Variables$Query$Subscription variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQuerySubscription),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Subscription? readQuery$Subscription({
    required Variables$Query$Subscription variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQuerySubscription),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Subscription.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Subscription> useQuery$Subscription(
        Options$Query$Subscription options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$Subscription> useWatchQuery$Subscription(
        WatchOptions$Query$Subscription options) =>
    graphql_flutter.useWatchQuery(options);

class Query$Subscription$Widget
    extends graphql_flutter.Query<Query$Subscription> {
  Query$Subscription$Widget({
    widgets.Key? key,
    required Options$Query$Subscription options,
    required graphql_flutter.QueryBuilder<Query$Subscription> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$Subscription$subscriptionContract {
  Query$Subscription$subscriptionContract({
    required this.deliveryPolicy,
    this.customerPaymentMethod,
    required this.createdAt,
    required this.billingPolicy,
    required this.lines,
    required this.billingAttempts,
    required this.id,
    this.lastPaymentStatus,
    required this.lineCount,
    required this.deliveryPrice,
    this.nextBillingDate,
    required this.status,
    required this.orders,
    this.deliveryMethod,
    this.$__typename = 'SubscriptionContract',
  });

  factory Query$Subscription$subscriptionContract.fromJson(
      Map<String, dynamic> json) {
    final l$deliveryPolicy = json['deliveryPolicy'];
    final l$customerPaymentMethod = json['customerPaymentMethod'];
    final l$createdAt = json['createdAt'];
    final l$billingPolicy = json['billingPolicy'];
    final l$lines = json['lines'];
    final l$billingAttempts = json['billingAttempts'];
    final l$id = json['id'];
    final l$lastPaymentStatus = json['lastPaymentStatus'];
    final l$lineCount = json['lineCount'];
    final l$deliveryPrice = json['deliveryPrice'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$status = json['status'];
    final l$orders = json['orders'];
    final l$deliveryMethod = json['deliveryMethod'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract(
      deliveryPolicy:
          Query$Subscription$subscriptionContract$deliveryPolicy.fromJson(
              (l$deliveryPolicy as Map<String, dynamic>)),
      customerPaymentMethod: l$customerPaymentMethod == null
          ? null
          : Query$Subscription$subscriptionContract$customerPaymentMethod
              .fromJson((l$customerPaymentMethod as Map<String, dynamic>)),
      createdAt: (l$createdAt as String),
      billingPolicy:
          Query$Subscription$subscriptionContract$billingPolicy.fromJson(
              (l$billingPolicy as Map<String, dynamic>)),
      lines: Query$Subscription$subscriptionContract$lines.fromJson(
          (l$lines as Map<String, dynamic>)),
      billingAttempts:
          Query$Subscription$subscriptionContract$billingAttempts.fromJson(
              (l$billingAttempts as Map<String, dynamic>)),
      id: (l$id as String),
      lastPaymentStatus: l$lastPaymentStatus == null
          ? null
          : fromJson$Enum$SubscriptionContractLastPaymentStatus(
              (l$lastPaymentStatus as String)),
      lineCount: (l$lineCount as int),
      deliveryPrice:
          Query$Subscription$subscriptionContract$deliveryPrice.fromJson(
              (l$deliveryPrice as Map<String, dynamic>)),
      nextBillingDate: (l$nextBillingDate as String?),
      status: fromJson$Enum$SubscriptionContractSubscriptionStatus(
          (l$status as String)),
      orders: Query$Subscription$subscriptionContract$orders.fromJson(
          (l$orders as Map<String, dynamic>)),
      deliveryMethod: l$deliveryMethod == null
          ? null
          : Query$Subscription$subscriptionContract$deliveryMethod.fromJson(
              (l$deliveryMethod as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Subscription$subscriptionContract$deliveryPolicy deliveryPolicy;

  final Query$Subscription$subscriptionContract$customerPaymentMethod?
      customerPaymentMethod;

  final String createdAt;

  final Query$Subscription$subscriptionContract$billingPolicy billingPolicy;

  final Query$Subscription$subscriptionContract$lines lines;

  final Query$Subscription$subscriptionContract$billingAttempts billingAttempts;

  final String id;

  final Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus;

  final int lineCount;

  final Query$Subscription$subscriptionContract$deliveryPrice deliveryPrice;

  final String? nextBillingDate;

  final Enum$SubscriptionContractSubscriptionStatus status;

  final Query$Subscription$subscriptionContract$orders orders;

  final Query$Subscription$subscriptionContract$deliveryMethod? deliveryMethod;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$deliveryPolicy = deliveryPolicy;
    _resultData['deliveryPolicy'] = l$deliveryPolicy.toJson();
    final l$customerPaymentMethod = customerPaymentMethod;
    _resultData['customerPaymentMethod'] = l$customerPaymentMethod?.toJson();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$billingPolicy = billingPolicy;
    _resultData['billingPolicy'] = l$billingPolicy.toJson();
    final l$lines = lines;
    _resultData['lines'] = l$lines.toJson();
    final l$billingAttempts = billingAttempts;
    _resultData['billingAttempts'] = l$billingAttempts.toJson();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lastPaymentStatus = lastPaymentStatus;
    _resultData['lastPaymentStatus'] = l$lastPaymentStatus == null
        ? null
        : toJson$Enum$SubscriptionContractLastPaymentStatus(
            l$lastPaymentStatus);
    final l$lineCount = lineCount;
    _resultData['lineCount'] = l$lineCount;
    final l$deliveryPrice = deliveryPrice;
    _resultData['deliveryPrice'] = l$deliveryPrice.toJson();
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
    final l$status = status;
    _resultData['status'] =
        toJson$Enum$SubscriptionContractSubscriptionStatus(l$status);
    final l$orders = orders;
    _resultData['orders'] = l$orders.toJson();
    final l$deliveryMethod = deliveryMethod;
    _resultData['deliveryMethod'] = l$deliveryMethod?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$deliveryPolicy = deliveryPolicy;
    final l$customerPaymentMethod = customerPaymentMethod;
    final l$createdAt = createdAt;
    final l$billingPolicy = billingPolicy;
    final l$lines = lines;
    final l$billingAttempts = billingAttempts;
    final l$id = id;
    final l$lastPaymentStatus = lastPaymentStatus;
    final l$lineCount = lineCount;
    final l$deliveryPrice = deliveryPrice;
    final l$nextBillingDate = nextBillingDate;
    final l$status = status;
    final l$orders = orders;
    final l$deliveryMethod = deliveryMethod;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$deliveryPolicy,
      l$customerPaymentMethod,
      l$createdAt,
      l$billingPolicy,
      l$lines,
      l$billingAttempts,
      l$id,
      l$lastPaymentStatus,
      l$lineCount,
      l$deliveryPrice,
      l$nextBillingDate,
      l$status,
      l$orders,
      l$deliveryMethod,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription$subscriptionContract) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryPolicy = deliveryPolicy;
    final lOther$deliveryPolicy = other.deliveryPolicy;
    if (l$deliveryPolicy != lOther$deliveryPolicy) {
      return false;
    }
    final l$customerPaymentMethod = customerPaymentMethod;
    final lOther$customerPaymentMethod = other.customerPaymentMethod;
    if (l$customerPaymentMethod != lOther$customerPaymentMethod) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$billingPolicy = billingPolicy;
    final lOther$billingPolicy = other.billingPolicy;
    if (l$billingPolicy != lOther$billingPolicy) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (l$lines != lOther$lines) {
      return false;
    }
    final l$billingAttempts = billingAttempts;
    final lOther$billingAttempts = other.billingAttempts;
    if (l$billingAttempts != lOther$billingAttempts) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$lastPaymentStatus = lastPaymentStatus;
    final lOther$lastPaymentStatus = other.lastPaymentStatus;
    if (l$lastPaymentStatus != lOther$lastPaymentStatus) {
      return false;
    }
    final l$lineCount = lineCount;
    final lOther$lineCount = other.lineCount;
    if (l$lineCount != lOther$lineCount) {
      return false;
    }
    final l$deliveryPrice = deliveryPrice;
    final lOther$deliveryPrice = other.deliveryPrice;
    if (l$deliveryPrice != lOther$deliveryPrice) {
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
    final l$orders = orders;
    final lOther$orders = other.orders;
    if (l$orders != lOther$orders) {
      return false;
    }
    final l$deliveryMethod = deliveryMethod;
    final lOther$deliveryMethod = other.deliveryMethod;
    if (l$deliveryMethod != lOther$deliveryMethod) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract
    on Query$Subscription$subscriptionContract {
  CopyWith$Query$Subscription$subscriptionContract<
          Query$Subscription$subscriptionContract>
      get copyWith => CopyWith$Query$Subscription$subscriptionContract(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract<TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract(
    Query$Subscription$subscriptionContract instance,
    TRes Function(Query$Subscription$subscriptionContract) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract;

  factory CopyWith$Query$Subscription$subscriptionContract.stub(TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract;

  TRes call({
    Query$Subscription$subscriptionContract$deliveryPolicy? deliveryPolicy,
    Query$Subscription$subscriptionContract$customerPaymentMethod?
        customerPaymentMethod,
    String? createdAt,
    Query$Subscription$subscriptionContract$billingPolicy? billingPolicy,
    Query$Subscription$subscriptionContract$lines? lines,
    Query$Subscription$subscriptionContract$billingAttempts? billingAttempts,
    String? id,
    Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus,
    int? lineCount,
    Query$Subscription$subscriptionContract$deliveryPrice? deliveryPrice,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    Query$Subscription$subscriptionContract$orders? orders,
    Query$Subscription$subscriptionContract$deliveryMethod? deliveryMethod,
    String? $__typename,
  });
  CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<TRes>
      get deliveryPolicy;
  CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<TRes>
      get customerPaymentMethod;
  CopyWith$Query$Subscription$subscriptionContract$billingPolicy<TRes>
      get billingPolicy;
  CopyWith$Query$Subscription$subscriptionContract$lines<TRes> get lines;
  CopyWith$Query$Subscription$subscriptionContract$billingAttempts<TRes>
      get billingAttempts;
  CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<TRes>
      get deliveryPrice;
  CopyWith$Query$Subscription$subscriptionContract$orders<TRes> get orders;
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<TRes>
      get deliveryMethod;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract _instance;

  final TRes Function(Query$Subscription$subscriptionContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deliveryPolicy = _undefined,
    Object? customerPaymentMethod = _undefined,
    Object? createdAt = _undefined,
    Object? billingPolicy = _undefined,
    Object? lines = _undefined,
    Object? billingAttempts = _undefined,
    Object? id = _undefined,
    Object? lastPaymentStatus = _undefined,
    Object? lineCount = _undefined,
    Object? deliveryPrice = _undefined,
    Object? nextBillingDate = _undefined,
    Object? status = _undefined,
    Object? orders = _undefined,
    Object? deliveryMethod = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract(
        deliveryPolicy: deliveryPolicy == _undefined || deliveryPolicy == null
            ? _instance.deliveryPolicy
            : (deliveryPolicy
                as Query$Subscription$subscriptionContract$deliveryPolicy),
        customerPaymentMethod: customerPaymentMethod == _undefined
            ? _instance.customerPaymentMethod
            : (customerPaymentMethod
                as Query$Subscription$subscriptionContract$customerPaymentMethod?),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        billingPolicy: billingPolicy == _undefined || billingPolicy == null
            ? _instance.billingPolicy
            : (billingPolicy
                as Query$Subscription$subscriptionContract$billingPolicy),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines as Query$Subscription$subscriptionContract$lines),
        billingAttempts:
            billingAttempts == _undefined || billingAttempts == null
                ? _instance.billingAttempts
                : (billingAttempts
                    as Query$Subscription$subscriptionContract$billingAttempts),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        lastPaymentStatus: lastPaymentStatus == _undefined
            ? _instance.lastPaymentStatus
            : (lastPaymentStatus
                as Enum$SubscriptionContractLastPaymentStatus?),
        lineCount: lineCount == _undefined || lineCount == null
            ? _instance.lineCount
            : (lineCount as int),
        deliveryPrice: deliveryPrice == _undefined || deliveryPrice == null
            ? _instance.deliveryPrice
            : (deliveryPrice
                as Query$Subscription$subscriptionContract$deliveryPrice),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        status: status == _undefined || status == null
            ? _instance.status
            : (status as Enum$SubscriptionContractSubscriptionStatus),
        orders: orders == _undefined || orders == null
            ? _instance.orders
            : (orders as Query$Subscription$subscriptionContract$orders),
        deliveryMethod: deliveryMethod == _undefined
            ? _instance.deliveryMethod
            : (deliveryMethod
                as Query$Subscription$subscriptionContract$deliveryMethod?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<TRes>
      get deliveryPolicy {
    final local$deliveryPolicy = _instance.deliveryPolicy;
    return CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy(
        local$deliveryPolicy, (e) => call(deliveryPolicy: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<TRes>
      get customerPaymentMethod {
    final local$customerPaymentMethod = _instance.customerPaymentMethod;
    return local$customerPaymentMethod == null
        ? CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod
            .stub(_then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod(
            local$customerPaymentMethod, (e) => call(customerPaymentMethod: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$billingPolicy<TRes>
      get billingPolicy {
    final local$billingPolicy = _instance.billingPolicy;
    return CopyWith$Query$Subscription$subscriptionContract$billingPolicy(
        local$billingPolicy, (e) => call(billingPolicy: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$lines<TRes> get lines {
    final local$lines = _instance.lines;
    return CopyWith$Query$Subscription$subscriptionContract$lines(
        local$lines, (e) => call(lines: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$billingAttempts<TRes>
      get billingAttempts {
    final local$billingAttempts = _instance.billingAttempts;
    return CopyWith$Query$Subscription$subscriptionContract$billingAttempts(
        local$billingAttempts, (e) => call(billingAttempts: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<TRes>
      get deliveryPrice {
    final local$deliveryPrice = _instance.deliveryPrice;
    return CopyWith$Query$Subscription$subscriptionContract$deliveryPrice(
        local$deliveryPrice, (e) => call(deliveryPrice: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$orders<TRes> get orders {
    final local$orders = _instance.orders;
    return CopyWith$Query$Subscription$subscriptionContract$orders(
        local$orders, (e) => call(orders: e));
  }

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<TRes>
      get deliveryMethod {
    final local$deliveryMethod = _instance.deliveryMethod;
    return local$deliveryMethod == null
        ? CopyWith$Query$Subscription$subscriptionContract$deliveryMethod.stub(
            _then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract$deliveryMethod(
            local$deliveryMethod, (e) => call(deliveryMethod: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract(this._res);

  TRes _res;

  call({
    Query$Subscription$subscriptionContract$deliveryPolicy? deliveryPolicy,
    Query$Subscription$subscriptionContract$customerPaymentMethod?
        customerPaymentMethod,
    String? createdAt,
    Query$Subscription$subscriptionContract$billingPolicy? billingPolicy,
    Query$Subscription$subscriptionContract$lines? lines,
    Query$Subscription$subscriptionContract$billingAttempts? billingAttempts,
    String? id,
    Enum$SubscriptionContractLastPaymentStatus? lastPaymentStatus,
    int? lineCount,
    Query$Subscription$subscriptionContract$deliveryPrice? deliveryPrice,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    Query$Subscription$subscriptionContract$orders? orders,
    Query$Subscription$subscriptionContract$deliveryMethod? deliveryMethod,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<TRes>
      get deliveryPolicy =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy.stub(
              _res);

  CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<TRes>
      get customerPaymentMethod =>
          CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod
              .stub(_res);

  CopyWith$Query$Subscription$subscriptionContract$billingPolicy<TRes>
      get billingPolicy =>
          CopyWith$Query$Subscription$subscriptionContract$billingPolicy.stub(
              _res);

  CopyWith$Query$Subscription$subscriptionContract$lines<TRes> get lines =>
      CopyWith$Query$Subscription$subscriptionContract$lines.stub(_res);

  CopyWith$Query$Subscription$subscriptionContract$billingAttempts<TRes>
      get billingAttempts =>
          CopyWith$Query$Subscription$subscriptionContract$billingAttempts.stub(
              _res);

  CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<TRes>
      get deliveryPrice =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryPrice.stub(
              _res);

  CopyWith$Query$Subscription$subscriptionContract$orders<TRes> get orders =>
      CopyWith$Query$Subscription$subscriptionContract$orders.stub(_res);

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<TRes>
      get deliveryMethod =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod.stub(
              _res);
}

class Query$Subscription$subscriptionContract$deliveryPolicy {
  Query$Subscription$subscriptionContract$deliveryPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SubscriptionDeliveryPolicy',
  });

  factory Query$Subscription$subscriptionContract$deliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$deliveryPolicy(
      interval: fromJson$Enum$SellingPlanInterval((l$interval as String)),
      intervalCount: (l$intervalCount as int),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$SellingPlanInterval interval;

  final int intervalCount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$interval = interval;
    _resultData['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$intervalCount = intervalCount;
    _resultData['intervalCount'] = l$intervalCount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$interval = interval;
    final l$intervalCount = intervalCount;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$interval,
      l$intervalCount,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription$subscriptionContract$deliveryPolicy) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$interval = interval;
    final lOther$interval = other.interval;
    if (l$interval != lOther$interval) {
      return false;
    }
    final l$intervalCount = intervalCount;
    final lOther$intervalCount = other.intervalCount;
    if (l$intervalCount != lOther$intervalCount) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryPolicy
    on Query$Subscription$subscriptionContract$deliveryPolicy {
  CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<
          Query$Subscription$subscriptionContract$deliveryPolicy>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy(
    Query$Subscription$subscriptionContract$deliveryPolicy instance,
    TRes Function(Query$Subscription$subscriptionContract$deliveryPolicy) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPolicy;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPolicy<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPolicy(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryPolicy _instance;

  final TRes Function(Query$Subscription$subscriptionContract$deliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$deliveryPolicy(
        interval: interval == _undefined || interval == null
            ? _instance.interval
            : (interval as Enum$SellingPlanInterval),
        intervalCount: intervalCount == _undefined || intervalCount == null
            ? _instance.intervalCount
            : (intervalCount as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPolicy<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryPolicy<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$customerPaymentMethod {
  Query$Subscription$subscriptionContract$customerPaymentMethod({
    required this.id,
    this.$__typename = 'CustomerPaymentMethod',
  });

  factory Query$Subscription$subscriptionContract$customerPaymentMethod.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$customerPaymentMethod(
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
            is Query$Subscription$subscriptionContract$customerPaymentMethod) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$customerPaymentMethod
    on Query$Subscription$subscriptionContract$customerPaymentMethod {
  CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<
          Query$Subscription$subscriptionContract$customerPaymentMethod>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod(
    Query$Subscription$subscriptionContract$customerPaymentMethod instance,
    TRes Function(Query$Subscription$subscriptionContract$customerPaymentMethod)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$customerPaymentMethod;

  factory CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$customerPaymentMethod;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$customerPaymentMethod(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$customerPaymentMethod _instance;

  final TRes Function(
      Query$Subscription$subscriptionContract$customerPaymentMethod) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$customerPaymentMethod(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$customerPaymentMethod<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$customerPaymentMethod(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$billingPolicy {
  Query$Subscription$subscriptionContract$billingPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SubscriptionBillingPolicy',
  });

  factory Query$Subscription$subscriptionContract$billingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$billingPolicy(
      interval: fromJson$Enum$SellingPlanInterval((l$interval as String)),
      intervalCount: (l$intervalCount as int),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$SellingPlanInterval interval;

  final int intervalCount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$interval = interval;
    _resultData['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$intervalCount = intervalCount;
    _resultData['intervalCount'] = l$intervalCount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$interval = interval;
    final l$intervalCount = intervalCount;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$interval,
      l$intervalCount,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription$subscriptionContract$billingPolicy) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$interval = interval;
    final lOther$interval = other.interval;
    if (l$interval != lOther$interval) {
      return false;
    }
    final l$intervalCount = intervalCount;
    final lOther$intervalCount = other.intervalCount;
    if (l$intervalCount != lOther$intervalCount) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$billingPolicy
    on Query$Subscription$subscriptionContract$billingPolicy {
  CopyWith$Query$Subscription$subscriptionContract$billingPolicy<
          Query$Subscription$subscriptionContract$billingPolicy>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$billingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$billingPolicy<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$billingPolicy(
    Query$Subscription$subscriptionContract$billingPolicy instance,
    TRes Function(Query$Subscription$subscriptionContract$billingPolicy) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$billingPolicy;

  factory CopyWith$Query$Subscription$subscriptionContract$billingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$billingPolicy<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingPolicy<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$billingPolicy(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$billingPolicy _instance;

  final TRes Function(Query$Subscription$subscriptionContract$billingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$billingPolicy(
        interval: interval == _undefined || interval == null
            ? _instance.interval
            : (interval as Enum$SellingPlanInterval),
        intervalCount: intervalCount == _undefined || intervalCount == null
            ? _instance.intervalCount
            : (intervalCount as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingPolicy<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingPolicy<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$lines {
  Query$Subscription$subscriptionContract$lines({
    required this.nodes,
    this.$__typename = 'SubscriptionLineConnection',
  });

  factory Query$Subscription$subscriptionContract$lines.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$lines(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Subscription$subscriptionContract$lines$nodes.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Subscription$subscriptionContract$lines$nodes> nodes;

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
    if (!(other is Query$Subscription$subscriptionContract$lines) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$lines
    on Query$Subscription$subscriptionContract$lines {
  CopyWith$Query$Subscription$subscriptionContract$lines<
          Query$Subscription$subscriptionContract$lines>
      get copyWith => CopyWith$Query$Subscription$subscriptionContract$lines(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$lines<TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$lines(
    Query$Subscription$subscriptionContract$lines instance,
    TRes Function(Query$Subscription$subscriptionContract$lines) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$lines;

  factory CopyWith$Query$Subscription$subscriptionContract$lines.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines;

  TRes call({
    List<Query$Subscription$subscriptionContract$lines$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Subscription$subscriptionContract$lines$nodes> Function(
              Iterable<
                  CopyWith$Query$Subscription$subscriptionContract$lines$nodes<
                      Query$Subscription$subscriptionContract$lines$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$lines<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract$lines<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$lines(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$lines _instance;

  final TRes Function(Query$Subscription$subscriptionContract$lines) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$lines(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes
                as List<Query$Subscription$subscriptionContract$lines$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Subscription$subscriptionContract$lines$nodes> Function(
                  Iterable<
                      CopyWith$Query$Subscription$subscriptionContract$lines$nodes<
                          Query$Subscription$subscriptionContract$lines$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Subscription$subscriptionContract$lines$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract$lines<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines(this._res);

  TRes _res;

  call({
    List<Query$Subscription$subscriptionContract$lines$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$Subscription$subscriptionContract$lines$nodes {
  Query$Subscription$subscriptionContract$lines$nodes({
    required this.quantity,
    this.productId,
    required this.title,
    this.variantImage,
    this.variantId,
    this.sellingPlanId,
    this.sellingPlanName,
    required this.id,
    this.$__typename = 'SubscriptionLine',
  });

  factory Query$Subscription$subscriptionContract$lines$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$quantity = json['quantity'];
    final l$productId = json['productId'];
    final l$title = json['title'];
    final l$variantImage = json['variantImage'];
    final l$variantId = json['variantId'];
    final l$sellingPlanId = json['sellingPlanId'];
    final l$sellingPlanName = json['sellingPlanName'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$lines$nodes(
      quantity: (l$quantity as int),
      productId: (l$productId as String?),
      title: (l$title as String),
      variantImage: l$variantImage == null
          ? null
          : Query$Subscription$subscriptionContract$lines$nodes$variantImage
              .fromJson((l$variantImage as Map<String, dynamic>)),
      variantId: (l$variantId as String?),
      sellingPlanId: (l$sellingPlanId as String?),
      sellingPlanName: (l$sellingPlanName as String?),
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final int quantity;

  final String? productId;

  final String title;

  final Query$Subscription$subscriptionContract$lines$nodes$variantImage?
      variantImage;

  final String? variantId;

  final String? sellingPlanId;

  final String? sellingPlanName;

  final String id;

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
    final l$id = id;
    _resultData['id'] = l$id;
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
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$quantity,
      l$productId,
      l$title,
      l$variantImage,
      l$variantId,
      l$sellingPlanId,
      l$sellingPlanName,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription$subscriptionContract$lines$nodes) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$lines$nodes
    on Query$Subscription$subscriptionContract$lines$nodes {
  CopyWith$Query$Subscription$subscriptionContract$lines$nodes<
          Query$Subscription$subscriptionContract$lines$nodes>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$lines$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$lines$nodes<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$lines$nodes(
    Query$Subscription$subscriptionContract$lines$nodes instance,
    TRes Function(Query$Subscription$subscriptionContract$lines$nodes) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes;

  factory CopyWith$Query$Subscription$subscriptionContract$lines$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes;

  TRes call({
    int? quantity,
    String? productId,
    String? title,
    Query$Subscription$subscriptionContract$lines$nodes$variantImage?
        variantImage,
    String? variantId,
    String? sellingPlanId,
    String? sellingPlanName,
    String? id,
    String? $__typename,
  });
  CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
      TRes> get variantImage;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$lines$nodes<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$lines$nodes _instance;

  final TRes Function(Query$Subscription$subscriptionContract$lines$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? quantity = _undefined,
    Object? productId = _undefined,
    Object? title = _undefined,
    Object? variantImage = _undefined,
    Object? variantId = _undefined,
    Object? sellingPlanId = _undefined,
    Object? sellingPlanName = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$lines$nodes(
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
                as Query$Subscription$subscriptionContract$lines$nodes$variantImage?),
        variantId: variantId == _undefined
            ? _instance.variantId
            : (variantId as String?),
        sellingPlanId: sellingPlanId == _undefined
            ? _instance.sellingPlanId
            : (sellingPlanId as String?),
        sellingPlanName: sellingPlanName == _undefined
            ? _instance.sellingPlanName
            : (sellingPlanName as String?),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
      TRes> get variantImage {
    final local$variantImage = _instance.variantImage;
    return local$variantImage == null
        ? CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage
            .stub(_then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage(
            local$variantImage, (e) => call(variantImage: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$lines$nodes<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes(
      this._res);

  TRes _res;

  call({
    int? quantity,
    String? productId,
    String? title,
    Query$Subscription$subscriptionContract$lines$nodes$variantImage?
        variantImage,
    String? variantId,
    String? sellingPlanId,
    String? sellingPlanName,
    String? id,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
          TRes>
      get variantImage =>
          CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage
              .stub(_res);
}

class Query$Subscription$subscriptionContract$lines$nodes$variantImage {
  Query$Subscription$subscriptionContract$lines$nodes$variantImage({
    required this.url,
    this.$__typename = 'Image',
  });

  factory Query$Subscription$subscriptionContract$lines$nodes$variantImage.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$lines$nodes$variantImage(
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
            is Query$Subscription$subscriptionContract$lines$nodes$variantImage) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$lines$nodes$variantImage
    on Query$Subscription$subscriptionContract$lines$nodes$variantImage {
  CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
          Query$Subscription$subscriptionContract$lines$nodes$variantImage>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage(
    Query$Subscription$subscriptionContract$lines$nodes$variantImage instance,
    TRes Function(
            Query$Subscription$subscriptionContract$lines$nodes$variantImage)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage;

  factory CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage;

  TRes call({
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$lines$nodes$variantImage
      _instance;

  final TRes Function(
      Query$Subscription$subscriptionContract$lines$nodes$variantImage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$lines$nodes$variantImage(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$lines$nodes$variantImage<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$lines$nodes$variantImage(
      this._res);

  TRes _res;

  call({
    String? url,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$billingAttempts {
  Query$Subscription$subscriptionContract$billingAttempts({
    required this.nodes,
    this.$__typename = 'SubscriptionBillingAttemptConnection',
  });

  factory Query$Subscription$subscriptionContract$billingAttempts.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$billingAttempts(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Subscription$subscriptionContract$billingAttempts$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Subscription$subscriptionContract$billingAttempts$nodes>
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
    if (!(other is Query$Subscription$subscriptionContract$billingAttempts) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$billingAttempts
    on Query$Subscription$subscriptionContract$billingAttempts {
  CopyWith$Query$Subscription$subscriptionContract$billingAttempts<
          Query$Subscription$subscriptionContract$billingAttempts>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$billingAttempts(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$billingAttempts<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$billingAttempts(
    Query$Subscription$subscriptionContract$billingAttempts instance,
    TRes Function(Query$Subscription$subscriptionContract$billingAttempts) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts;

  factory CopyWith$Query$Subscription$subscriptionContract$billingAttempts.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts;

  TRes call({
    List<Query$Subscription$subscriptionContract$billingAttempts$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Subscription$subscriptionContract$billingAttempts$nodes> Function(
              Iterable<
                  CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
                      Query$Subscription$subscriptionContract$billingAttempts$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingAttempts<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$billingAttempts _instance;

  final TRes Function(Query$Subscription$subscriptionContract$billingAttempts)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$billingAttempts(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$Subscription$subscriptionContract$billingAttempts$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Subscription$subscriptionContract$billingAttempts$nodes> Function(
                  Iterable<
                      CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
                          Query$Subscription$subscriptionContract$billingAttempts$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingAttempts<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts(
      this._res);

  TRes _res;

  call({
    List<Query$Subscription$subscriptionContract$billingAttempts$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$Subscription$subscriptionContract$billingAttempts$nodes {
  Query$Subscription$subscriptionContract$billingAttempts$nodes({
    this.originTime,
    required this.id,
    this.completedAt,
    required this.createdAt,
    this.errorCode,
    this.errorMessage,
    this.nextActionUrl,
    this.$__typename = 'SubscriptionBillingAttempt',
  });

  factory Query$Subscription$subscriptionContract$billingAttempts$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$originTime = json['originTime'];
    final l$id = json['id'];
    final l$completedAt = json['completedAt'];
    final l$createdAt = json['createdAt'];
    final l$errorCode = json['errorCode'];
    final l$errorMessage = json['errorMessage'];
    final l$nextActionUrl = json['nextActionUrl'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$billingAttempts$nodes(
      originTime: (l$originTime as String?),
      id: (l$id as String),
      completedAt: (l$completedAt as String?),
      createdAt: (l$createdAt as String),
      errorCode: l$errorCode == null
          ? null
          : fromJson$Enum$SubscriptionBillingAttemptErrorCode(
              (l$errorCode as String)),
      errorMessage: (l$errorMessage as String?),
      nextActionUrl: (l$nextActionUrl as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? originTime;

  final String id;

  final String? completedAt;

  final String createdAt;

  final Enum$SubscriptionBillingAttemptErrorCode? errorCode;

  final String? errorMessage;

  final String? nextActionUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$originTime = originTime;
    _resultData['originTime'] = l$originTime;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$completedAt = completedAt;
    _resultData['completedAt'] = l$completedAt;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$errorCode = errorCode;
    _resultData['errorCode'] = l$errorCode == null
        ? null
        : toJson$Enum$SubscriptionBillingAttemptErrorCode(l$errorCode);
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
    final l$originTime = originTime;
    final l$id = id;
    final l$completedAt = completedAt;
    final l$createdAt = createdAt;
    final l$errorCode = errorCode;
    final l$errorMessage = errorMessage;
    final l$nextActionUrl = nextActionUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$originTime,
      l$id,
      l$completedAt,
      l$createdAt,
      l$errorCode,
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
            is Query$Subscription$subscriptionContract$billingAttempts$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$originTime = originTime;
    final lOther$originTime = other.originTime;
    if (l$originTime != lOther$originTime) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$completedAt = completedAt;
    final lOther$completedAt = other.completedAt;
    if (l$completedAt != lOther$completedAt) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$errorCode = errorCode;
    final lOther$errorCode = other.errorCode;
    if (l$errorCode != lOther$errorCode) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$billingAttempts$nodes
    on Query$Subscription$subscriptionContract$billingAttempts$nodes {
  CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
          Query$Subscription$subscriptionContract$billingAttempts$nodes>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes(
    Query$Subscription$subscriptionContract$billingAttempts$nodes instance,
    TRes Function(Query$Subscription$subscriptionContract$billingAttempts$nodes)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes;

  factory CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes;

  TRes call({
    String? originTime,
    String? id,
    String? completedAt,
    String? createdAt,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? errorMessage,
    String? nextActionUrl,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$billingAttempts$nodes _instance;

  final TRes Function(
      Query$Subscription$subscriptionContract$billingAttempts$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? originTime = _undefined,
    Object? id = _undefined,
    Object? completedAt = _undefined,
    Object? createdAt = _undefined,
    Object? errorCode = _undefined,
    Object? errorMessage = _undefined,
    Object? nextActionUrl = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$billingAttempts$nodes(
        originTime: originTime == _undefined
            ? _instance.originTime
            : (originTime as String?),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        completedAt: completedAt == _undefined
            ? _instance.completedAt
            : (completedAt as String?),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        errorCode: errorCode == _undefined
            ? _instance.errorCode
            : (errorCode as Enum$SubscriptionBillingAttemptErrorCode?),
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

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$billingAttempts$nodes<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$billingAttempts$nodes(
      this._res);

  TRes _res;

  call({
    String? originTime,
    String? id,
    String? completedAt,
    String? createdAt,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? errorMessage,
    String? nextActionUrl,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$deliveryPrice {
  Query$Subscription$subscriptionContract$deliveryPrice({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$Subscription$subscriptionContract$deliveryPrice.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$deliveryPrice(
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
    if (!(other is Query$Subscription$subscriptionContract$deliveryPrice) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryPrice
    on Query$Subscription$subscriptionContract$deliveryPrice {
  CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<
          Query$Subscription$subscriptionContract$deliveryPrice>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryPrice(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryPrice(
    Query$Subscription$subscriptionContract$deliveryPrice instance,
    TRes Function(Query$Subscription$subscriptionContract$deliveryPrice) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPrice;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryPrice.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPrice;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPrice<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryPrice(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryPrice _instance;

  final TRes Function(Query$Subscription$subscriptionContract$deliveryPrice)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$deliveryPrice(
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

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPrice<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryPrice<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryPrice(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$orders {
  Query$Subscription$subscriptionContract$orders({
    required this.nodes,
    this.$__typename = 'OrderConnection',
  });

  factory Query$Subscription$subscriptionContract$orders.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$Subscription$subscriptionContract$orders$nodes.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Subscription$subscriptionContract$orders$nodes> nodes;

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
    if (!(other is Query$Subscription$subscriptionContract$orders) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders
    on Query$Subscription$subscriptionContract$orders {
  CopyWith$Query$Subscription$subscriptionContract$orders<
          Query$Subscription$subscriptionContract$orders>
      get copyWith => CopyWith$Query$Subscription$subscriptionContract$orders(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders<TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders(
    Query$Subscription$subscriptionContract$orders instance,
    TRes Function(Query$Subscription$subscriptionContract$orders) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders;

  factory CopyWith$Query$Subscription$subscriptionContract$orders.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders;

  TRes call({
    List<Query$Subscription$subscriptionContract$orders$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$Subscription$subscriptionContract$orders$nodes> Function(
              Iterable<
                  CopyWith$Query$Subscription$subscriptionContract$orders$nodes<
                      Query$Subscription$subscriptionContract$orders$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract$orders<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders _instance;

  final TRes Function(Query$Subscription$subscriptionContract$orders) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$orders(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes
                as List<Query$Subscription$subscriptionContract$orders$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$Subscription$subscriptionContract$orders$nodes> Function(
                  Iterable<
                      CopyWith$Query$Subscription$subscriptionContract$orders$nodes<
                          Query$Subscription$subscriptionContract$orders$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$Subscription$subscriptionContract$orders$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders<TRes>
    implements CopyWith$Query$Subscription$subscriptionContract$orders<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders(this._res);

  TRes _res;

  call({
    List<Query$Subscription$subscriptionContract$orders$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$Subscription$subscriptionContract$orders$nodes {
  Query$Subscription$subscriptionContract$orders$nodes({
    required this.displayFulfillmentStatus,
    required this.canMarkAsPaid,
    required this.canNotifyCustomer,
    required this.fulfillments,
    this.customer,
    this.$__typename = 'Order',
  });

  factory Query$Subscription$subscriptionContract$orders$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$displayFulfillmentStatus = json['displayFulfillmentStatus'];
    final l$canMarkAsPaid = json['canMarkAsPaid'];
    final l$canNotifyCustomer = json['canNotifyCustomer'];
    final l$fulfillments = json['fulfillments'];
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders$nodes(
      displayFulfillmentStatus: fromJson$Enum$OrderDisplayFulfillmentStatus(
          (l$displayFulfillmentStatus as String)),
      canMarkAsPaid: (l$canMarkAsPaid as bool),
      canNotifyCustomer: (l$canNotifyCustomer as bool),
      fulfillments: (l$fulfillments as List<dynamic>)
          .map((e) =>
              Query$Subscription$subscriptionContract$orders$nodes$fulfillments
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      customer: l$customer == null
          ? null
          : Query$Subscription$subscriptionContract$orders$nodes$customer
              .fromJson((l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$OrderDisplayFulfillmentStatus displayFulfillmentStatus;

  final bool canMarkAsPaid;

  final bool canNotifyCustomer;

  final List<Query$Subscription$subscriptionContract$orders$nodes$fulfillments>
      fulfillments;

  final Query$Subscription$subscriptionContract$orders$nodes$customer? customer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$displayFulfillmentStatus = displayFulfillmentStatus;
    _resultData['displayFulfillmentStatus'] =
        toJson$Enum$OrderDisplayFulfillmentStatus(l$displayFulfillmentStatus);
    final l$canMarkAsPaid = canMarkAsPaid;
    _resultData['canMarkAsPaid'] = l$canMarkAsPaid;
    final l$canNotifyCustomer = canNotifyCustomer;
    _resultData['canNotifyCustomer'] = l$canNotifyCustomer;
    final l$fulfillments = fulfillments;
    _resultData['fulfillments'] =
        l$fulfillments.map((e) => e.toJson()).toList();
    final l$customer = customer;
    _resultData['customer'] = l$customer?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$displayFulfillmentStatus = displayFulfillmentStatus;
    final l$canMarkAsPaid = canMarkAsPaid;
    final l$canNotifyCustomer = canNotifyCustomer;
    final l$fulfillments = fulfillments;
    final l$customer = customer;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$displayFulfillmentStatus,
      l$canMarkAsPaid,
      l$canNotifyCustomer,
      Object.hashAll(l$fulfillments.map((v) => v)),
      l$customer,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Subscription$subscriptionContract$orders$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$displayFulfillmentStatus = displayFulfillmentStatus;
    final lOther$displayFulfillmentStatus = other.displayFulfillmentStatus;
    if (l$displayFulfillmentStatus != lOther$displayFulfillmentStatus) {
      return false;
    }
    final l$canMarkAsPaid = canMarkAsPaid;
    final lOther$canMarkAsPaid = other.canMarkAsPaid;
    if (l$canMarkAsPaid != lOther$canMarkAsPaid) {
      return false;
    }
    final l$canNotifyCustomer = canNotifyCustomer;
    final lOther$canNotifyCustomer = other.canNotifyCustomer;
    if (l$canNotifyCustomer != lOther$canNotifyCustomer) {
      return false;
    }
    final l$fulfillments = fulfillments;
    final lOther$fulfillments = other.fulfillments;
    if (l$fulfillments.length != lOther$fulfillments.length) {
      return false;
    }
    for (int i = 0; i < l$fulfillments.length; i++) {
      final l$fulfillments$entry = l$fulfillments[i];
      final lOther$fulfillments$entry = lOther$fulfillments[i];
      if (l$fulfillments$entry != lOther$fulfillments$entry) {
        return false;
      }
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders$nodes
    on Query$Subscription$subscriptionContract$orders$nodes {
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes<
          Query$Subscription$subscriptionContract$orders$nodes>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders$nodes<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes(
    Query$Subscription$subscriptionContract$orders$nodes instance,
    TRes Function(Query$Subscription$subscriptionContract$orders$nodes) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes;

  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes;

  TRes call({
    Enum$OrderDisplayFulfillmentStatus? displayFulfillmentStatus,
    bool? canMarkAsPaid,
    bool? canNotifyCustomer,
    List<Query$Subscription$subscriptionContract$orders$nodes$fulfillments>?
        fulfillments,
    Query$Subscription$subscriptionContract$orders$nodes$customer? customer,
    String? $__typename,
  });
  TRes fulfillments(
      Iterable<Query$Subscription$subscriptionContract$orders$nodes$fulfillments> Function(
              Iterable<
                  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
                      Query$Subscription$subscriptionContract$orders$nodes$fulfillments>>)
          _fn);
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<TRes>
      get customer;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders$nodes _instance;

  final TRes Function(Query$Subscription$subscriptionContract$orders$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? displayFulfillmentStatus = _undefined,
    Object? canMarkAsPaid = _undefined,
    Object? canNotifyCustomer = _undefined,
    Object? fulfillments = _undefined,
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$orders$nodes(
        displayFulfillmentStatus: displayFulfillmentStatus == _undefined ||
                displayFulfillmentStatus == null
            ? _instance.displayFulfillmentStatus
            : (displayFulfillmentStatus as Enum$OrderDisplayFulfillmentStatus),
        canMarkAsPaid: canMarkAsPaid == _undefined || canMarkAsPaid == null
            ? _instance.canMarkAsPaid
            : (canMarkAsPaid as bool),
        canNotifyCustomer:
            canNotifyCustomer == _undefined || canNotifyCustomer == null
                ? _instance.canNotifyCustomer
                : (canNotifyCustomer as bool),
        fulfillments: fulfillments == _undefined || fulfillments == null
            ? _instance.fulfillments
            : (fulfillments as List<
                Query$Subscription$subscriptionContract$orders$nodes$fulfillments>),
        customer: customer == _undefined
            ? _instance.customer
            : (customer
                as Query$Subscription$subscriptionContract$orders$nodes$customer?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes fulfillments(
          Iterable<Query$Subscription$subscriptionContract$orders$nodes$fulfillments> Function(
                  Iterable<
                      CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
                          Query$Subscription$subscriptionContract$orders$nodes$fulfillments>>)
              _fn) =>
      call(
          fulfillments: _fn(_instance.fulfillments.map((e) =>
              CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
                e,
                (i) => i,
              ))).toList());

  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<TRes>
      get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer
            .stub(_then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer(
            local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes(
      this._res);

  TRes _res;

  call({
    Enum$OrderDisplayFulfillmentStatus? displayFulfillmentStatus,
    bool? canMarkAsPaid,
    bool? canNotifyCustomer,
    List<Query$Subscription$subscriptionContract$orders$nodes$fulfillments>?
        fulfillments,
    Query$Subscription$subscriptionContract$orders$nodes$customer? customer,
    String? $__typename,
  }) =>
      _res;

  fulfillments(_fn) => _res;

  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<TRes>
      get customer =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer
              .stub(_res);
}

class Query$Subscription$subscriptionContract$orders$nodes$fulfillments {
  Query$Subscription$subscriptionContract$orders$nodes$fulfillments({
    required this.id,
    required this.trackingInfo,
    this.$__typename = 'Fulfillment',
  });

  factory Query$Subscription$subscriptionContract$orders$nodes$fulfillments.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$trackingInfo = json['trackingInfo'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
      id: (l$id as String),
      trackingInfo: (l$trackingInfo as List<dynamic>)
          .map((e) =>
              Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<
          Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>
      trackingInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$trackingInfo = trackingInfo;
    _resultData['trackingInfo'] =
        l$trackingInfo.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$trackingInfo = trackingInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      Object.hashAll(l$trackingInfo.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$orders$nodes$fulfillments) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$trackingInfo = trackingInfo;
    final lOther$trackingInfo = other.trackingInfo;
    if (l$trackingInfo.length != lOther$trackingInfo.length) {
      return false;
    }
    for (int i = 0; i < l$trackingInfo.length; i++) {
      final l$trackingInfo$entry = l$trackingInfo[i];
      final lOther$trackingInfo$entry = lOther$trackingInfo[i];
      if (l$trackingInfo$entry != lOther$trackingInfo$entry) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders$nodes$fulfillments
    on Query$Subscription$subscriptionContract$orders$nodes$fulfillments {
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
          Query$Subscription$subscriptionContract$orders$nodes$fulfillments>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
    Query$Subscription$subscriptionContract$orders$nodes$fulfillments instance,
    TRes Function(
            Query$Subscription$subscriptionContract$orders$nodes$fulfillments)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments;

  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments;

  TRes call({
    String? id,
    List<Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>?
        trackingInfo,
    String? $__typename,
  });
  TRes trackingInfo(
      Iterable<Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo> Function(
              Iterable<
                  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
                      Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>>)
          _fn);
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders$nodes$fulfillments
      _instance;

  final TRes Function(
      Query$Subscription$subscriptionContract$orders$nodes$fulfillments) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? trackingInfo = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        trackingInfo: trackingInfo == _undefined || trackingInfo == null
            ? _instance.trackingInfo
            : (trackingInfo as List<
                Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes trackingInfo(
          Iterable<Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo> Function(
                  Iterable<
                      CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
                          Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>>)
              _fn) =>
      call(
          trackingInfo: _fn(_instance.trackingInfo.map((e) =>
              CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments(
      this._res);

  TRes _res;

  call({
    String? id,
    List<Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>?
        trackingInfo,
    String? $__typename,
  }) =>
      _res;

  trackingInfo(_fn) => _res;
}

class Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo {
  Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo({
    this.number,
    this.url,
    this.$__typename = 'FulfillmentTrackingInfo',
  });

  factory Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo.fromJson(
      Map<String, dynamic> json) {
    final l$number = json['number'];
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
      number: (l$number as String?),
      url: (l$url as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? number;

  final String? url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$number = number;
    _resultData['number'] = l$number;
    final l$url = url;
    _resultData['url'] = l$url;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$number = number;
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$number,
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
            is Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$number = number;
    final lOther$number = other.number;
    if (l$number != lOther$number) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo
    on Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo {
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
          Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
    Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo;

  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo;

  TRes call({
    String? number,
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? number = _undefined,
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
        number: number == _undefined ? _instance.number : (number as String?),
        url: url == _undefined ? _instance.url : (url as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$fulfillments$trackingInfo(
      this._res);

  TRes _res;

  call({
    String? number,
    String? url,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$orders$nodes$customer {
  Query$Subscription$subscriptionContract$orders$nodes$customer({
    this.defaultAddress,
    this.$__typename = 'Customer',
  });

  factory Query$Subscription$subscriptionContract$orders$nodes$customer.fromJson(
      Map<String, dynamic> json) {
    final l$defaultAddress = json['defaultAddress'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders$nodes$customer(
      defaultAddress: l$defaultAddress == null
          ? null
          : Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
              .fromJson((l$defaultAddress as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress?
      defaultAddress;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$defaultAddress = defaultAddress;
    _resultData['defaultAddress'] = l$defaultAddress?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$defaultAddress = defaultAddress;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$defaultAddress,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$orders$nodes$customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$defaultAddress = defaultAddress;
    final lOther$defaultAddress = other.defaultAddress;
    if (l$defaultAddress != lOther$defaultAddress) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders$nodes$customer
    on Query$Subscription$subscriptionContract$orders$nodes$customer {
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<
          Query$Subscription$subscriptionContract$orders$nodes$customer>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer(
    Query$Subscription$subscriptionContract$orders$nodes$customer instance,
    TRes Function(Query$Subscription$subscriptionContract$orders$nodes$customer)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer;

  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer;

  TRes call({
    Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress?
        defaultAddress,
    String? $__typename,
  });
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
      TRes> get defaultAddress;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders$nodes$customer _instance;

  final TRes Function(
      Query$Subscription$subscriptionContract$orders$nodes$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? defaultAddress = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Subscription$subscriptionContract$orders$nodes$customer(
        defaultAddress: defaultAddress == _undefined
            ? _instance.defaultAddress
            : (defaultAddress
                as Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
      TRes> get defaultAddress {
    final local$defaultAddress = _instance.defaultAddress;
    return local$defaultAddress == null
        ? CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
            .stub(_then(_instance))
        : CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
            local$defaultAddress, (e) => call(defaultAddress: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer(
      this._res);

  TRes _res;

  call({
    Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress?
        defaultAddress,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
          TRes>
      get defaultAddress =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
              .stub(_res);
}

class Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress {
  Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress({
    this.address1,
    this.address2,
    this.city,
    this.country,
    this.firstName,
    this.lastName,
    this.phone,
    this.province,
    this.zip,
    this.$__typename = 'MailingAddress',
  });

  factory Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$address2 = json['address2'];
    final l$city = json['city'];
    final l$country = json['country'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phone = json['phone'];
    final l$province = json['province'];
    final l$zip = json['zip'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
      address1: (l$address1 as String?),
      address2: (l$address2 as String?),
      city: (l$city as String?),
      country: (l$country as String?),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      phone: (l$phone as String?),
      province: (l$province as String?),
      zip: (l$zip as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? address1;

  final String? address2;

  final String? city;

  final String? country;

  final String? firstName;

  final String? lastName;

  final String? phone;

  final String? province;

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
    final l$country = country;
    _resultData['country'] = l$country;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$province = province;
    _resultData['province'] = l$province;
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
    final l$country = country;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$phone = phone;
    final l$province = province;
    final l$zip = zip;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address1,
      l$address2,
      l$city,
      l$country,
      l$firstName,
      l$lastName,
      l$phone,
      l$province,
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
            is Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress) ||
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
    final l$country = country;
    final lOther$country = other.country;
    if (l$country != lOther$country) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$province = province;
    final lOther$province = other.province;
    if (l$province != lOther$province) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
    on Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress {
  CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
          Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
    Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress;

  factory CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress;

  TRes call({
    String? address1,
    String? address2,
    String? city,
    String? country,
    String? firstName,
    String? lastName,
    String? phone,
    String? province,
    String? zip,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? address2 = _undefined,
    Object? city = _undefined,
    Object? country = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phone = _undefined,
    Object? province = _undefined,
    Object? zip = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
        address1:
            address1 == _undefined ? _instance.address1 : (address1 as String?),
        address2:
            address2 == _undefined ? _instance.address2 : (address2 as String?),
        city: city == _undefined ? _instance.city : (city as String?),
        country:
            country == _undefined ? _instance.country : (country as String?),
        firstName: firstName == _undefined
            ? _instance.firstName
            : (firstName as String?),
        lastName:
            lastName == _undefined ? _instance.lastName : (lastName as String?),
        phone: phone == _undefined ? _instance.phone : (phone as String?),
        province:
            province == _undefined ? _instance.province : (province as String?),
        zip: zip == _undefined ? _instance.zip : (zip as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$orders$nodes$customer$defaultAddress(
      this._res);

  TRes _res;

  call({
    String? address1,
    String? address2,
    String? city,
    String? country,
    String? firstName,
    String? lastName,
    String? phone,
    String? province,
    String? zip,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$deliveryMethod {
  Query$Subscription$subscriptionContract$deliveryMethod(
      {required this.$__typename});

  factory Query$Subscription$subscriptionContract$deliveryMethod.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "SubscriptionDeliveryMethodLocalDelivery":
        return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery
            .fromJson(json);

      case "SubscriptionDeliveryMethodShipping":
        return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping
            .fromJson(json);

      case "SubscriptionDeliveryMethodPickup":
        return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$Subscription$subscriptionContract$deliveryMethod(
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
    if (!(other is Query$Subscription$subscriptionContract$deliveryMethod) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod
    on Query$Subscription$subscriptionContract$deliveryMethod {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<
          Query$Subscription$subscriptionContract$deliveryMethod>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery)
        subscriptionDeliveryMethodLocalDelivery,
    required _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping)
        subscriptionDeliveryMethodShipping,
    required _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup)
        subscriptionDeliveryMethodPickup,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SubscriptionDeliveryMethodLocalDelivery":
        return subscriptionDeliveryMethodLocalDelivery(this
            as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery);

      case "SubscriptionDeliveryMethodShipping":
        return subscriptionDeliveryMethodShipping(this
            as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping);

      case "SubscriptionDeliveryMethodPickup":
        return subscriptionDeliveryMethodPickup(this
            as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery)?
        subscriptionDeliveryMethodLocalDelivery,
    _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping)?
        subscriptionDeliveryMethodShipping,
    _T Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup)?
        subscriptionDeliveryMethodPickup,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SubscriptionDeliveryMethodLocalDelivery":
        if (subscriptionDeliveryMethodLocalDelivery != null) {
          return subscriptionDeliveryMethodLocalDelivery(this
              as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery);
        } else {
          return orElse();
        }

      case "SubscriptionDeliveryMethodShipping":
        if (subscriptionDeliveryMethodShipping != null) {
          return subscriptionDeliveryMethodShipping(this
              as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping);
        } else {
          return orElse();
        }

      case "SubscriptionDeliveryMethodPickup":
        if (subscriptionDeliveryMethodPickup != null) {
          return subscriptionDeliveryMethodPickup(this
              as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod(
    Query$Subscription$subscriptionContract$deliveryMethod instance,
    TRes Function(Query$Subscription$subscriptionContract$deliveryMethod) then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod<TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod _instance;

  final TRes Function(Query$Subscription$subscriptionContract$deliveryMethod)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) =>
      _then(Query$Subscription$subscriptionContract$deliveryMethod(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod<TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery
    implements Query$Subscription$subscriptionContract$deliveryMethod {
  Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery({
    this.$__typename = 'SubscriptionDeliveryMethodLocalDelivery',
    required this.address,
  });

  factory Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    final l$address = json['address'];
    return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
      $__typename: (l$$__typename as String),
      address:
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
              .fromJson((l$address as Map<String, dynamic>)),
    );
  }

  final String $__typename;

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
      address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    final l$address = address;
    _resultData['address'] = l$address.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    final l$address = address;
    return Object.hashAll([
      l$$__typename,
      l$address,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery
    on Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery;

  TRes call({
    String? $__typename,
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address?
        address,
  });
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
      TRes> get address;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? $__typename = _undefined,
    Object? address = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
        address: address == _undefined || address == null
            ? _instance.address
            : (address
                as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address),
      ));

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
      TRes> get address {
    final local$address = _instance.address;
    return CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
        local$address, (e) => call(address: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery(
      this._res);

  TRes _res;

  call({
    String? $__typename,
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address?
        address,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
          TRes>
      get address =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
              .stub(_res);
}

class Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address {
  Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address({
    this.address1,
    this.city,
    this.$__typename = 'SubscriptionMailingAddress',
  });

  factory Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$city = json['city'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
      address1: (l$address1 as String?),
      city: (l$city as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? address1;

  final String? city;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address1 = address1;
    _resultData['address1'] = l$address1;
    final l$city = city;
    _resultData['city'] = l$city;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address1 = address1;
    final l$city = city;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address1,
      l$city,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address1 = address1;
    final lOther$address1 = other.address1;
    if (l$address1 != lOther$address1) {
      return false;
    }
    final l$city = city;
    final lOther$city = other.city;
    if (l$city != lOther$city) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
    on Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address;

  TRes call({
    String? address1,
    String? city,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? city = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
        address1:
            address1 == _undefined ? _instance.address1 : (address1 as String?),
        city: city == _undefined ? _instance.city : (city as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery$address(
      this._res);

  TRes _res;

  call({
    String? address1,
    String? city,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping
    implements Query$Subscription$subscriptionContract$deliveryMethod {
  Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping({
    this.$__typename = 'SubscriptionDeliveryMethodShipping',
    required this.address,
  });

  factory Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    final l$address = json['address'];
    return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
      $__typename: (l$$__typename as String),
      address:
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
              .fromJson((l$address as Map<String, dynamic>)),
    );
  }

  final String $__typename;

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
      address;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    final l$address = address;
    _resultData['address'] = l$address.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    final l$address = address;
    return Object.hashAll([
      l$$__typename,
      l$address,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping
    on Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping;

  TRes call({
    String? $__typename,
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address?
        address,
  });
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
      TRes> get address;
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? $__typename = _undefined,
    Object? address = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
        address: address == _undefined || address == null
            ? _instance.address
            : (address
                as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address),
      ));

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
      TRes> get address {
    final local$address = _instance.address;
    return CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
        local$address, (e) => call(address: e));
  }
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping(
      this._res);

  TRes _res;

  call({
    String? $__typename,
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address?
        address,
  }) =>
      _res;

  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
          TRes>
      get address =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
              .stub(_res);
}

class Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address {
  Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address({
    this.address1,
    this.city,
    this.$__typename = 'SubscriptionMailingAddress',
  });

  factory Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$city = json['city'];
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
      address1: (l$address1 as String?),
      city: (l$city as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? address1;

  final String? city;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address1 = address1;
    _resultData['address1'] = l$address1;
    final l$city = city;
    _resultData['city'] = l$city;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address1 = address1;
    final l$city = city;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address1,
      l$city,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address1 = address1;
    final lOther$address1 = other.address1;
    if (l$address1 != lOther$address1) {
      return false;
    }
    final l$city = city;
    final lOther$city = other.city;
    if (l$city != lOther$city) {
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
    on Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address;

  TRes call({
    String? address1,
    String? city,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? city = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
        address1:
            address1 == _undefined ? _instance.address1 : (address1 as String?),
        city: city == _undefined ? _instance.city : (city as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping$address(
      this._res);

  TRes _res;

  call({
    String? address1,
    String? city,
    String? $__typename,
  }) =>
      _res;
}

class Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup
    implements Query$Subscription$subscriptionContract$deliveryMethod {
  Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
      {this.$__typename = 'SubscriptionDeliveryMethodPickup'});

  factory Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    return Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
        $__typename: (l$$__typename as String));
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
            is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup) ||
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

extension UtilityExtension$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup
    on Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup {
  CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup>
      get copyWith =>
          CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
    TRes> {
  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
    Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup
        instance,
    TRes Function(
            Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup)
        then,
  ) = _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup;

  factory CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
            TRes> {
  _CopyWithImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
    this._instance,
    this._then,
  );

  final Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup
      _instance;

  final TRes Function(
          Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
        TRes>
    implements
        CopyWith$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup<
            TRes> {
  _CopyWithStubImpl$Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodPickup(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}
