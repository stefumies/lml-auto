import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$updateIntervalDraft {
  factory Variables$Mutation$updateIntervalDraft({
    required String draftId,
    required Enum$SellingPlanInterval interval,
    required int intervalCount,
    required Enum$SellingPlanInterval deliveryInterval,
    required int deliveryIntervalCount,
  }) =>
      Variables$Mutation$updateIntervalDraft._({
        r'draftId': draftId,
        r'interval': interval,
        r'intervalCount': intervalCount,
        r'deliveryInterval': deliveryInterval,
        r'deliveryIntervalCount': deliveryIntervalCount,
      });

  Variables$Mutation$updateIntervalDraft._(this._$data);

  factory Variables$Mutation$updateIntervalDraft.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    final l$interval = data['interval'];
    result$data['interval'] =
        fromJson$Enum$SellingPlanInterval((l$interval as String));
    final l$intervalCount = data['intervalCount'];
    result$data['intervalCount'] = (l$intervalCount as int);
    final l$deliveryInterval = data['deliveryInterval'];
    result$data['deliveryInterval'] =
        fromJson$Enum$SellingPlanInterval((l$deliveryInterval as String));
    final l$deliveryIntervalCount = data['deliveryIntervalCount'];
    result$data['deliveryIntervalCount'] = (l$deliveryIntervalCount as int);
    return Variables$Mutation$updateIntervalDraft._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  Enum$SellingPlanInterval get interval =>
      (_$data['interval'] as Enum$SellingPlanInterval);

  int get intervalCount => (_$data['intervalCount'] as int);

  Enum$SellingPlanInterval get deliveryInterval =>
      (_$data['deliveryInterval'] as Enum$SellingPlanInterval);

  int get deliveryIntervalCount => (_$data['deliveryIntervalCount'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    final l$interval = interval;
    result$data['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$intervalCount = intervalCount;
    result$data['intervalCount'] = l$intervalCount;
    final l$deliveryInterval = deliveryInterval;
    result$data['deliveryInterval'] =
        toJson$Enum$SellingPlanInterval(l$deliveryInterval);
    final l$deliveryIntervalCount = deliveryIntervalCount;
    result$data['deliveryIntervalCount'] = l$deliveryIntervalCount;
    return result$data;
  }

  CopyWith$Variables$Mutation$updateIntervalDraft<
          Variables$Mutation$updateIntervalDraft>
      get copyWith => CopyWith$Variables$Mutation$updateIntervalDraft(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$updateIntervalDraft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draftId = draftId;
    final lOther$draftId = other.draftId;
    if (l$draftId != lOther$draftId) {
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
    final l$deliveryInterval = deliveryInterval;
    final lOther$deliveryInterval = other.deliveryInterval;
    if (l$deliveryInterval != lOther$deliveryInterval) {
      return false;
    }
    final l$deliveryIntervalCount = deliveryIntervalCount;
    final lOther$deliveryIntervalCount = other.deliveryIntervalCount;
    if (l$deliveryIntervalCount != lOther$deliveryIntervalCount) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$draftId = draftId;
    final l$interval = interval;
    final l$intervalCount = intervalCount;
    final l$deliveryInterval = deliveryInterval;
    final l$deliveryIntervalCount = deliveryIntervalCount;
    return Object.hashAll([
      l$draftId,
      l$interval,
      l$intervalCount,
      l$deliveryInterval,
      l$deliveryIntervalCount,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$updateIntervalDraft<TRes> {
  factory CopyWith$Variables$Mutation$updateIntervalDraft(
    Variables$Mutation$updateIntervalDraft instance,
    TRes Function(Variables$Mutation$updateIntervalDraft) then,
  ) = _CopyWithImpl$Variables$Mutation$updateIntervalDraft;

  factory CopyWith$Variables$Mutation$updateIntervalDraft.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$updateIntervalDraft;

  TRes call({
    String? draftId,
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    Enum$SellingPlanInterval? deliveryInterval,
    int? deliveryIntervalCount,
  });
}

class _CopyWithImpl$Variables$Mutation$updateIntervalDraft<TRes>
    implements CopyWith$Variables$Mutation$updateIntervalDraft<TRes> {
  _CopyWithImpl$Variables$Mutation$updateIntervalDraft(
    this._instance,
    this._then,
  );

  final Variables$Mutation$updateIntervalDraft _instance;

  final TRes Function(Variables$Mutation$updateIntervalDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draftId = _undefined,
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? deliveryInterval = _undefined,
    Object? deliveryIntervalCount = _undefined,
  }) =>
      _then(Variables$Mutation$updateIntervalDraft._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
        if (interval != _undefined && interval != null)
          'interval': (interval as Enum$SellingPlanInterval),
        if (intervalCount != _undefined && intervalCount != null)
          'intervalCount': (intervalCount as int),
        if (deliveryInterval != _undefined && deliveryInterval != null)
          'deliveryInterval': (deliveryInterval as Enum$SellingPlanInterval),
        if (deliveryIntervalCount != _undefined &&
            deliveryIntervalCount != null)
          'deliveryIntervalCount': (deliveryIntervalCount as int),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$updateIntervalDraft<TRes>
    implements CopyWith$Variables$Mutation$updateIntervalDraft<TRes> {
  _CopyWithStubImpl$Variables$Mutation$updateIntervalDraft(this._res);

  TRes _res;

  call({
    String? draftId,
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    Enum$SellingPlanInterval? deliveryInterval,
    int? deliveryIntervalCount,
  }) =>
      _res;
}

class Mutation$updateIntervalDraft {
  Mutation$updateIntervalDraft({
    this.subscriptionDraftUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$updateIntervalDraft.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftUpdate = json['subscriptionDraftUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft(
      subscriptionDraftUpdate: l$subscriptionDraftUpdate == null
          ? null
          : Mutation$updateIntervalDraft$subscriptionDraftUpdate.fromJson(
              (l$subscriptionDraftUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate?
      subscriptionDraftUpdate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionDraftUpdate = subscriptionDraftUpdate;
    _resultData['subscriptionDraftUpdate'] =
        l$subscriptionDraftUpdate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionDraftUpdate = subscriptionDraftUpdate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionDraftUpdate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$updateIntervalDraft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionDraftUpdate = subscriptionDraftUpdate;
    final lOther$subscriptionDraftUpdate = other.subscriptionDraftUpdate;
    if (l$subscriptionDraftUpdate != lOther$subscriptionDraftUpdate) {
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

extension UtilityExtension$Mutation$updateIntervalDraft
    on Mutation$updateIntervalDraft {
  CopyWith$Mutation$updateIntervalDraft<Mutation$updateIntervalDraft>
      get copyWith => CopyWith$Mutation$updateIntervalDraft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft<TRes> {
  factory CopyWith$Mutation$updateIntervalDraft(
    Mutation$updateIntervalDraft instance,
    TRes Function(Mutation$updateIntervalDraft) then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft;

  factory CopyWith$Mutation$updateIntervalDraft.stub(TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft;

  TRes call({
    Mutation$updateIntervalDraft$subscriptionDraftUpdate?
        subscriptionDraftUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate;
}

class _CopyWithImpl$Mutation$updateIntervalDraft<TRes>
    implements CopyWith$Mutation$updateIntervalDraft<TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft _instance;

  final TRes Function(Mutation$updateIntervalDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateIntervalDraft(
        subscriptionDraftUpdate: subscriptionDraftUpdate == _undefined
            ? _instance.subscriptionDraftUpdate
            : (subscriptionDraftUpdate
                as Mutation$updateIntervalDraft$subscriptionDraftUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate {
    final local$subscriptionDraftUpdate = _instance.subscriptionDraftUpdate;
    return local$subscriptionDraftUpdate == null
        ? CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate(
            local$subscriptionDraftUpdate,
            (e) => call(subscriptionDraftUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$updateIntervalDraft<TRes>
    implements CopyWith$Mutation$updateIntervalDraft<TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft(this._res);

  TRes _res;

  call({
    Mutation$updateIntervalDraft$subscriptionDraftUpdate?
        subscriptionDraftUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate.stub(
              _res);
}

const documentNodeMutationupdateIntervalDraft = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'updateIntervalDraft'),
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
        variable: VariableNode(name: NameNode(value: 'interval')),
        type: NamedTypeNode(
          name: NameNode(value: 'SellingPlanInterval'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'intervalCount')),
        type: NamedTypeNode(
          name: NameNode(value: 'Int'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'deliveryInterval')),
        type: NamedTypeNode(
          name: NameNode(value: 'SellingPlanInterval'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'deliveryIntervalCount')),
        type: NamedTypeNode(
          name: NameNode(value: 'Int'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionDraftUpdate'),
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
                name: NameNode(value: 'billingPolicy'),
                value: ObjectValueNode(fields: [
                  ObjectFieldNode(
                    name: NameNode(value: 'interval'),
                    value: VariableNode(name: NameNode(value: 'interval')),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'intervalCount'),
                    value: VariableNode(name: NameNode(value: 'intervalCount')),
                  ),
                ]),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'deliveryPolicy'),
                value: ObjectValueNode(fields: [
                  ObjectFieldNode(
                    name: NameNode(value: 'interval'),
                    value:
                        VariableNode(name: NameNode(value: 'deliveryInterval')),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'intervalCount'),
                    value: VariableNode(
                        name: NameNode(value: 'deliveryIntervalCount')),
                  ),
                ]),
              ),
            ]),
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
                name: NameNode(value: 'nextBillingDate'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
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
Mutation$updateIntervalDraft _parserFn$Mutation$updateIntervalDraft(
        Map<String, dynamic> data) =>
    Mutation$updateIntervalDraft.fromJson(data);
typedef OnMutationCompleted$Mutation$updateIntervalDraft = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation$updateIntervalDraft?,
);

class Options$Mutation$updateIntervalDraft
    extends graphql.MutationOptions<Mutation$updateIntervalDraft> {
  Options$Mutation$updateIntervalDraft({
    String? operationName,
    required Variables$Mutation$updateIntervalDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateIntervalDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateIntervalDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateIntervalDraft>? update,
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
                        : _parserFn$Mutation$updateIntervalDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateIntervalDraft,
          parserFn: _parserFn$Mutation$updateIntervalDraft,
        );

  final OnMutationCompleted$Mutation$updateIntervalDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$updateIntervalDraft
    extends graphql.WatchQueryOptions<Mutation$updateIntervalDraft> {
  WatchOptions$Mutation$updateIntervalDraft({
    String? operationName,
    required Variables$Mutation$updateIntervalDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateIntervalDraft? typedOptimisticResult,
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
          document: documentNodeMutationupdateIntervalDraft,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$updateIntervalDraft,
        );
}

extension ClientExtension$Mutation$updateIntervalDraft
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$updateIntervalDraft>>
      mutate$updateIntervalDraft(
              Options$Mutation$updateIntervalDraft options) async =>
          await this.mutate(options);

  graphql.ObservableQuery<Mutation$updateIntervalDraft>
      watchMutation$updateIntervalDraft(
              WatchOptions$Mutation$updateIntervalDraft options) =>
          this.watchMutation(options);
}

class Mutation$updateIntervalDraft$HookResult {
  Mutation$updateIntervalDraft$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$updateIntervalDraft runMutation;

  final graphql.QueryResult<Mutation$updateIntervalDraft> result;
}

Mutation$updateIntervalDraft$HookResult useMutation$updateIntervalDraft(
    [WidgetOptions$Mutation$updateIntervalDraft? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$updateIntervalDraft());
  return Mutation$updateIntervalDraft$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$updateIntervalDraft>
    useWatchMutation$updateIntervalDraft(
            WatchOptions$Mutation$updateIntervalDraft options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$updateIntervalDraft
    extends graphql.MutationOptions<Mutation$updateIntervalDraft> {
  WidgetOptions$Mutation$updateIntervalDraft({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateIntervalDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateIntervalDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateIntervalDraft>? update,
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
                        : _parserFn$Mutation$updateIntervalDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateIntervalDraft,
          parserFn: _parserFn$Mutation$updateIntervalDraft,
        );

  final OnMutationCompleted$Mutation$updateIntervalDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$updateIntervalDraft
    = graphql.MultiSourceResult<Mutation$updateIntervalDraft> Function(
  Variables$Mutation$updateIntervalDraft, {
  Object? optimisticResult,
  Mutation$updateIntervalDraft? typedOptimisticResult,
});
typedef Builder$Mutation$updateIntervalDraft = widgets.Widget Function(
  RunMutation$Mutation$updateIntervalDraft,
  graphql.QueryResult<Mutation$updateIntervalDraft>?,
);

class Mutation$updateIntervalDraft$Widget
    extends graphql_flutter.Mutation<Mutation$updateIntervalDraft> {
  Mutation$updateIntervalDraft$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$updateIntervalDraft? options,
    required Builder$Mutation$updateIntervalDraft builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$updateIntervalDraft(),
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

class Mutation$updateIntervalDraft$subscriptionDraftUpdate {
  Mutation$updateIntervalDraft$subscriptionDraftUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftUpdatePayload',
  });

  factory Mutation$updateIntervalDraft$subscriptionDraftUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft$subscriptionDraftUpdate(
      draft: l$draft == null
          ? null
          : Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft? draft;

  final List<Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>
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
    if (!(other is Mutation$updateIntervalDraft$subscriptionDraftUpdate) ||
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

extension UtilityExtension$Mutation$updateIntervalDraft$subscriptionDraftUpdate
    on Mutation$updateIntervalDraft$subscriptionDraftUpdate {
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<
          Mutation$updateIntervalDraft$subscriptionDraftUpdate>
      get copyWith =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<
    TRes> {
  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate(
    Mutation$updateIntervalDraft$subscriptionDraftUpdate instance,
    TRes Function(Mutation$updateIntervalDraft$subscriptionDraftUpdate) then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate;

  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate;

  TRes call({
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<TRes>
      get draft;
  TRes userErrors(
      Iterable<Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
                      Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate _instance;

  final TRes Function(Mutation$updateIntervalDraft$subscriptionDraftUpdate)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateIntervalDraft$subscriptionDraftUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft
                as Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<TRes>
      get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft
            .stub(_then(_instance))
        : CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
                          Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate(
      this._res);

  TRes _res;

  call({
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<TRes>
      get draft =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft {
  Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft({
    required this.id,
    this.nextBillingDate,
    required this.deliveryPolicy,
    required this.billingPolicy,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$deliveryPolicy = json['deliveryPolicy'];
    final l$billingPolicy = json['billingPolicy'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
      id: (l$id as String),
      nextBillingDate: (l$nextBillingDate as String?),
      deliveryPolicy:
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
              .fromJson((l$deliveryPolicy as Map<String, dynamic>)),
      billingPolicy:
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
              .fromJson((l$billingPolicy as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? nextBillingDate;

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
      deliveryPolicy;

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
      billingPolicy;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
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
    final l$nextBillingDate = nextBillingDate;
    final l$deliveryPolicy = deliveryPolicy;
    final l$billingPolicy = billingPolicy;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$nextBillingDate,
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
            is Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$nextBillingDate = nextBillingDate;
    final lOther$nextBillingDate = other.nextBillingDate;
    if (l$nextBillingDate != lOther$nextBillingDate) {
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

extension UtilityExtension$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft
    on Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft {
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft instance,
    TRes Function(Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft)
        then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft;

  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft;

  TRes call({
    String? id,
    String? nextBillingDate,
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy?
        deliveryPolicy,
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy?
        billingPolicy,
    String? $__typename,
  });
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
      TRes> get deliveryPolicy;
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
      TRes> get billingPolicy;
}

class _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
            TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft _instance;

  final TRes Function(
      Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? nextBillingDate = _undefined,
    Object? deliveryPolicy = _undefined,
    Object? billingPolicy = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        deliveryPolicy: deliveryPolicy == _undefined || deliveryPolicy == null
            ? _instance.deliveryPolicy
            : (deliveryPolicy
                as Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy),
        billingPolicy: billingPolicy == _undefined || billingPolicy == null
            ? _instance.billingPolicy
            : (billingPolicy
                as Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
      TRes> get deliveryPolicy {
    final local$deliveryPolicy = _instance.deliveryPolicy;
    return CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
        local$deliveryPolicy, (e) => call(deliveryPolicy: e));
  }

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
      TRes> get billingPolicy {
    final local$billingPolicy = _instance.billingPolicy;
    return CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
        local$billingPolicy, (e) => call(billingPolicy: e));
  }
}

class _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft<
            TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    String? nextBillingDate,
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy?
        deliveryPolicy,
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy?
        billingPolicy,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
          TRes>
      get deliveryPolicy =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
              .stub(_res);

  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
          TRes>
      get billingPolicy =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
              .stub(_res);
}

class Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy {
  Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SubscriptionDeliveryPolicy',
  });

  factory Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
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
            is Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy) ||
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

extension UtilityExtension$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
    on Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy {
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy>
      get copyWith =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
    TRes> {
  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
        instance,
    TRes Function(
            Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy)
        then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy;

  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
            TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy
      _instance;

  final TRes Function(
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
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

class _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy<
            TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$deliveryPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy {
  Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy({
    required this.intervalCount,
    required this.interval,
    this.$__typename = 'SubscriptionBillingPolicy',
  });

  factory Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$intervalCount = json['intervalCount'];
    final l$interval = json['interval'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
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
            is Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy) ||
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

extension UtilityExtension$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
    on Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy {
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy>
      get copyWith =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
    TRes> {
  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
        instance,
    TRes Function(
            Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy)
        then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy;

  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy;

  TRes call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
            TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy
      _instance;

  final TRes Function(
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? intervalCount = _undefined,
    Object? interval = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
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

class _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy<
            TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$draft$billingPolicy(
      this._res);

  TRes _res;

  call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors {
  Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors({
    this.code,
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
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
            is Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors) ||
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

extension UtilityExtension$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors
    on Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors {
  CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
          Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
    Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors instance,
    TRes Function(
            Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors;

  factory CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors;

  TRes call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors
      _instance;

  final TRes Function(
      Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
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

class _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$updateIntervalDraft$subscriptionDraftUpdate$userErrors(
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
