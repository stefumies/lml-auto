import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$sellingPlanGroupAddProducts {
  factory Variables$Mutation$sellingPlanGroupAddProducts({
    required String id,
    required List<String> productIds,
  }) =>
      Variables$Mutation$sellingPlanGroupAddProducts._({
        r'id': id,
        r'productIds': productIds,
      });

  Variables$Mutation$sellingPlanGroupAddProducts._(this._$data);

  factory Variables$Mutation$sellingPlanGroupAddProducts.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    final l$productIds = data['productIds'];
    result$data['productIds'] =
        (l$productIds as List<dynamic>).map((e) => (e as String)).toList();
    return Variables$Mutation$sellingPlanGroupAddProducts._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  List<String> get productIds => (_$data['productIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    final l$productIds = productIds;
    result$data['productIds'] = l$productIds.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$sellingPlanGroupAddProducts<
          Variables$Mutation$sellingPlanGroupAddProducts>
      get copyWith => CopyWith$Variables$Mutation$sellingPlanGroupAddProducts(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$sellingPlanGroupAddProducts) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$productIds = productIds;
    final lOther$productIds = other.productIds;
    if (l$productIds.length != lOther$productIds.length) {
      return false;
    }
    for (int i = 0; i < l$productIds.length; i++) {
      final l$productIds$entry = l$productIds[i];
      final lOther$productIds$entry = lOther$productIds[i];
      if (l$productIds$entry != lOther$productIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$productIds = productIds;
    return Object.hashAll([
      l$id,
      Object.hashAll(l$productIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$sellingPlanGroupAddProducts<TRes> {
  factory CopyWith$Variables$Mutation$sellingPlanGroupAddProducts(
    Variables$Mutation$sellingPlanGroupAddProducts instance,
    TRes Function(Variables$Mutation$sellingPlanGroupAddProducts) then,
  ) = _CopyWithImpl$Variables$Mutation$sellingPlanGroupAddProducts;

  factory CopyWith$Variables$Mutation$sellingPlanGroupAddProducts.stub(
          TRes res) =
      _CopyWithStubImpl$Variables$Mutation$sellingPlanGroupAddProducts;

  TRes call({
    String? id,
    List<String>? productIds,
  });
}

class _CopyWithImpl$Variables$Mutation$sellingPlanGroupAddProducts<TRes>
    implements CopyWith$Variables$Mutation$sellingPlanGroupAddProducts<TRes> {
  _CopyWithImpl$Variables$Mutation$sellingPlanGroupAddProducts(
    this._instance,
    this._then,
  );

  final Variables$Mutation$sellingPlanGroupAddProducts _instance;

  final TRes Function(Variables$Mutation$sellingPlanGroupAddProducts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? productIds = _undefined,
  }) =>
      _then(Variables$Mutation$sellingPlanGroupAddProducts._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
        if (productIds != _undefined && productIds != null)
          'productIds': (productIds as List<String>),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$sellingPlanGroupAddProducts<TRes>
    implements CopyWith$Variables$Mutation$sellingPlanGroupAddProducts<TRes> {
  _CopyWithStubImpl$Variables$Mutation$sellingPlanGroupAddProducts(this._res);

  TRes _res;

  call({
    String? id,
    List<String>? productIds,
  }) =>
      _res;
}

class Mutation$sellingPlanGroupAddProducts {
  Mutation$sellingPlanGroupAddProducts({
    this.sellingPlanGroupAddProducts,
    this.$__typename = 'Mutation',
  });

  factory Mutation$sellingPlanGroupAddProducts.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlanGroupAddProducts = json['sellingPlanGroupAddProducts'];
    final l$$__typename = json['__typename'];
    return Mutation$sellingPlanGroupAddProducts(
      sellingPlanGroupAddProducts: l$sellingPlanGroupAddProducts == null
          ? null
          : Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts
              .fromJson(
                  (l$sellingPlanGroupAddProducts as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts?
      sellingPlanGroupAddProducts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlanGroupAddProducts = sellingPlanGroupAddProducts;
    _resultData['sellingPlanGroupAddProducts'] =
        l$sellingPlanGroupAddProducts?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlanGroupAddProducts = sellingPlanGroupAddProducts;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlanGroupAddProducts,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$sellingPlanGroupAddProducts) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlanGroupAddProducts = sellingPlanGroupAddProducts;
    final lOther$sellingPlanGroupAddProducts =
        other.sellingPlanGroupAddProducts;
    if (l$sellingPlanGroupAddProducts != lOther$sellingPlanGroupAddProducts) {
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

extension UtilityExtension$Mutation$sellingPlanGroupAddProducts
    on Mutation$sellingPlanGroupAddProducts {
  CopyWith$Mutation$sellingPlanGroupAddProducts<
          Mutation$sellingPlanGroupAddProducts>
      get copyWith => CopyWith$Mutation$sellingPlanGroupAddProducts(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$sellingPlanGroupAddProducts<TRes> {
  factory CopyWith$Mutation$sellingPlanGroupAddProducts(
    Mutation$sellingPlanGroupAddProducts instance,
    TRes Function(Mutation$sellingPlanGroupAddProducts) then,
  ) = _CopyWithImpl$Mutation$sellingPlanGroupAddProducts;

  factory CopyWith$Mutation$sellingPlanGroupAddProducts.stub(TRes res) =
      _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts;

  TRes call({
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts?
        sellingPlanGroupAddProducts,
    String? $__typename,
  });
  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
      TRes> get sellingPlanGroupAddProducts;
}

class _CopyWithImpl$Mutation$sellingPlanGroupAddProducts<TRes>
    implements CopyWith$Mutation$sellingPlanGroupAddProducts<TRes> {
  _CopyWithImpl$Mutation$sellingPlanGroupAddProducts(
    this._instance,
    this._then,
  );

  final Mutation$sellingPlanGroupAddProducts _instance;

  final TRes Function(Mutation$sellingPlanGroupAddProducts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlanGroupAddProducts = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$sellingPlanGroupAddProducts(
        sellingPlanGroupAddProducts: sellingPlanGroupAddProducts == _undefined
            ? _instance.sellingPlanGroupAddProducts
            : (sellingPlanGroupAddProducts
                as Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
      TRes> get sellingPlanGroupAddProducts {
    final local$sellingPlanGroupAddProducts =
        _instance.sellingPlanGroupAddProducts;
    return local$sellingPlanGroupAddProducts == null
        ? CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts
            .stub(_then(_instance))
        : CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
            local$sellingPlanGroupAddProducts,
            (e) => call(sellingPlanGroupAddProducts: e));
  }
}

class _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts<TRes>
    implements CopyWith$Mutation$sellingPlanGroupAddProducts<TRes> {
  _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts(this._res);

  TRes _res;

  call({
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts?
        sellingPlanGroupAddProducts,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
          TRes>
      get sellingPlanGroupAddProducts =>
          CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts
              .stub(_res);
}

const documentNodeMutationsellingPlanGroupAddProducts =
    DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'sellingPlanGroupAddProducts'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'id')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'productIds')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'ID'),
            isNonNull: true,
          ),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'sellingPlanGroupAddProducts'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'id'),
            value: VariableNode(name: NameNode(value: 'id')),
          ),
          ArgumentNode(
            name: NameNode(value: 'productIds'),
            value: VariableNode(name: NameNode(value: 'productIds')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'sellingPlanGroup'),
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
            name: NameNode(value: 'userErrors'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'field'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'message'),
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
]);
Mutation$sellingPlanGroupAddProducts
    _parserFn$Mutation$sellingPlanGroupAddProducts(Map<String, dynamic> data) =>
        Mutation$sellingPlanGroupAddProducts.fromJson(data);
typedef OnMutationCompleted$Mutation$sellingPlanGroupAddProducts
    = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$sellingPlanGroupAddProducts?,
);

class Options$Mutation$sellingPlanGroupAddProducts
    extends graphql.MutationOptions<Mutation$sellingPlanGroupAddProducts> {
  Options$Mutation$sellingPlanGroupAddProducts({
    String? operationName,
    required Variables$Mutation$sellingPlanGroupAddProducts variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$sellingPlanGroupAddProducts? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$sellingPlanGroupAddProducts? onCompleted,
    graphql.OnMutationUpdate<Mutation$sellingPlanGroupAddProducts>? update,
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
                        : _parserFn$Mutation$sellingPlanGroupAddProducts(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationsellingPlanGroupAddProducts,
          parserFn: _parserFn$Mutation$sellingPlanGroupAddProducts,
        );

  final OnMutationCompleted$Mutation$sellingPlanGroupAddProducts?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$sellingPlanGroupAddProducts
    extends graphql.WatchQueryOptions<Mutation$sellingPlanGroupAddProducts> {
  WatchOptions$Mutation$sellingPlanGroupAddProducts({
    String? operationName,
    required Variables$Mutation$sellingPlanGroupAddProducts variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$sellingPlanGroupAddProducts? typedOptimisticResult,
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
          document: documentNodeMutationsellingPlanGroupAddProducts,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$sellingPlanGroupAddProducts,
        );
}

extension ClientExtension$Mutation$sellingPlanGroupAddProducts
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$sellingPlanGroupAddProducts>>
      mutate$sellingPlanGroupAddProducts(
              Options$Mutation$sellingPlanGroupAddProducts options) async =>
          await this.mutate(options);

  graphql.ObservableQuery<Mutation$sellingPlanGroupAddProducts>
      watchMutation$sellingPlanGroupAddProducts(
              WatchOptions$Mutation$sellingPlanGroupAddProducts options) =>
          this.watchMutation(options);
}

class Mutation$sellingPlanGroupAddProducts$HookResult {
  Mutation$sellingPlanGroupAddProducts$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$sellingPlanGroupAddProducts runMutation;

  final graphql.QueryResult<Mutation$sellingPlanGroupAddProducts> result;
}

Mutation$sellingPlanGroupAddProducts$HookResult
    useMutation$sellingPlanGroupAddProducts(
        [WidgetOptions$Mutation$sellingPlanGroupAddProducts? options]) {
  final result = graphql_flutter.useMutation(
      options ?? WidgetOptions$Mutation$sellingPlanGroupAddProducts());
  return Mutation$sellingPlanGroupAddProducts$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$sellingPlanGroupAddProducts>
    useWatchMutation$sellingPlanGroupAddProducts(
            WatchOptions$Mutation$sellingPlanGroupAddProducts options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$sellingPlanGroupAddProducts
    extends graphql.MutationOptions<Mutation$sellingPlanGroupAddProducts> {
  WidgetOptions$Mutation$sellingPlanGroupAddProducts({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$sellingPlanGroupAddProducts? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$sellingPlanGroupAddProducts? onCompleted,
    graphql.OnMutationUpdate<Mutation$sellingPlanGroupAddProducts>? update,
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
                        : _parserFn$Mutation$sellingPlanGroupAddProducts(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationsellingPlanGroupAddProducts,
          parserFn: _parserFn$Mutation$sellingPlanGroupAddProducts,
        );

  final OnMutationCompleted$Mutation$sellingPlanGroupAddProducts?
      onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$sellingPlanGroupAddProducts
    = graphql.MultiSourceResult<Mutation$sellingPlanGroupAddProducts> Function(
  Variables$Mutation$sellingPlanGroupAddProducts, {
  Object? optimisticResult,
  Mutation$sellingPlanGroupAddProducts? typedOptimisticResult,
});
typedef Builder$Mutation$sellingPlanGroupAddProducts = widgets.Widget Function(
  RunMutation$Mutation$sellingPlanGroupAddProducts,
  graphql.QueryResult<Mutation$sellingPlanGroupAddProducts>?,
);

class Mutation$sellingPlanGroupAddProducts$Widget
    extends graphql_flutter.Mutation<Mutation$sellingPlanGroupAddProducts> {
  Mutation$sellingPlanGroupAddProducts$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$sellingPlanGroupAddProducts? options,
    required Builder$Mutation$sellingPlanGroupAddProducts builder,
  }) : super(
          key: key,
          options:
              options ?? WidgetOptions$Mutation$sellingPlanGroupAddProducts(),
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

class Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts {
  Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts({
    this.sellingPlanGroup,
    required this.userErrors,
    this.$__typename = 'SellingPlanGroupAddProductsPayload',
  });

  factory Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts.fromJson(
      Map<String, dynamic> json) {
    final l$sellingPlanGroup = json['sellingPlanGroup'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
      sellingPlanGroup: l$sellingPlanGroup == null
          ? null
          : Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
              .fromJson((l$sellingPlanGroup as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup?
      sellingPlanGroup;

  final List<
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlanGroup = sellingPlanGroup;
    _resultData['sellingPlanGroup'] = l$sellingPlanGroup?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlanGroup = sellingPlanGroup;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlanGroup,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlanGroup = sellingPlanGroup;
    final lOther$sellingPlanGroup = other.sellingPlanGroup;
    if (l$sellingPlanGroup != lOther$sellingPlanGroup) {
      return false;
    }
    final l$userErrors = userErrors;
    final lOther$userErrors = other.userErrors;
    if (l$userErrors.length != lOther$userErrors.length) {
      return false;
    }
    for (int i = 0; i < l$userErrors.length; i++) {
      final l$userErrors$entry = l$userErrors[i];
      final lOther$userErrors$entry = lOther$userErrors[i];
      if (l$userErrors$entry != lOther$userErrors$entry) {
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

extension UtilityExtension$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts
    on Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts {
  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts>
      get copyWith =>
          CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
    TRes> {
  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts instance,
    TRes Function(
            Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts)
        then,
  ) = _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts;

  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts;

  TRes call({
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup?
        sellingPlanGroup,
    List<Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
      TRes> get sellingPlanGroup;
  TRes userErrors(
      Iterable<Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
                      Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
            TRes> {
  _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
    this._instance,
    this._then,
  );

  final Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts
      _instance;

  final TRes Function(
      Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlanGroup = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
        sellingPlanGroup: sellingPlanGroup == _undefined
            ? _instance.sellingPlanGroup
            : (sellingPlanGroup
                as Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
      TRes> get sellingPlanGroup {
    final local$sellingPlanGroup = _instance.sellingPlanGroup;
    return local$sellingPlanGroup == null
        ? CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
            .stub(_then(_instance))
        : CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
            local$sellingPlanGroup, (e) => call(sellingPlanGroup: e));
  }

  TRes userErrors(
          Iterable<Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
                          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts<
            TRes> {
  _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts(
      this._res);

  TRes _res;

  call({
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup?
        sellingPlanGroup,
    List<Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
          TRes>
      get sellingPlanGroup =>
          CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup {
  Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup({
    required this.id,
    this.$__typename = 'SellingPlanGroup',
  });

  factory Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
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
            is Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup) ||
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

extension UtilityExtension$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
    on Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup {
  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup>
      get copyWith =>
          CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
    TRes> {
  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
        instance,
    TRes Function(
            Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup)
        then,
  ) = _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup;

  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
            TRes> {
  _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
    this._instance,
    this._then,
  );

  final Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup
      _instance;

  final TRes Function(
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup<
            TRes> {
  _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$sellingPlanGroup(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors {
  Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors({
    this.field,
    required this.message,
    this.$__typename = 'SellingPlanGroupUserError',
  });

  factory Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String>? field;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$field = field;
    _resultData['field'] = l$field?.map((e) => e).toList();
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$field = field;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$field == null ? null : Object.hashAll(l$field.map((v) => v)),
      l$message,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$field = field;
    final lOther$field = other.field;
    if (l$field != null && lOther$field != null) {
      if (l$field.length != lOther$field.length) {
        return false;
      }
      for (int i = 0; i < l$field.length; i++) {
        final l$field$entry = l$field[i];
        final lOther$field$entry = lOther$field[i];
        if (l$field$entry != lOther$field$entry) {
          return false;
        }
      }
    } else if (l$field != lOther$field) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors
    on Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors {
  CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors>
      get copyWith =>
          CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
    TRes> {
  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
    Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors
        instance,
    TRes Function(
            Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors;

  factory CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors
      _instance;

  final TRes Function(
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
        TRes>
    implements
        CopyWith$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$sellingPlanGroupAddProducts$sellingPlanGroupAddProducts$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
