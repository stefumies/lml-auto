import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$addLine {
  factory Variables$Mutation$addLine({
    required String draftId,
    required String productVariantId,
    required int productQuantity,
    required String currentPrice,
  }) =>
      Variables$Mutation$addLine._({
        r'draftId': draftId,
        r'productVariantId': productVariantId,
        r'productQuantity': productQuantity,
        r'currentPrice': currentPrice,
      });

  Variables$Mutation$addLine._(this._$data);

  factory Variables$Mutation$addLine.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    final l$productVariantId = data['productVariantId'];
    result$data['productVariantId'] = (l$productVariantId as String);
    final l$productQuantity = data['productQuantity'];
    result$data['productQuantity'] = (l$productQuantity as int);
    final l$currentPrice = data['currentPrice'];
    result$data['currentPrice'] = (l$currentPrice as String);
    return Variables$Mutation$addLine._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  String get productVariantId => (_$data['productVariantId'] as String);

  int get productQuantity => (_$data['productQuantity'] as int);

  String get currentPrice => (_$data['currentPrice'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    final l$productVariantId = productVariantId;
    result$data['productVariantId'] = l$productVariantId;
    final l$productQuantity = productQuantity;
    result$data['productQuantity'] = l$productQuantity;
    final l$currentPrice = currentPrice;
    result$data['currentPrice'] = l$currentPrice;
    return result$data;
  }

  CopyWith$Variables$Mutation$addLine<Variables$Mutation$addLine>
      get copyWith => CopyWith$Variables$Mutation$addLine(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$addLine) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draftId = draftId;
    final lOther$draftId = other.draftId;
    if (l$draftId != lOther$draftId) {
      return false;
    }
    final l$productVariantId = productVariantId;
    final lOther$productVariantId = other.productVariantId;
    if (l$productVariantId != lOther$productVariantId) {
      return false;
    }
    final l$productQuantity = productQuantity;
    final lOther$productQuantity = other.productQuantity;
    if (l$productQuantity != lOther$productQuantity) {
      return false;
    }
    final l$currentPrice = currentPrice;
    final lOther$currentPrice = other.currentPrice;
    if (l$currentPrice != lOther$currentPrice) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$draftId = draftId;
    final l$productVariantId = productVariantId;
    final l$productQuantity = productQuantity;
    final l$currentPrice = currentPrice;
    return Object.hashAll([
      l$draftId,
      l$productVariantId,
      l$productQuantity,
      l$currentPrice,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$addLine<TRes> {
  factory CopyWith$Variables$Mutation$addLine(
    Variables$Mutation$addLine instance,
    TRes Function(Variables$Mutation$addLine) then,
  ) = _CopyWithImpl$Variables$Mutation$addLine;

  factory CopyWith$Variables$Mutation$addLine.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$addLine;

  TRes call({
    String? draftId,
    String? productVariantId,
    int? productQuantity,
    String? currentPrice,
  });
}

class _CopyWithImpl$Variables$Mutation$addLine<TRes>
    implements CopyWith$Variables$Mutation$addLine<TRes> {
  _CopyWithImpl$Variables$Mutation$addLine(
    this._instance,
    this._then,
  );

  final Variables$Mutation$addLine _instance;

  final TRes Function(Variables$Mutation$addLine) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draftId = _undefined,
    Object? productVariantId = _undefined,
    Object? productQuantity = _undefined,
    Object? currentPrice = _undefined,
  }) =>
      _then(Variables$Mutation$addLine._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
        if (productVariantId != _undefined && productVariantId != null)
          'productVariantId': (productVariantId as String),
        if (productQuantity != _undefined && productQuantity != null)
          'productQuantity': (productQuantity as int),
        if (currentPrice != _undefined && currentPrice != null)
          'currentPrice': (currentPrice as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$addLine<TRes>
    implements CopyWith$Variables$Mutation$addLine<TRes> {
  _CopyWithStubImpl$Variables$Mutation$addLine(this._res);

  TRes _res;

  call({
    String? draftId,
    String? productVariantId,
    int? productQuantity,
    String? currentPrice,
  }) =>
      _res;
}

class Mutation$addLine {
  Mutation$addLine({
    this.subscriptionDraftLineAdd,
    this.$__typename = 'Mutation',
  });

  factory Mutation$addLine.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftLineAdd = json['subscriptionDraftLineAdd'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine(
      subscriptionDraftLineAdd: l$subscriptionDraftLineAdd == null
          ? null
          : Mutation$addLine$subscriptionDraftLineAdd.fromJson(
              (l$subscriptionDraftLineAdd as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$addLine$subscriptionDraftLineAdd? subscriptionDraftLineAdd;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionDraftLineAdd = subscriptionDraftLineAdd;
    _resultData['subscriptionDraftLineAdd'] =
        l$subscriptionDraftLineAdd?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionDraftLineAdd = subscriptionDraftLineAdd;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionDraftLineAdd,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addLine) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionDraftLineAdd = subscriptionDraftLineAdd;
    final lOther$subscriptionDraftLineAdd = other.subscriptionDraftLineAdd;
    if (l$subscriptionDraftLineAdd != lOther$subscriptionDraftLineAdd) {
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

extension UtilityExtension$Mutation$addLine on Mutation$addLine {
  CopyWith$Mutation$addLine<Mutation$addLine> get copyWith =>
      CopyWith$Mutation$addLine(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$addLine<TRes> {
  factory CopyWith$Mutation$addLine(
    Mutation$addLine instance,
    TRes Function(Mutation$addLine) then,
  ) = _CopyWithImpl$Mutation$addLine;

  factory CopyWith$Mutation$addLine.stub(TRes res) =
      _CopyWithStubImpl$Mutation$addLine;

  TRes call({
    Mutation$addLine$subscriptionDraftLineAdd? subscriptionDraftLineAdd,
    String? $__typename,
  });
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes>
      get subscriptionDraftLineAdd;
}

class _CopyWithImpl$Mutation$addLine<TRes>
    implements CopyWith$Mutation$addLine<TRes> {
  _CopyWithImpl$Mutation$addLine(
    this._instance,
    this._then,
  );

  final Mutation$addLine _instance;

  final TRes Function(Mutation$addLine) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftLineAdd = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine(
        subscriptionDraftLineAdd: subscriptionDraftLineAdd == _undefined
            ? _instance.subscriptionDraftLineAdd
            : (subscriptionDraftLineAdd
                as Mutation$addLine$subscriptionDraftLineAdd?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes>
      get subscriptionDraftLineAdd {
    final local$subscriptionDraftLineAdd = _instance.subscriptionDraftLineAdd;
    return local$subscriptionDraftLineAdd == null
        ? CopyWith$Mutation$addLine$subscriptionDraftLineAdd.stub(
            _then(_instance))
        : CopyWith$Mutation$addLine$subscriptionDraftLineAdd(
            local$subscriptionDraftLineAdd,
            (e) => call(subscriptionDraftLineAdd: e));
  }
}

class _CopyWithStubImpl$Mutation$addLine<TRes>
    implements CopyWith$Mutation$addLine<TRes> {
  _CopyWithStubImpl$Mutation$addLine(this._res);

  TRes _res;

  call({
    Mutation$addLine$subscriptionDraftLineAdd? subscriptionDraftLineAdd,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes>
      get subscriptionDraftLineAdd =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd.stub(_res);
}

const documentNodeMutationaddLine = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'addLine'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'draftId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'productVariantId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'productQuantity')),
        type: NamedTypeNode(
          name: NameNode(value: 'Int'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'currentPrice')),
        type: NamedTypeNode(
          name: NameNode(value: 'Decimal'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionDraftLineAdd'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'draftId'),
            value: VariableNode(name: NameNode(value: 'draftId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'input'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'productVariantId'),
                value: VariableNode(name: NameNode(value: 'productVariantId')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'quantity'),
                value: VariableNode(name: NameNode(value: 'productQuantity')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'currentPrice'),
                value: VariableNode(name: NameNode(value: 'currentPrice')),
              ),
            ]),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'lineAdded'),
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
                name: NameNode(value: 'productId'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'variantId'),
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
                name: NameNode(value: 'title'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'variantTitle'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'currentPrice'),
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
                name: NameNode(value: 'requiresShipping'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'sku'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'taxable'),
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
            name: NameNode(value: 'draft'),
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
                name: NameNode(value: 'code'),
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
Mutation$addLine _parserFn$Mutation$addLine(Map<String, dynamic> data) =>
    Mutation$addLine.fromJson(data);
typedef OnMutationCompleted$Mutation$addLine = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$addLine?,
);

class Options$Mutation$addLine
    extends graphql.MutationOptions<Mutation$addLine> {
  Options$Mutation$addLine({
    String? operationName,
    required Variables$Mutation$addLine variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addLine? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$addLine? onCompleted,
    graphql.OnMutationUpdate<Mutation$addLine>? update,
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
                    data == null ? null : _parserFn$Mutation$addLine(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationaddLine,
          parserFn: _parserFn$Mutation$addLine,
        );

  final OnMutationCompleted$Mutation$addLine? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$addLine
    extends graphql.WatchQueryOptions<Mutation$addLine> {
  WatchOptions$Mutation$addLine({
    String? operationName,
    required Variables$Mutation$addLine variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addLine? typedOptimisticResult,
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
          document: documentNodeMutationaddLine,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$addLine,
        );
}

extension ClientExtension$Mutation$addLine on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$addLine>> mutate$addLine(
          Options$Mutation$addLine options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$addLine> watchMutation$addLine(
          WatchOptions$Mutation$addLine options) =>
      this.watchMutation(options);
}

class Mutation$addLine$HookResult {
  Mutation$addLine$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$addLine runMutation;

  final graphql.QueryResult<Mutation$addLine> result;
}

Mutation$addLine$HookResult useMutation$addLine(
    [WidgetOptions$Mutation$addLine? options]) {
  final result =
      graphql_flutter.useMutation(options ?? WidgetOptions$Mutation$addLine());
  return Mutation$addLine$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$addLine> useWatchMutation$addLine(
        WatchOptions$Mutation$addLine options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$addLine
    extends graphql.MutationOptions<Mutation$addLine> {
  WidgetOptions$Mutation$addLine({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addLine? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$addLine? onCompleted,
    graphql.OnMutationUpdate<Mutation$addLine>? update,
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
                    data == null ? null : _parserFn$Mutation$addLine(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationaddLine,
          parserFn: _parserFn$Mutation$addLine,
        );

  final OnMutationCompleted$Mutation$addLine? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$addLine
    = graphql.MultiSourceResult<Mutation$addLine> Function(
  Variables$Mutation$addLine, {
  Object? optimisticResult,
  Mutation$addLine? typedOptimisticResult,
});
typedef Builder$Mutation$addLine = widgets.Widget Function(
  RunMutation$Mutation$addLine,
  graphql.QueryResult<Mutation$addLine>?,
);

class Mutation$addLine$Widget
    extends graphql_flutter.Mutation<Mutation$addLine> {
  Mutation$addLine$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$addLine? options,
    required Builder$Mutation$addLine builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$addLine(),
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

class Mutation$addLine$subscriptionDraftLineAdd {
  Mutation$addLine$subscriptionDraftLineAdd({
    this.lineAdded,
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftLineAddPayload',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd.fromJson(
      Map<String, dynamic> json) {
    final l$lineAdded = json['lineAdded'];
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd(
      lineAdded: l$lineAdded == null
          ? null
          : Mutation$addLine$subscriptionDraftLineAdd$lineAdded.fromJson(
              (l$lineAdded as Map<String, dynamic>)),
      draft: l$draft == null
          ? null
          : Mutation$addLine$subscriptionDraftLineAdd$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$addLine$subscriptionDraftLineAdd$userErrors.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded? lineAdded;

  final Mutation$addLine$subscriptionDraftLineAdd$draft? draft;

  final List<Mutation$addLine$subscriptionDraftLineAdd$userErrors> userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$lineAdded = lineAdded;
    _resultData['lineAdded'] = l$lineAdded?.toJson();
    final l$draft = draft;
    _resultData['draft'] = l$draft?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$lineAdded = lineAdded;
    final l$draft = draft;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$lineAdded,
      l$draft,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addLine$subscriptionDraftLineAdd) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$lineAdded = lineAdded;
    final lOther$lineAdded = other.lineAdded;
    if (l$lineAdded != lOther$lineAdded) {
      return false;
    }
    final l$draft = draft;
    final lOther$draft = other.draft;
    if (l$draft != lOther$draft) {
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd
    on Mutation$addLine$subscriptionDraftLineAdd {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd<
          Mutation$addLine$subscriptionDraftLineAdd>
      get copyWith => CopyWith$Mutation$addLine$subscriptionDraftLineAdd(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd(
    Mutation$addLine$subscriptionDraftLineAdd instance,
    TRes Function(Mutation$addLine$subscriptionDraftLineAdd) then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd.stub(TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd;

  TRes call({
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded? lineAdded,
    Mutation$addLine$subscriptionDraftLineAdd$draft? draft,
    List<Mutation$addLine$subscriptionDraftLineAdd$userErrors>? userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes>
      get lineAdded;
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> get draft;
  TRes userErrors(
      Iterable<Mutation$addLine$subscriptionDraftLineAdd$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<
                      Mutation$addLine$subscriptionDraftLineAdd$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd<TRes>
    implements CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd _instance;

  final TRes Function(Mutation$addLine$subscriptionDraftLineAdd) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? lineAdded = _undefined,
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd(
        lineAdded: lineAdded == _undefined
            ? _instance.lineAdded
            : (lineAdded
                as Mutation$addLine$subscriptionDraftLineAdd$lineAdded?),
        draft: draft == _undefined
            ? _instance.draft
            : (draft as Mutation$addLine$subscriptionDraftLineAdd$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors
                as List<Mutation$addLine$subscriptionDraftLineAdd$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes>
      get lineAdded {
    final local$lineAdded = _instance.lineAdded;
    return local$lineAdded == null
        ? CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded.stub(
            _then(_instance))
        : CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
            local$lineAdded, (e) => call(lineAdded: e));
  }

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft.stub(
            _then(_instance))
        : CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$addLine$subscriptionDraftLineAdd$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<
                          Mutation$addLine$subscriptionDraftLineAdd$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd<TRes>
    implements CopyWith$Mutation$addLine$subscriptionDraftLineAdd<TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd(this._res);

  TRes _res;

  call({
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded? lineAdded,
    Mutation$addLine$subscriptionDraftLineAdd$draft? draft,
    List<Mutation$addLine$subscriptionDraftLineAdd$userErrors>? userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes>
      get lineAdded =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded.stub(
              _res);

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> get draft =>
      CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft.stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$addLine$subscriptionDraftLineAdd$lineAdded {
  Mutation$addLine$subscriptionDraftLineAdd$lineAdded({
    required this.id,
    required this.quantity,
    this.productId,
    this.variantId,
    this.variantImage,
    required this.title,
    this.variantTitle,
    required this.currentPrice,
    required this.requiresShipping,
    this.sku,
    required this.taxable,
    this.$__typename = 'SubscriptionLine',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd$lineAdded.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$productId = json['productId'];
    final l$variantId = json['variantId'];
    final l$variantImage = json['variantImage'];
    final l$title = json['title'];
    final l$variantTitle = json['variantTitle'];
    final l$currentPrice = json['currentPrice'];
    final l$requiresShipping = json['requiresShipping'];
    final l$sku = json['sku'];
    final l$taxable = json['taxable'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
      id: (l$id as String),
      quantity: (l$quantity as int),
      productId: (l$productId as String?),
      variantId: (l$variantId as String?),
      variantImage: l$variantImage == null
          ? null
          : Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage
              .fromJson((l$variantImage as Map<String, dynamic>)),
      title: (l$title as String),
      variantTitle: (l$variantTitle as String?),
      currentPrice:
          Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice
              .fromJson((l$currentPrice as Map<String, dynamic>)),
      requiresShipping: (l$requiresShipping as bool),
      sku: (l$sku as String?),
      taxable: (l$taxable as bool),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final String? productId;

  final String? variantId;

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage?
      variantImage;

  final String title;

  final String? variantTitle;

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice
      currentPrice;

  final bool requiresShipping;

  final String? sku;

  final bool taxable;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$productId = productId;
    _resultData['productId'] = l$productId;
    final l$variantId = variantId;
    _resultData['variantId'] = l$variantId;
    final l$variantImage = variantImage;
    _resultData['variantImage'] = l$variantImage?.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$variantTitle = variantTitle;
    _resultData['variantTitle'] = l$variantTitle;
    final l$currentPrice = currentPrice;
    _resultData['currentPrice'] = l$currentPrice.toJson();
    final l$requiresShipping = requiresShipping;
    _resultData['requiresShipping'] = l$requiresShipping;
    final l$sku = sku;
    _resultData['sku'] = l$sku;
    final l$taxable = taxable;
    _resultData['taxable'] = l$taxable;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$productId = productId;
    final l$variantId = variantId;
    final l$variantImage = variantImage;
    final l$title = title;
    final l$variantTitle = variantTitle;
    final l$currentPrice = currentPrice;
    final l$requiresShipping = requiresShipping;
    final l$sku = sku;
    final l$taxable = taxable;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$productId,
      l$variantId,
      l$variantImage,
      l$title,
      l$variantTitle,
      l$currentPrice,
      l$requiresShipping,
      l$sku,
      l$taxable,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addLine$subscriptionDraftLineAdd$lineAdded) ||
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
    final l$productId = productId;
    final lOther$productId = other.productId;
    if (l$productId != lOther$productId) {
      return false;
    }
    final l$variantId = variantId;
    final lOther$variantId = other.variantId;
    if (l$variantId != lOther$variantId) {
      return false;
    }
    final l$variantImage = variantImage;
    final lOther$variantImage = other.variantImage;
    if (l$variantImage != lOther$variantImage) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$variantTitle = variantTitle;
    final lOther$variantTitle = other.variantTitle;
    if (l$variantTitle != lOther$variantTitle) {
      return false;
    }
    final l$currentPrice = currentPrice;
    final lOther$currentPrice = other.currentPrice;
    if (l$currentPrice != lOther$currentPrice) {
      return false;
    }
    final l$requiresShipping = requiresShipping;
    final lOther$requiresShipping = other.requiresShipping;
    if (l$requiresShipping != lOther$requiresShipping) {
      return false;
    }
    final l$sku = sku;
    final lOther$sku = other.sku;
    if (l$sku != lOther$sku) {
      return false;
    }
    final l$taxable = taxable;
    final lOther$taxable = other.taxable;
    if (l$taxable != lOther$taxable) {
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd$lineAdded
    on Mutation$addLine$subscriptionDraftLineAdd$lineAdded {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<
          Mutation$addLine$subscriptionDraftLineAdd$lineAdded>
      get copyWith =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<
    TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded instance,
    TRes Function(Mutation$addLine$subscriptionDraftLineAdd$lineAdded) then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded;

  TRes call({
    String? id,
    int? quantity,
    String? productId,
    String? variantId,
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage?
        variantImage,
    String? title,
    String? variantTitle,
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice?
        currentPrice,
    bool? requiresShipping,
    String? sku,
    bool? taxable,
    String? $__typename,
  });
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
      TRes> get variantImage;
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
      TRes> get currentPrice;
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded _instance;

  final TRes Function(Mutation$addLine$subscriptionDraftLineAdd$lineAdded)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? productId = _undefined,
    Object? variantId = _undefined,
    Object? variantImage = _undefined,
    Object? title = _undefined,
    Object? variantTitle = _undefined,
    Object? currentPrice = _undefined,
    Object? requiresShipping = _undefined,
    Object? sku = _undefined,
    Object? taxable = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        productId: productId == _undefined
            ? _instance.productId
            : (productId as String?),
        variantId: variantId == _undefined
            ? _instance.variantId
            : (variantId as String?),
        variantImage: variantImage == _undefined
            ? _instance.variantImage
            : (variantImage
                as Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage?),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        variantTitle: variantTitle == _undefined
            ? _instance.variantTitle
            : (variantTitle as String?),
        currentPrice: currentPrice == _undefined || currentPrice == null
            ? _instance.currentPrice
            : (currentPrice
                as Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice),
        requiresShipping:
            requiresShipping == _undefined || requiresShipping == null
                ? _instance.requiresShipping
                : (requiresShipping as bool),
        sku: sku == _undefined ? _instance.sku : (sku as String?),
        taxable: taxable == _undefined || taxable == null
            ? _instance.taxable
            : (taxable as bool),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
      TRes> get variantImage {
    final local$variantImage = _instance.variantImage;
    return local$variantImage == null
        ? CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage
            .stub(_then(_instance))
        : CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
            local$variantImage, (e) => call(variantImage: e));
  }

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
      TRes> get currentPrice {
    final local$currentPrice = _instance.currentPrice;
    return CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
        local$currentPrice, (e) => call(currentPrice: e));
  }
}

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded<TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    String? productId,
    String? variantId,
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage?
        variantImage,
    String? title,
    String? variantTitle,
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice?
        currentPrice,
    bool? requiresShipping,
    String? sku,
    bool? taxable,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
          TRes>
      get variantImage =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage
              .stub(_res);

  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
          TRes>
      get currentPrice =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice
              .stub(_res);
}

class Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage {
  Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage({
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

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
            is Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage) ||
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage
    on Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
          Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage>
      get copyWith =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
    TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage instance,
    TRes Function(
            Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage)
        then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
            TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage
      _instance;

  final TRes Function(
      Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage<
            TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$variantImage(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice {
  Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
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
            is Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice) ||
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice
    on Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
          Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice>
      get copyWith =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
    TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
    Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice instance,
    TRes Function(
            Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice)
        then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
            TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice
      _instance;

  final TRes Function(
      Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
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

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice<
            TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$lineAdded$currentPrice(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$addLine$subscriptionDraftLineAdd$draft {
  Mutation$addLine$subscriptionDraftLineAdd$draft({
    required this.id,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd$draft(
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
    if (!(other is Mutation$addLine$subscriptionDraftLineAdd$draft) ||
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd$draft
    on Mutation$addLine$subscriptionDraftLineAdd$draft {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<
          Mutation$addLine$subscriptionDraftLineAdd$draft>
      get copyWith => CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft(
    Mutation$addLine$subscriptionDraftLineAdd$draft instance,
    TRes Function(Mutation$addLine$subscriptionDraftLineAdd$draft) then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$draft;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$draft;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes>
    implements CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$draft(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd$draft _instance;

  final TRes Function(Mutation$addLine$subscriptionDraftLineAdd$draft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes>
    implements CopyWith$Mutation$addLine$subscriptionDraftLineAdd$draft<TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$draft(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$addLine$subscriptionDraftLineAdd$userErrors {
  Mutation$addLine$subscriptionDraftLineAdd$userErrors({
    this.field,
    required this.message,
    this.code,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$addLine$subscriptionDraftLineAdd$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$code = json['code'];
    final l$$__typename = json['__typename'];
    return Mutation$addLine$subscriptionDraftLineAdd$userErrors(
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      message: (l$message as String),
      code: l$code == null
          ? null
          : fromJson$Enum$SubscriptionDraftErrorCode((l$code as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String>? field;

  final String message;

  final Enum$SubscriptionDraftErrorCode? code;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$field = field;
    _resultData['field'] = l$field?.map((e) => e).toList();
    final l$message = message;
    _resultData['message'] = l$message;
    final l$code = code;
    _resultData['code'] =
        l$code == null ? null : toJson$Enum$SubscriptionDraftErrorCode(l$code);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$field = field;
    final l$message = message;
    final l$code = code;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$field == null ? null : Object.hashAll(l$field.map((v) => v)),
      l$message,
      l$code,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addLine$subscriptionDraftLineAdd$userErrors) ||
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
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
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

extension UtilityExtension$Mutation$addLine$subscriptionDraftLineAdd$userErrors
    on Mutation$addLine$subscriptionDraftLineAdd$userErrors {
  CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<
          Mutation$addLine$subscriptionDraftLineAdd$userErrors>
      get copyWith =>
          CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<
    TRes> {
  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors(
    Mutation$addLine$subscriptionDraftLineAdd$userErrors instance,
    TRes Function(Mutation$addLine$subscriptionDraftLineAdd$userErrors) then,
  ) = _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors;

  factory CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    Enum$SubscriptionDraftErrorCode? code,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors<TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<TRes> {
  _CopyWithImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$addLine$subscriptionDraftLineAdd$userErrors _instance;

  final TRes Function(Mutation$addLine$subscriptionDraftLineAdd$userErrors)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? code = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addLine$subscriptionDraftLineAdd$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        code: code == _undefined
            ? _instance.code
            : (code as Enum$SubscriptionDraftErrorCode?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors<
        TRes>
    implements
        CopyWith$Mutation$addLine$subscriptionDraftLineAdd$userErrors<TRes> {
  _CopyWithStubImpl$Mutation$addLine$subscriptionDraftLineAdd$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    Enum$SubscriptionDraftErrorCode? code,
    String? $__typename,
  }) =>
      _res;
}
