import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$updateSellingPlan {
  factory Variables$Mutation$updateSellingPlan({
    required String draftId,
    required String lineId,
    String? sellingPlanId,
    String? sellingPlanName,
  }) =>
      Variables$Mutation$updateSellingPlan._({
        r'draftId': draftId,
        r'lineId': lineId,
        if (sellingPlanId != null) r'sellingPlanId': sellingPlanId,
        if (sellingPlanName != null) r'sellingPlanName': sellingPlanName,
      });

  Variables$Mutation$updateSellingPlan._(this._$data);

  factory Variables$Mutation$updateSellingPlan.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    final l$lineId = data['lineId'];
    result$data['lineId'] = (l$lineId as String);
    if (data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = data['sellingPlanId'];
      result$data['sellingPlanId'] = (l$sellingPlanId as String?);
    }
    if (data.containsKey('sellingPlanName')) {
      final l$sellingPlanName = data['sellingPlanName'];
      result$data['sellingPlanName'] = (l$sellingPlanName as String?);
    }
    return Variables$Mutation$updateSellingPlan._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  String get lineId => (_$data['lineId'] as String);

  String? get sellingPlanId => (_$data['sellingPlanId'] as String?);

  String? get sellingPlanName => (_$data['sellingPlanName'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    final l$lineId = lineId;
    result$data['lineId'] = l$lineId;
    if (_$data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = sellingPlanId;
      result$data['sellingPlanId'] = l$sellingPlanId;
    }
    if (_$data.containsKey('sellingPlanName')) {
      final l$sellingPlanName = sellingPlanName;
      result$data['sellingPlanName'] = l$sellingPlanName;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$updateSellingPlan<
          Variables$Mutation$updateSellingPlan>
      get copyWith => CopyWith$Variables$Mutation$updateSellingPlan(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$updateSellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draftId = draftId;
    final lOther$draftId = other.draftId;
    if (l$draftId != lOther$draftId) {
      return false;
    }
    final l$lineId = lineId;
    final lOther$lineId = other.lineId;
    if (l$lineId != lOther$lineId) {
      return false;
    }
    final l$sellingPlanId = sellingPlanId;
    final lOther$sellingPlanId = other.sellingPlanId;
    if (_$data.containsKey('sellingPlanId') !=
        other._$data.containsKey('sellingPlanId')) {
      return false;
    }
    if (l$sellingPlanId != lOther$sellingPlanId) {
      return false;
    }
    final l$sellingPlanName = sellingPlanName;
    final lOther$sellingPlanName = other.sellingPlanName;
    if (_$data.containsKey('sellingPlanName') !=
        other._$data.containsKey('sellingPlanName')) {
      return false;
    }
    if (l$sellingPlanName != lOther$sellingPlanName) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$draftId = draftId;
    final l$lineId = lineId;
    final l$sellingPlanId = sellingPlanId;
    final l$sellingPlanName = sellingPlanName;
    return Object.hashAll([
      l$draftId,
      l$lineId,
      _$data.containsKey('sellingPlanId') ? l$sellingPlanId : const {},
      _$data.containsKey('sellingPlanName') ? l$sellingPlanName : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$updateSellingPlan<TRes> {
  factory CopyWith$Variables$Mutation$updateSellingPlan(
    Variables$Mutation$updateSellingPlan instance,
    TRes Function(Variables$Mutation$updateSellingPlan) then,
  ) = _CopyWithImpl$Variables$Mutation$updateSellingPlan;

  factory CopyWith$Variables$Mutation$updateSellingPlan.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$updateSellingPlan;

  TRes call({
    String? draftId,
    String? lineId,
    String? sellingPlanId,
    String? sellingPlanName,
  });
}

class _CopyWithImpl$Variables$Mutation$updateSellingPlan<TRes>
    implements CopyWith$Variables$Mutation$updateSellingPlan<TRes> {
  _CopyWithImpl$Variables$Mutation$updateSellingPlan(
    this._instance,
    this._then,
  );

  final Variables$Mutation$updateSellingPlan _instance;

  final TRes Function(Variables$Mutation$updateSellingPlan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draftId = _undefined,
    Object? lineId = _undefined,
    Object? sellingPlanId = _undefined,
    Object? sellingPlanName = _undefined,
  }) =>
      _then(Variables$Mutation$updateSellingPlan._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
        if (lineId != _undefined && lineId != null)
          'lineId': (lineId as String),
        if (sellingPlanId != _undefined)
          'sellingPlanId': (sellingPlanId as String?),
        if (sellingPlanName != _undefined)
          'sellingPlanName': (sellingPlanName as String?),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$updateSellingPlan<TRes>
    implements CopyWith$Variables$Mutation$updateSellingPlan<TRes> {
  _CopyWithStubImpl$Variables$Mutation$updateSellingPlan(this._res);

  TRes _res;

  call({
    String? draftId,
    String? lineId,
    String? sellingPlanId,
    String? sellingPlanName,
  }) =>
      _res;
}

class Mutation$updateSellingPlan {
  Mutation$updateSellingPlan({
    this.subscriptionDraftLineUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$updateSellingPlan.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftLineUpdate = json['subscriptionDraftLineUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan(
      subscriptionDraftLineUpdate: l$subscriptionDraftLineUpdate == null
          ? null
          : Mutation$updateSellingPlan$subscriptionDraftLineUpdate.fromJson(
              (l$subscriptionDraftLineUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate?
      subscriptionDraftLineUpdate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionDraftLineUpdate = subscriptionDraftLineUpdate;
    _resultData['subscriptionDraftLineUpdate'] =
        l$subscriptionDraftLineUpdate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionDraftLineUpdate = subscriptionDraftLineUpdate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionDraftLineUpdate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$updateSellingPlan) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionDraftLineUpdate = subscriptionDraftLineUpdate;
    final lOther$subscriptionDraftLineUpdate =
        other.subscriptionDraftLineUpdate;
    if (l$subscriptionDraftLineUpdate != lOther$subscriptionDraftLineUpdate) {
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

extension UtilityExtension$Mutation$updateSellingPlan
    on Mutation$updateSellingPlan {
  CopyWith$Mutation$updateSellingPlan<Mutation$updateSellingPlan>
      get copyWith => CopyWith$Mutation$updateSellingPlan(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan<TRes> {
  factory CopyWith$Mutation$updateSellingPlan(
    Mutation$updateSellingPlan instance,
    TRes Function(Mutation$updateSellingPlan) then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan;

  factory CopyWith$Mutation$updateSellingPlan.stub(TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan;

  TRes call({
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate?
        subscriptionDraftLineUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes>
      get subscriptionDraftLineUpdate;
}

class _CopyWithImpl$Mutation$updateSellingPlan<TRes>
    implements CopyWith$Mutation$updateSellingPlan<TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan _instance;

  final TRes Function(Mutation$updateSellingPlan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftLineUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateSellingPlan(
        subscriptionDraftLineUpdate: subscriptionDraftLineUpdate == _undefined
            ? _instance.subscriptionDraftLineUpdate
            : (subscriptionDraftLineUpdate
                as Mutation$updateSellingPlan$subscriptionDraftLineUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes>
      get subscriptionDraftLineUpdate {
    final local$subscriptionDraftLineUpdate =
        _instance.subscriptionDraftLineUpdate;
    return local$subscriptionDraftLineUpdate == null
        ? CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
            local$subscriptionDraftLineUpdate,
            (e) => call(subscriptionDraftLineUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$updateSellingPlan<TRes>
    implements CopyWith$Mutation$updateSellingPlan<TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan(this._res);

  TRes _res;

  call({
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate?
        subscriptionDraftLineUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes>
      get subscriptionDraftLineUpdate =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate.stub(
              _res);
}

const documentNodeMutationupdateSellingPlan = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'updateSellingPlan'),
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
        variable: VariableNode(name: NameNode(value: 'lineId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'sellingPlanId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'sellingPlanName')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionDraftLineUpdate'),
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
                name: NameNode(value: 'sellingPlanId'),
                value: VariableNode(name: NameNode(value: 'sellingPlanId')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'sellingPlanName'),
                value: VariableNode(name: NameNode(value: 'sellingPlanName')),
              ),
            ]),
          ),
          ArgumentNode(
            name: NameNode(value: 'lineId'),
            value: VariableNode(name: NameNode(value: 'lineId')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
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
                name: NameNode(value: 'billingPolicy'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'intervalCount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'interval'),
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
            name: NameNode(value: 'userErrors'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'code'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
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
Mutation$updateSellingPlan _parserFn$Mutation$updateSellingPlan(
        Map<String, dynamic> data) =>
    Mutation$updateSellingPlan.fromJson(data);
typedef OnMutationCompleted$Mutation$updateSellingPlan = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation$updateSellingPlan?,
);

class Options$Mutation$updateSellingPlan
    extends graphql.MutationOptions<Mutation$updateSellingPlan> {
  Options$Mutation$updateSellingPlan({
    String? operationName,
    required Variables$Mutation$updateSellingPlan variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateSellingPlan? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateSellingPlan? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateSellingPlan>? update,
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
                        : _parserFn$Mutation$updateSellingPlan(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateSellingPlan,
          parserFn: _parserFn$Mutation$updateSellingPlan,
        );

  final OnMutationCompleted$Mutation$updateSellingPlan? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$updateSellingPlan
    extends graphql.WatchQueryOptions<Mutation$updateSellingPlan> {
  WatchOptions$Mutation$updateSellingPlan({
    String? operationName,
    required Variables$Mutation$updateSellingPlan variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateSellingPlan? typedOptimisticResult,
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
          document: documentNodeMutationupdateSellingPlan,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$updateSellingPlan,
        );
}

extension ClientExtension$Mutation$updateSellingPlan on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$updateSellingPlan>>
      mutate$updateSellingPlan(
              Options$Mutation$updateSellingPlan options) async =>
          await this.mutate(options);

  graphql.ObservableQuery<Mutation$updateSellingPlan>
      watchMutation$updateSellingPlan(
              WatchOptions$Mutation$updateSellingPlan options) =>
          this.watchMutation(options);
}

class Mutation$updateSellingPlan$HookResult {
  Mutation$updateSellingPlan$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$updateSellingPlan runMutation;

  final graphql.QueryResult<Mutation$updateSellingPlan> result;
}

Mutation$updateSellingPlan$HookResult useMutation$updateSellingPlan(
    [WidgetOptions$Mutation$updateSellingPlan? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$updateSellingPlan());
  return Mutation$updateSellingPlan$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$updateSellingPlan>
    useWatchMutation$updateSellingPlan(
            WatchOptions$Mutation$updateSellingPlan options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$updateSellingPlan
    extends graphql.MutationOptions<Mutation$updateSellingPlan> {
  WidgetOptions$Mutation$updateSellingPlan({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateSellingPlan? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateSellingPlan? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateSellingPlan>? update,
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
                        : _parserFn$Mutation$updateSellingPlan(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateSellingPlan,
          parserFn: _parserFn$Mutation$updateSellingPlan,
        );

  final OnMutationCompleted$Mutation$updateSellingPlan? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$updateSellingPlan
    = graphql.MultiSourceResult<Mutation$updateSellingPlan> Function(
  Variables$Mutation$updateSellingPlan, {
  Object? optimisticResult,
  Mutation$updateSellingPlan? typedOptimisticResult,
});
typedef Builder$Mutation$updateSellingPlan = widgets.Widget Function(
  RunMutation$Mutation$updateSellingPlan,
  graphql.QueryResult<Mutation$updateSellingPlan>?,
);

class Mutation$updateSellingPlan$Widget
    extends graphql_flutter.Mutation<Mutation$updateSellingPlan> {
  Mutation$updateSellingPlan$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$updateSellingPlan? options,
    required Builder$Mutation$updateSellingPlan builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$updateSellingPlan(),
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

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftLineUpdatePayload',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
      draft: l$draft == null
          ? null
          : Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft
              .fromJson((l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft? draft;

  final List<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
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
    final l$draft = draft;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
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
    if (!(other is Mutation$updateSellingPlan$subscriptionDraftLineUpdate) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate instance,
    TRes Function(Mutation$updateSellingPlan$subscriptionDraftLineUpdate) then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate;

  TRes call({
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft? draft,
    List<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<TRes>
      get draft;
  TRes userErrors(
      Iterable<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
                      Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate _instance;

  final TRes Function(Mutation$updateSellingPlan$subscriptionDraftLineUpdate)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft
                as Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<TRes>
      get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft
            .stub(_then(_instance))
        : CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
                          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate<TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate(
      this._res);

  TRes _res;

  call({
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft? draft,
    List<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<TRes>
      get draft =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft({
    required this.id,
    required this.lines,
    required this.deliveryPolicy,
    required this.billingPolicy,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$lines = json['lines'];
    final l$deliveryPolicy = json['deliveryPolicy'];
    final l$billingPolicy = json['billingPolicy'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
      id: (l$id as String),
      lines: Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines
          .fromJson((l$lines as Map<String, dynamic>)),
      deliveryPolicy:
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
              .fromJson((l$deliveryPolicy as Map<String, dynamic>)),
      billingPolicy:
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
              .fromJson((l$billingPolicy as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines
      lines;

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
      deliveryPolicy;

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
      billingPolicy;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$lines = lines;
    _resultData['lines'] = l$lines.toJson();
    final l$deliveryPolicy = deliveryPolicy;
    _resultData['deliveryPolicy'] = l$deliveryPolicy.toJson();
    final l$billingPolicy = billingPolicy;
    _resultData['billingPolicy'] = l$billingPolicy.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$lines = lines;
    final l$deliveryPolicy = deliveryPolicy;
    final l$billingPolicy = billingPolicy;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$lines,
      l$deliveryPolicy,
      l$billingPolicy,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (l$lines != lOther$lines) {
      return false;
    }
    final l$deliveryPolicy = deliveryPolicy;
    final lOther$deliveryPolicy = other.deliveryPolicy;
    if (l$deliveryPolicy != lOther$deliveryPolicy) {
      return false;
    }
    final l$billingPolicy = billingPolicy;
    final lOther$billingPolicy = other.billingPolicy;
    if (l$billingPolicy != lOther$billingPolicy) {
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft instance,
    TRes Function(Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft;

  TRes call({
    String? id,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines? lines,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy?
        deliveryPolicy,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy?
        billingPolicy,
    String? $__typename,
  });
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
      TRes> get lines;
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
      TRes> get deliveryPolicy;
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
      TRes> get billingPolicy;
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft _instance;

  final TRes Function(
      Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? lines = _undefined,
    Object? deliveryPolicy = _undefined,
    Object? billingPolicy = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines
                as Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines),
        deliveryPolicy: deliveryPolicy == _undefined || deliveryPolicy == null
            ? _instance.deliveryPolicy
            : (deliveryPolicy
                as Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy),
        billingPolicy: billingPolicy == _undefined || billingPolicy == null
            ? _instance.billingPolicy
            : (billingPolicy
                as Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
      TRes> get lines {
    final local$lines = _instance.lines;
    return CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
        local$lines, (e) => call(lines: e));
  }

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
      TRes> get deliveryPolicy {
    final local$deliveryPolicy = _instance.deliveryPolicy;
    return CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
        local$deliveryPolicy, (e) => call(deliveryPolicy: e));
  }

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
      TRes> get billingPolicy {
    final local$billingPolicy = _instance.billingPolicy;
    return CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
        local$billingPolicy, (e) => call(billingPolicy: e));
  }
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines? lines,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy?
        deliveryPolicy,
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy?
        billingPolicy,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
          TRes>
      get lines =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines
              .stub(_res);

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
          TRes>
      get deliveryPolicy =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
              .stub(_res);

  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
          TRes>
      get billingPolicy =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
              .stub(_res);
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines({
    required this.nodes,
    this.$__typename = 'SubscriptionLineConnection',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>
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
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines) ||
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines instance,
    TRes Function(
            Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines;

  TRes call({
    List<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>?
        nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes> Function(
              Iterable<
                  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
                      Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>>)
          _fn);
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines
      _instance;

  final TRes Function(
      Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes> Function(
                  Iterable<
                      CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
                          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines(
      this._res);

  TRes _res;

  call({
    List<Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>?
        nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes({
    required this.id,
    this.sellingPlanId,
    this.sellingPlanName,
    this.$__typename = 'SubscriptionLine',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$sellingPlanId = json['sellingPlanId'];
    final l$sellingPlanName = json['sellingPlanName'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
      id: (l$id as String),
      sellingPlanId: (l$sellingPlanId as String?),
      sellingPlanName: (l$sellingPlanName as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? sellingPlanId;

  final String? sellingPlanName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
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
    final l$id = id;
    final l$sellingPlanId = sellingPlanId;
    final l$sellingPlanName = sellingPlanName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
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
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes
        instance,
    TRes Function(
            Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes;

  TRes call({
    String? id,
    String? sellingPlanId,
    String? sellingPlanName,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes
      _instance;

  final TRes Function(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? sellingPlanId = _undefined,
    Object? sellingPlanName = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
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
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$lines$nodes(
      this._res);

  TRes _res;

  call({
    String? id,
    String? sellingPlanId,
    String? sellingPlanName,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SubscriptionDeliveryPolicy',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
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
    if (!(other
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy) ||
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
        instance,
    TRes Function(
            Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy
      _instance;

  final TRes Function(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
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

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$deliveryPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy({
    required this.intervalCount,
    required this.interval,
    this.$__typename = 'SubscriptionBillingPolicy',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$intervalCount = json['intervalCount'];
    final l$interval = json['interval'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
      intervalCount: (l$intervalCount as int),
      interval: fromJson$Enum$SellingPlanInterval((l$interval as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final int intervalCount;

  final Enum$SellingPlanInterval interval;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$intervalCount = intervalCount;
    _resultData['intervalCount'] = l$intervalCount;
    final l$interval = interval;
    _resultData['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$intervalCount = intervalCount;
    final l$interval = interval;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$intervalCount,
      l$interval,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$intervalCount = intervalCount;
    final lOther$intervalCount = other.intervalCount;
    if (l$intervalCount != lOther$intervalCount) {
      return false;
    }
    final l$interval = interval;
    final lOther$interval = other.interval;
    if (l$interval != lOther$interval) {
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
        instance,
    TRes Function(
            Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy;

  TRes call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy
      _instance;

  final TRes Function(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? intervalCount = _undefined,
    Object? interval = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
        intervalCount: intervalCount == _undefined || intervalCount == null
            ? _instance.intervalCount
            : (intervalCount as int),
        interval: interval == _undefined || interval == null
            ? _instance.interval
            : (interval as Enum$SellingPlanInterval),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$draft$billingPolicy(
      this._res);

  TRes _res;

  call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors {
  Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors({
    this.code,
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
      code: l$code == null
          ? null
          : fromJson$Enum$SubscriptionDraftErrorCode((l$code as String)),
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$SubscriptionDraftErrorCode? code;

  final List<String>? field;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$code = code;
    _resultData['code'] =
        l$code == null ? null : toJson$Enum$SubscriptionDraftErrorCode(l$code);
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
    final l$code = code;
    final l$field = field;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$code,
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
            is Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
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

extension UtilityExtension$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors
    on Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors {
  CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
          Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
    Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors instance,
    TRes Function(
            Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors;

  factory CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors;

  TRes call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors
      _instance;

  final TRes Function(
      Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
        code: code == _undefined
            ? _instance.code
            : (code as Enum$SubscriptionDraftErrorCode?),
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$updateSellingPlan$subscriptionDraftLineUpdate$userErrors(
      this._res);

  TRes _res;

  call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
