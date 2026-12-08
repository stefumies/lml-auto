import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$update_customer {
  factory Variables$Mutation$update_customer({
    required String cartId,
    required Input$CartBuyerIdentityInput buyerIdentity,
  }) =>
      Variables$Mutation$update_customer._({
        r'cartId': cartId,
        r'buyerIdentity': buyerIdentity,
      });

  Variables$Mutation$update_customer._(this._$data);

  factory Variables$Mutation$update_customer.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$cartId = data['cartId'];
    result$data['cartId'] = (l$cartId as String);
    final l$buyerIdentity = data['buyerIdentity'];
    result$data['buyerIdentity'] = Input$CartBuyerIdentityInput.fromJson(
        (l$buyerIdentity as Map<String, dynamic>));
    return Variables$Mutation$update_customer._(result$data);
  }

  Map<String, dynamic> _$data;

  String get cartId => (_$data['cartId'] as String);

  Input$CartBuyerIdentityInput get buyerIdentity =>
      (_$data['buyerIdentity'] as Input$CartBuyerIdentityInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$cartId = cartId;
    result$data['cartId'] = l$cartId;
    final l$buyerIdentity = buyerIdentity;
    result$data['buyerIdentity'] = l$buyerIdentity.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$update_customer<
          Variables$Mutation$update_customer>
      get copyWith => CopyWith$Variables$Mutation$update_customer(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$update_customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartId = cartId;
    final lOther$cartId = other.cartId;
    if (l$cartId != lOther$cartId) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$cartId = cartId;
    final l$buyerIdentity = buyerIdentity;
    return Object.hashAll([
      l$cartId,
      l$buyerIdentity,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$update_customer<TRes> {
  factory CopyWith$Variables$Mutation$update_customer(
    Variables$Mutation$update_customer instance,
    TRes Function(Variables$Mutation$update_customer) then,
  ) = _CopyWithImpl$Variables$Mutation$update_customer;

  factory CopyWith$Variables$Mutation$update_customer.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$update_customer;

  TRes call({
    String? cartId,
    Input$CartBuyerIdentityInput? buyerIdentity,
  });
}

class _CopyWithImpl$Variables$Mutation$update_customer<TRes>
    implements CopyWith$Variables$Mutation$update_customer<TRes> {
  _CopyWithImpl$Variables$Mutation$update_customer(
    this._instance,
    this._then,
  );

  final Variables$Mutation$update_customer _instance;

  final TRes Function(Variables$Mutation$update_customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cartId = _undefined,
    Object? buyerIdentity = _undefined,
  }) =>
      _then(Variables$Mutation$update_customer._({
        ..._instance._$data,
        if (cartId != _undefined && cartId != null)
          'cartId': (cartId as String),
        if (buyerIdentity != _undefined && buyerIdentity != null)
          'buyerIdentity': (buyerIdentity as Input$CartBuyerIdentityInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$update_customer<TRes>
    implements CopyWith$Variables$Mutation$update_customer<TRes> {
  _CopyWithStubImpl$Variables$Mutation$update_customer(this._res);

  TRes _res;

  call({
    String? cartId,
    Input$CartBuyerIdentityInput? buyerIdentity,
  }) =>
      _res;
}

class Mutation$update_customer {
  Mutation$update_customer({
    this.cartBuyerIdentityUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$update_customer.fromJson(Map<String, dynamic> json) {
    final l$cartBuyerIdentityUpdate = json['cartBuyerIdentityUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$update_customer(
      cartBuyerIdentityUpdate: l$cartBuyerIdentityUpdate == null
          ? null
          : Mutation$update_customer$cartBuyerIdentityUpdate.fromJson(
              (l$cartBuyerIdentityUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$update_customer$cartBuyerIdentityUpdate?
      cartBuyerIdentityUpdate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cartBuyerIdentityUpdate = cartBuyerIdentityUpdate;
    _resultData['cartBuyerIdentityUpdate'] =
        l$cartBuyerIdentityUpdate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cartBuyerIdentityUpdate = cartBuyerIdentityUpdate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$cartBuyerIdentityUpdate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$update_customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartBuyerIdentityUpdate = cartBuyerIdentityUpdate;
    final lOther$cartBuyerIdentityUpdate = other.cartBuyerIdentityUpdate;
    if (l$cartBuyerIdentityUpdate != lOther$cartBuyerIdentityUpdate) {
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

extension UtilityExtension$Mutation$update_customer
    on Mutation$update_customer {
  CopyWith$Mutation$update_customer<Mutation$update_customer> get copyWith =>
      CopyWith$Mutation$update_customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$update_customer<TRes> {
  factory CopyWith$Mutation$update_customer(
    Mutation$update_customer instance,
    TRes Function(Mutation$update_customer) then,
  ) = _CopyWithImpl$Mutation$update_customer;

  factory CopyWith$Mutation$update_customer.stub(TRes res) =
      _CopyWithStubImpl$Mutation$update_customer;

  TRes call({
    Mutation$update_customer$cartBuyerIdentityUpdate? cartBuyerIdentityUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes>
      get cartBuyerIdentityUpdate;
}

class _CopyWithImpl$Mutation$update_customer<TRes>
    implements CopyWith$Mutation$update_customer<TRes> {
  _CopyWithImpl$Mutation$update_customer(
    this._instance,
    this._then,
  );

  final Mutation$update_customer _instance;

  final TRes Function(Mutation$update_customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cartBuyerIdentityUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$update_customer(
        cartBuyerIdentityUpdate: cartBuyerIdentityUpdate == _undefined
            ? _instance.cartBuyerIdentityUpdate
            : (cartBuyerIdentityUpdate
                as Mutation$update_customer$cartBuyerIdentityUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes>
      get cartBuyerIdentityUpdate {
    final local$cartBuyerIdentityUpdate = _instance.cartBuyerIdentityUpdate;
    return local$cartBuyerIdentityUpdate == null
        ? CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate(
            local$cartBuyerIdentityUpdate,
            (e) => call(cartBuyerIdentityUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$update_customer<TRes>
    implements CopyWith$Mutation$update_customer<TRes> {
  _CopyWithStubImpl$Mutation$update_customer(this._res);

  TRes _res;

  call({
    Mutation$update_customer$cartBuyerIdentityUpdate? cartBuyerIdentityUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes>
      get cartBuyerIdentityUpdate =>
          CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate.stub(_res);
}

const documentNodeMutationupdate_customer = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'update_customer'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'cartId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'buyerIdentity')),
        type: NamedTypeNode(
          name: NameNode(value: 'CartBuyerIdentityInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'cartBuyerIdentityUpdate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'cartId'),
            value: VariableNode(name: NameNode(value: 'cartId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'buyerIdentity'),
            value: VariableNode(name: NameNode(value: 'buyerIdentity')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'cart'),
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
                    name: NameNode(value: 'countryCode'),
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
Mutation$update_customer _parserFn$Mutation$update_customer(
        Map<String, dynamic> data) =>
    Mutation$update_customer.fromJson(data);
typedef OnMutationCompleted$Mutation$update_customer = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$update_customer?,
);

class Options$Mutation$update_customer
    extends graphql.MutationOptions<Mutation$update_customer> {
  Options$Mutation$update_customer({
    String? operationName,
    required Variables$Mutation$update_customer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$update_customer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$update_customer? onCompleted,
    graphql.OnMutationUpdate<Mutation$update_customer>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null
                        ? null
                        : _parserFn$Mutation$update_customer(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdate_customer,
          parserFn: _parserFn$Mutation$update_customer,
        );

  final OnMutationCompleted$Mutation$update_customer? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$update_customer
    extends graphql.WatchQueryOptions<Mutation$update_customer> {
  WatchOptions$Mutation$update_customer({
    String? operationName,
    required Variables$Mutation$update_customer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$update_customer? typedOptimisticResult,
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
          document: documentNodeMutationupdate_customer,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$update_customer,
        );
}

extension ClientExtension$Mutation$update_customer on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$update_customer>> mutate$update_customer(
          Options$Mutation$update_customer options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$update_customer>
      watchMutation$update_customer(
              WatchOptions$Mutation$update_customer options) =>
          this.watchMutation(options);
}

class Mutation$update_customer$HookResult {
  Mutation$update_customer$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$update_customer runMutation;

  final graphql.QueryResult<Mutation$update_customer> result;
}

Mutation$update_customer$HookResult useMutation$update_customer(
    [WidgetOptions$Mutation$update_customer? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$update_customer());
  return Mutation$update_customer$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$update_customer>
    useWatchMutation$update_customer(
            WatchOptions$Mutation$update_customer options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$update_customer
    extends graphql.MutationOptions<Mutation$update_customer> {
  WidgetOptions$Mutation$update_customer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$update_customer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$update_customer? onCompleted,
    graphql.OnMutationUpdate<Mutation$update_customer>? update,
    graphql.OnError? onError,
  })  : onCompletedWithParsed = onCompleted,
        super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          onCompleted: onCompleted == null
              ? null
              : (data) => onCompleted(
                    data,
                    data == null
                        ? null
                        : _parserFn$Mutation$update_customer(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdate_customer,
          parserFn: _parserFn$Mutation$update_customer,
        );

  final OnMutationCompleted$Mutation$update_customer? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$update_customer
    = graphql.MultiSourceResult<Mutation$update_customer> Function(
  Variables$Mutation$update_customer, {
  Object? optimisticResult,
  Mutation$update_customer? typedOptimisticResult,
});
typedef Builder$Mutation$update_customer = widgets.Widget Function(
  RunMutation$Mutation$update_customer,
  graphql.QueryResult<Mutation$update_customer>?,
);

class Mutation$update_customer$Widget
    extends graphql_flutter.Mutation<Mutation$update_customer> {
  Mutation$update_customer$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$update_customer? options,
    required Builder$Mutation$update_customer builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$update_customer(),
          builder: (
            run,
            result,
          ) =>
              builder(
            (
              variables, {
              optimisticResult,
              typedOptimisticResult,
            }) =>
                run(
              variables.toJson(),
              optimisticResult:
                  optimisticResult ?? typedOptimisticResult?.toJson(),
            ),
            result,
          ),
        );
}

class Mutation$update_customer$cartBuyerIdentityUpdate {
  Mutation$update_customer$cartBuyerIdentityUpdate({
    this.cart,
    this.$__typename = 'CartBuyerIdentityUpdatePayload',
  });

  factory Mutation$update_customer$cartBuyerIdentityUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$cart = json['cart'];
    final l$$__typename = json['__typename'];
    return Mutation$update_customer$cartBuyerIdentityUpdate(
      cart: l$cart == null
          ? null
          : Mutation$update_customer$cartBuyerIdentityUpdate$cart.fromJson(
              (l$cart as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$update_customer$cartBuyerIdentityUpdate$cart? cart;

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
    if (!(other is Mutation$update_customer$cartBuyerIdentityUpdate) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$update_customer$cartBuyerIdentityUpdate
    on Mutation$update_customer$cartBuyerIdentityUpdate {
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<
          Mutation$update_customer$cartBuyerIdentityUpdate>
      get copyWith => CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes> {
  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate(
    Mutation$update_customer$cartBuyerIdentityUpdate instance,
    TRes Function(Mutation$update_customer$cartBuyerIdentityUpdate) then,
  ) = _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate;

  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate;

  TRes call({
    Mutation$update_customer$cartBuyerIdentityUpdate$cart? cart,
    String? $__typename,
  });
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes> get cart;
}

class _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate<TRes>
    implements CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes> {
  _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate(
    this._instance,
    this._then,
  );

  final Mutation$update_customer$cartBuyerIdentityUpdate _instance;

  final TRes Function(Mutation$update_customer$cartBuyerIdentityUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cart = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$update_customer$cartBuyerIdentityUpdate(
        cart: cart == _undefined
            ? _instance.cart
            : (cart as Mutation$update_customer$cartBuyerIdentityUpdate$cart?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes>
      get cart {
    final local$cart = _instance.cart;
    return local$cart == null
        ? CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart.stub(
            _then(_instance))
        : CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart(
            local$cart, (e) => call(cart: e));
  }
}

class _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate<TRes>
    implements CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate<TRes> {
  _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate(this._res);

  TRes _res;

  call({
    Mutation$update_customer$cartBuyerIdentityUpdate$cart? cart,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes>
      get cart =>
          CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart.stub(
              _res);
}

class Mutation$update_customer$cartBuyerIdentityUpdate$cart {
  Mutation$update_customer$cartBuyerIdentityUpdate$cart({
    required this.id,
    required this.buyerIdentity,
    this.$__typename = 'Cart',
  });

  factory Mutation$update_customer$cartBuyerIdentityUpdate$cart.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$buyerIdentity = json['buyerIdentity'];
    final l$$__typename = json['__typename'];
    return Mutation$update_customer$cartBuyerIdentityUpdate$cart(
      id: (l$id as String),
      buyerIdentity:
          Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
              .fromJson((l$buyerIdentity as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
      buyerIdentity;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$buyerIdentity = buyerIdentity;
    _resultData['buyerIdentity'] = l$buyerIdentity.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$buyerIdentity = buyerIdentity;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$buyerIdentity,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$update_customer$cartBuyerIdentityUpdate$cart) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (l$buyerIdentity != lOther$buyerIdentity) {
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

extension UtilityExtension$Mutation$update_customer$cartBuyerIdentityUpdate$cart
    on Mutation$update_customer$cartBuyerIdentityUpdate$cart {
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<
          Mutation$update_customer$cartBuyerIdentityUpdate$cart>
      get copyWith =>
          CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<
    TRes> {
  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart(
    Mutation$update_customer$cartBuyerIdentityUpdate$cart instance,
    TRes Function(Mutation$update_customer$cartBuyerIdentityUpdate$cart) then,
  ) = _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart;

  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart;

  TRes call({
    String? id,
    Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity?
        buyerIdentity,
    String? $__typename,
  });
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
      TRes> get buyerIdentity;
}

class _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes>
    implements
        CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes> {
  _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart(
    this._instance,
    this._then,
  );

  final Mutation$update_customer$cartBuyerIdentityUpdate$cart _instance;

  final TRes Function(Mutation$update_customer$cartBuyerIdentityUpdate$cart)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? buyerIdentity = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$update_customer$cartBuyerIdentityUpdate$cart(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        buyerIdentity: buyerIdentity == _undefined || buyerIdentity == null
            ? _instance.buyerIdentity
            : (buyerIdentity
                as Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
      TRes> get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
        local$buyerIdentity, (e) => call(buyerIdentity: e));
  }
}

class _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart<
        TRes>
    implements
        CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart<TRes> {
  _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity?
        buyerIdentity,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
          TRes>
      get buyerIdentity =>
          CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
              .stub(_res);
}

class Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity {
  Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity({
    this.email,
    this.phone,
    this.countryCode,
    this.$__typename = 'CartBuyerIdentity',
  });

  factory Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$phone = json['phone'];
    final l$countryCode = json['countryCode'];
    final l$$__typename = json['__typename'];
    return Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
      email: (l$email as String?),
      phone: (l$phone as String?),
      countryCode: l$countryCode == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? phone;

  final Enum$CountryCode? countryCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$countryCode = countryCode;
    _resultData['countryCode'] =
        l$countryCode == null ? null : toJson$Enum$CountryCode(l$countryCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$phone = phone;
    final l$countryCode = countryCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$phone,
      l$countryCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity) ||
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
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (l$countryCode != lOther$countryCode) {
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

extension UtilityExtension$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
    on Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity {
  CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
          Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity>
      get copyWith =>
          CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
    TRes> {
  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
    Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
        instance,
    TRes Function(
            Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity)
        then,
  ) = _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity;

  factory CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity;

  TRes call({
    String? email,
    String? phone,
    Enum$CountryCode? countryCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
        TRes>
    implements
        CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
            TRes> {
  _CopyWithImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
    this._instance,
    this._then,
  );

  final Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity
      _instance;

  final TRes Function(
          Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? countryCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
        email: email == _undefined ? _instance.email : (email as String?),
        phone: phone == _undefined ? _instance.phone : (phone as String?),
        countryCode: countryCode == _undefined
            ? _instance.countryCode
            : (countryCode as Enum$CountryCode?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
        TRes>
    implements
        CopyWith$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity<
            TRes> {
  _CopyWithStubImpl$Mutation$update_customer$cartBuyerIdentityUpdate$cart$buyerIdentity(
      this._res);

  TRes _res;

  call({
    String? email,
    String? phone,
    Enum$CountryCode? countryCode,
    String? $__typename,
  }) =>
      _res;
}
