import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$attemptBilling {
  factory Variables$Mutation$attemptBilling({
    required String idempotencyKey,
    required String subscriptionId,
  }) =>
      Variables$Mutation$attemptBilling._({
        r'idempotencyKey': idempotencyKey,
        r'subscriptionId': subscriptionId,
      });

  Variables$Mutation$attemptBilling._(this._$data);

  factory Variables$Mutation$attemptBilling.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$idempotencyKey = data['idempotencyKey'];
    result$data['idempotencyKey'] = (l$idempotencyKey as String);
    final l$subscriptionId = data['subscriptionId'];
    result$data['subscriptionId'] = (l$subscriptionId as String);
    return Variables$Mutation$attemptBilling._(result$data);
  }

  Map<String, dynamic> _$data;

  String get idempotencyKey => (_$data['idempotencyKey'] as String);

  String get subscriptionId => (_$data['subscriptionId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$idempotencyKey = idempotencyKey;
    result$data['idempotencyKey'] = l$idempotencyKey;
    final l$subscriptionId = subscriptionId;
    result$data['subscriptionId'] = l$subscriptionId;
    return result$data;
  }

  CopyWith$Variables$Mutation$attemptBilling<Variables$Mutation$attemptBilling>
      get copyWith => CopyWith$Variables$Mutation$attemptBilling(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$attemptBilling) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$idempotencyKey = idempotencyKey;
    final lOther$idempotencyKey = other.idempotencyKey;
    if (l$idempotencyKey != lOther$idempotencyKey) {
      return false;
    }
    final l$subscriptionId = subscriptionId;
    final lOther$subscriptionId = other.subscriptionId;
    if (l$subscriptionId != lOther$subscriptionId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$idempotencyKey = idempotencyKey;
    final l$subscriptionId = subscriptionId;
    return Object.hashAll([
      l$idempotencyKey,
      l$subscriptionId,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$attemptBilling<TRes> {
  factory CopyWith$Variables$Mutation$attemptBilling(
    Variables$Mutation$attemptBilling instance,
    TRes Function(Variables$Mutation$attemptBilling) then,
  ) = _CopyWithImpl$Variables$Mutation$attemptBilling;

  factory CopyWith$Variables$Mutation$attemptBilling.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$attemptBilling;

  TRes call({
    String? idempotencyKey,
    String? subscriptionId,
  });
}

class _CopyWithImpl$Variables$Mutation$attemptBilling<TRes>
    implements CopyWith$Variables$Mutation$attemptBilling<TRes> {
  _CopyWithImpl$Variables$Mutation$attemptBilling(
    this._instance,
    this._then,
  );

  final Variables$Mutation$attemptBilling _instance;

  final TRes Function(Variables$Mutation$attemptBilling) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? idempotencyKey = _undefined,
    Object? subscriptionId = _undefined,
  }) =>
      _then(Variables$Mutation$attemptBilling._({
        ..._instance._$data,
        if (idempotencyKey != _undefined && idempotencyKey != null)
          'idempotencyKey': (idempotencyKey as String),
        if (subscriptionId != _undefined && subscriptionId != null)
          'subscriptionId': (subscriptionId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$attemptBilling<TRes>
    implements CopyWith$Variables$Mutation$attemptBilling<TRes> {
  _CopyWithStubImpl$Variables$Mutation$attemptBilling(this._res);

  TRes _res;

  call({
    String? idempotencyKey,
    String? subscriptionId,
  }) =>
      _res;
}

class Mutation$attemptBilling {
  Mutation$attemptBilling({
    this.subscriptionBillingAttemptCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$attemptBilling.fromJson(Map<String, dynamic> json) {
    final l$subscriptionBillingAttemptCreate =
        json['subscriptionBillingAttemptCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling(
      subscriptionBillingAttemptCreate: l$subscriptionBillingAttemptCreate ==
              null
          ? null
          : Mutation$attemptBilling$subscriptionBillingAttemptCreate.fromJson(
              (l$subscriptionBillingAttemptCreate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate?
      subscriptionBillingAttemptCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionBillingAttemptCreate = subscriptionBillingAttemptCreate;
    _resultData['subscriptionBillingAttemptCreate'] =
        l$subscriptionBillingAttemptCreate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionBillingAttemptCreate = subscriptionBillingAttemptCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionBillingAttemptCreate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$attemptBilling) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionBillingAttemptCreate = subscriptionBillingAttemptCreate;
    final lOther$subscriptionBillingAttemptCreate =
        other.subscriptionBillingAttemptCreate;
    if (l$subscriptionBillingAttemptCreate !=
        lOther$subscriptionBillingAttemptCreate) {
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

extension UtilityExtension$Mutation$attemptBilling on Mutation$attemptBilling {
  CopyWith$Mutation$attemptBilling<Mutation$attemptBilling> get copyWith =>
      CopyWith$Mutation$attemptBilling(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$attemptBilling<TRes> {
  factory CopyWith$Mutation$attemptBilling(
    Mutation$attemptBilling instance,
    TRes Function(Mutation$attemptBilling) then,
  ) = _CopyWithImpl$Mutation$attemptBilling;

  factory CopyWith$Mutation$attemptBilling.stub(TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling;

  TRes call({
    Mutation$attemptBilling$subscriptionBillingAttemptCreate?
        subscriptionBillingAttemptCreate,
    String? $__typename,
  });
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<TRes>
      get subscriptionBillingAttemptCreate;
}

class _CopyWithImpl$Mutation$attemptBilling<TRes>
    implements CopyWith$Mutation$attemptBilling<TRes> {
  _CopyWithImpl$Mutation$attemptBilling(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling _instance;

  final TRes Function(Mutation$attemptBilling) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionBillingAttemptCreate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$attemptBilling(
        subscriptionBillingAttemptCreate: subscriptionBillingAttemptCreate ==
                _undefined
            ? _instance.subscriptionBillingAttemptCreate
            : (subscriptionBillingAttemptCreate
                as Mutation$attemptBilling$subscriptionBillingAttemptCreate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<TRes>
      get subscriptionBillingAttemptCreate {
    final local$subscriptionBillingAttemptCreate =
        _instance.subscriptionBillingAttemptCreate;
    return local$subscriptionBillingAttemptCreate == null
        ? CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate
            .stub(_then(_instance))
        : CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate(
            local$subscriptionBillingAttemptCreate,
            (e) => call(subscriptionBillingAttemptCreate: e));
  }
}

class _CopyWithStubImpl$Mutation$attemptBilling<TRes>
    implements CopyWith$Mutation$attemptBilling<TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling(this._res);

  TRes _res;

  call({
    Mutation$attemptBilling$subscriptionBillingAttemptCreate?
        subscriptionBillingAttemptCreate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<TRes>
      get subscriptionBillingAttemptCreate =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate
              .stub(_res);
}

const documentNodeMutationattemptBilling = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'attemptBilling'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'idempotencyKey')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'subscriptionId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionBillingAttemptCreate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'subscriptionBillingAttemptInput'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'idempotencyKey'),
                value: VariableNode(name: NameNode(value: 'idempotencyKey')),
              )
            ]),
          ),
          ArgumentNode(
            name: NameNode(value: 'subscriptionContractId'),
            value: VariableNode(name: NameNode(value: 'subscriptionId')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'subscriptionBillingAttempt'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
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
                name: NameNode(value: 'originTime'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'ready'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'subscriptionContract'),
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
                    name: NameNode(value: 'createdAt'),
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
                name: NameNode(value: 'field'),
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
Mutation$attemptBilling _parserFn$Mutation$attemptBilling(
        Map<String, dynamic> data) =>
    Mutation$attemptBilling.fromJson(data);
typedef OnMutationCompleted$Mutation$attemptBilling = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$attemptBilling?,
);

class Options$Mutation$attemptBilling
    extends graphql.MutationOptions<Mutation$attemptBilling> {
  Options$Mutation$attemptBilling({
    String? operationName,
    required Variables$Mutation$attemptBilling variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$attemptBilling? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$attemptBilling? onCompleted,
    graphql.OnMutationUpdate<Mutation$attemptBilling>? update,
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
                        : _parserFn$Mutation$attemptBilling(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationattemptBilling,
          parserFn: _parserFn$Mutation$attemptBilling,
        );

  final OnMutationCompleted$Mutation$attemptBilling? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$attemptBilling
    extends graphql.WatchQueryOptions<Mutation$attemptBilling> {
  WatchOptions$Mutation$attemptBilling({
    String? operationName,
    required Variables$Mutation$attemptBilling variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$attemptBilling? typedOptimisticResult,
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
          document: documentNodeMutationattemptBilling,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$attemptBilling,
        );
}

extension ClientExtension$Mutation$attemptBilling on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$attemptBilling>> mutate$attemptBilling(
          Options$Mutation$attemptBilling options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$attemptBilling> watchMutation$attemptBilling(
          WatchOptions$Mutation$attemptBilling options) =>
      this.watchMutation(options);
}

class Mutation$attemptBilling$HookResult {
  Mutation$attemptBilling$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$attemptBilling runMutation;

  final graphql.QueryResult<Mutation$attemptBilling> result;
}

Mutation$attemptBilling$HookResult useMutation$attemptBilling(
    [WidgetOptions$Mutation$attemptBilling? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$attemptBilling());
  return Mutation$attemptBilling$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$attemptBilling>
    useWatchMutation$attemptBilling(
            WatchOptions$Mutation$attemptBilling options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$attemptBilling
    extends graphql.MutationOptions<Mutation$attemptBilling> {
  WidgetOptions$Mutation$attemptBilling({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$attemptBilling? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$attemptBilling? onCompleted,
    graphql.OnMutationUpdate<Mutation$attemptBilling>? update,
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
                        : _parserFn$Mutation$attemptBilling(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationattemptBilling,
          parserFn: _parserFn$Mutation$attemptBilling,
        );

  final OnMutationCompleted$Mutation$attemptBilling? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$attemptBilling
    = graphql.MultiSourceResult<Mutation$attemptBilling> Function(
  Variables$Mutation$attemptBilling, {
  Object? optimisticResult,
  Mutation$attemptBilling? typedOptimisticResult,
});
typedef Builder$Mutation$attemptBilling = widgets.Widget Function(
  RunMutation$Mutation$attemptBilling,
  graphql.QueryResult<Mutation$attemptBilling>?,
);

class Mutation$attemptBilling$Widget
    extends graphql_flutter.Mutation<Mutation$attemptBilling> {
  Mutation$attemptBilling$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$attemptBilling? options,
    required Builder$Mutation$attemptBilling builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$attemptBilling(),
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

class Mutation$attemptBilling$subscriptionBillingAttemptCreate {
  Mutation$attemptBilling$subscriptionBillingAttemptCreate({
    this.subscriptionBillingAttempt,
    required this.userErrors,
    this.$__typename = 'SubscriptionBillingAttemptCreatePayload',
  });

  factory Mutation$attemptBilling$subscriptionBillingAttemptCreate.fromJson(
      Map<String, dynamic> json) {
    final l$subscriptionBillingAttempt = json['subscriptionBillingAttempt'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling$subscriptionBillingAttemptCreate(
      subscriptionBillingAttempt: l$subscriptionBillingAttempt == null
          ? null
          : Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
              .fromJson((l$subscriptionBillingAttempt as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt?
      subscriptionBillingAttempt;

  final List<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionBillingAttempt = subscriptionBillingAttempt;
    _resultData['subscriptionBillingAttempt'] =
        l$subscriptionBillingAttempt?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionBillingAttempt = subscriptionBillingAttempt;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionBillingAttempt,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$attemptBilling$subscriptionBillingAttemptCreate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionBillingAttempt = subscriptionBillingAttempt;
    final lOther$subscriptionBillingAttempt = other.subscriptionBillingAttempt;
    if (l$subscriptionBillingAttempt != lOther$subscriptionBillingAttempt) {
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

extension UtilityExtension$Mutation$attemptBilling$subscriptionBillingAttemptCreate
    on Mutation$attemptBilling$subscriptionBillingAttemptCreate {
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate>
      get copyWith =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
    TRes> {
  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate(
    Mutation$attemptBilling$subscriptionBillingAttemptCreate instance,
    TRes Function(Mutation$attemptBilling$subscriptionBillingAttemptCreate)
        then,
  ) = _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate;

  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate;

  TRes call({
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt?
        subscriptionBillingAttempt,
    List<Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
      TRes> get subscriptionBillingAttempt;
  TRes userErrors(
      Iterable<Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
                      Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
            TRes> {
  _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate _instance;

  final TRes Function(Mutation$attemptBilling$subscriptionBillingAttemptCreate)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionBillingAttempt = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$attemptBilling$subscriptionBillingAttemptCreate(
        subscriptionBillingAttempt: subscriptionBillingAttempt == _undefined
            ? _instance.subscriptionBillingAttempt
            : (subscriptionBillingAttempt
                as Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
      TRes> get subscriptionBillingAttempt {
    final local$subscriptionBillingAttempt =
        _instance.subscriptionBillingAttempt;
    return local$subscriptionBillingAttempt == null
        ? CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
            .stub(_then(_instance))
        : CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
            local$subscriptionBillingAttempt,
            (e) => call(subscriptionBillingAttempt: e));
  }

  TRes userErrors(
          Iterable<Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
                          Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate<
            TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate(
      this._res);

  TRes _res;

  call({
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt?
        subscriptionBillingAttempt,
    List<Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
          TRes>
      get subscriptionBillingAttempt =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt {
  Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt({
    this.completedAt,
    required this.createdAt,
    required this.id,
    this.errorCode,
    this.errorMessage,
    this.nextActionUrl,
    this.originTime,
    required this.ready,
    required this.subscriptionContract,
    this.$__typename = 'SubscriptionBillingAttempt',
  });

  factory Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt.fromJson(
      Map<String, dynamic> json) {
    final l$completedAt = json['completedAt'];
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$errorCode = json['errorCode'];
    final l$errorMessage = json['errorMessage'];
    final l$nextActionUrl = json['nextActionUrl'];
    final l$originTime = json['originTime'];
    final l$ready = json['ready'];
    final l$subscriptionContract = json['subscriptionContract'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
      completedAt: (l$completedAt as String?),
      createdAt: (l$createdAt as String),
      id: (l$id as String),
      errorCode: l$errorCode == null
          ? null
          : fromJson$Enum$SubscriptionBillingAttemptErrorCode(
              (l$errorCode as String)),
      errorMessage: (l$errorMessage as String?),
      nextActionUrl: (l$nextActionUrl as String?),
      originTime: (l$originTime as String?),
      ready: (l$ready as bool),
      subscriptionContract:
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
              .fromJson((l$subscriptionContract as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String? completedAt;

  final String createdAt;

  final String id;

  final Enum$SubscriptionBillingAttemptErrorCode? errorCode;

  final String? errorMessage;

  final String? nextActionUrl;

  final String? originTime;

  final bool ready;

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
      subscriptionContract;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$completedAt = completedAt;
    _resultData['completedAt'] = l$completedAt;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$errorCode = errorCode;
    _resultData['errorCode'] = l$errorCode == null
        ? null
        : toJson$Enum$SubscriptionBillingAttemptErrorCode(l$errorCode);
    final l$errorMessage = errorMessage;
    _resultData['errorMessage'] = l$errorMessage;
    final l$nextActionUrl = nextActionUrl;
    _resultData['nextActionUrl'] = l$nextActionUrl;
    final l$originTime = originTime;
    _resultData['originTime'] = l$originTime;
    final l$ready = ready;
    _resultData['ready'] = l$ready;
    final l$subscriptionContract = subscriptionContract;
    _resultData['subscriptionContract'] = l$subscriptionContract.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$completedAt = completedAt;
    final l$createdAt = createdAt;
    final l$id = id;
    final l$errorCode = errorCode;
    final l$errorMessage = errorMessage;
    final l$nextActionUrl = nextActionUrl;
    final l$originTime = originTime;
    final l$ready = ready;
    final l$subscriptionContract = subscriptionContract;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$completedAt,
      l$createdAt,
      l$id,
      l$errorCode,
      l$errorMessage,
      l$nextActionUrl,
      l$originTime,
      l$ready,
      l$subscriptionContract,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt) ||
        runtimeType != other.runtimeType) {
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
    final l$originTime = originTime;
    final lOther$originTime = other.originTime;
    if (l$originTime != lOther$originTime) {
      return false;
    }
    final l$ready = ready;
    final lOther$ready = other.ready;
    if (l$ready != lOther$ready) {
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

extension UtilityExtension$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
    on Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt {
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt>
      get copyWith =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
    TRes> {
  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
        instance,
    TRes Function(
            Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt)
        then,
  ) = _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt;

  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt;

  TRes call({
    String? completedAt,
    String? createdAt,
    String? id,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? errorMessage,
    String? nextActionUrl,
    String? originTime,
    bool? ready,
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract?
        subscriptionContract,
    String? $__typename,
  });
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
      TRes> get subscriptionContract;
}

class _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
            TRes> {
  _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt
      _instance;

  final TRes Function(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? completedAt = _undefined,
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? errorCode = _undefined,
    Object? errorMessage = _undefined,
    Object? nextActionUrl = _undefined,
    Object? originTime = _undefined,
    Object? ready = _undefined,
    Object? subscriptionContract = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
        completedAt: completedAt == _undefined
            ? _instance.completedAt
            : (completedAt as String?),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        errorCode: errorCode == _undefined
            ? _instance.errorCode
            : (errorCode as Enum$SubscriptionBillingAttemptErrorCode?),
        errorMessage: errorMessage == _undefined
            ? _instance.errorMessage
            : (errorMessage as String?),
        nextActionUrl: nextActionUrl == _undefined
            ? _instance.nextActionUrl
            : (nextActionUrl as String?),
        originTime: originTime == _undefined
            ? _instance.originTime
            : (originTime as String?),
        ready: ready == _undefined || ready == null
            ? _instance.ready
            : (ready as bool),
        subscriptionContract: subscriptionContract == _undefined ||
                subscriptionContract == null
            ? _instance.subscriptionContract
            : (subscriptionContract
                as Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
      TRes> get subscriptionContract {
    final local$subscriptionContract = _instance.subscriptionContract;
    return CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
        local$subscriptionContract, (e) => call(subscriptionContract: e));
  }
}

class _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt<
            TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt(
      this._res);

  TRes _res;

  call({
    String? completedAt,
    String? createdAt,
    String? id,
    Enum$SubscriptionBillingAttemptErrorCode? errorCode,
    String? errorMessage,
    String? nextActionUrl,
    String? originTime,
    bool? ready,
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract?
        subscriptionContract,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
          TRes>
      get subscriptionContract =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
              .stub(_res);
}

class Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract {
  Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract({
    required this.id,
    this.nextBillingDate,
    required this.status,
    required this.updatedAt,
    required this.billingPolicy,
    required this.createdAt,
    this.$__typename = 'SubscriptionContract',
  });

  factory Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$status = json['status'];
    final l$updatedAt = json['updatedAt'];
    final l$billingPolicy = json['billingPolicy'];
    final l$createdAt = json['createdAt'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
      id: (l$id as String),
      nextBillingDate: (l$nextBillingDate as String?),
      status: fromJson$Enum$SubscriptionContractSubscriptionStatus(
          (l$status as String)),
      updatedAt: (l$updatedAt as String),
      billingPolicy:
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
              .fromJson((l$billingPolicy as Map<String, dynamic>)),
      createdAt: (l$createdAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? nextBillingDate;

  final Enum$SubscriptionContractSubscriptionStatus status;

  final String updatedAt;

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
      billingPolicy;

  final String createdAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
    final l$status = status;
    _resultData['status'] =
        toJson$Enum$SubscriptionContractSubscriptionStatus(l$status);
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$billingPolicy = billingPolicy;
    _resultData['billingPolicy'] = l$billingPolicy.toJson();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$nextBillingDate = nextBillingDate;
    final l$status = status;
    final l$updatedAt = updatedAt;
    final l$billingPolicy = billingPolicy;
    final l$createdAt = createdAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$nextBillingDate,
      l$status,
      l$updatedAt,
      l$billingPolicy,
      l$createdAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract) ||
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
    final l$billingPolicy = billingPolicy;
    final lOther$billingPolicy = other.billingPolicy;
    if (l$billingPolicy != lOther$billingPolicy) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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

extension UtilityExtension$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
    on Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract {
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract>
      get copyWith =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
    TRes> {
  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
        instance,
    TRes Function(
            Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract)
        then,
  ) = _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract;

  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract;

  TRes call({
    String? id,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? updatedAt,
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy?
        billingPolicy,
    String? createdAt,
    String? $__typename,
  });
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
      TRes> get billingPolicy;
}

class _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
            TRes> {
  _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract
      _instance;

  final TRes Function(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? nextBillingDate = _undefined,
    Object? status = _undefined,
    Object? updatedAt = _undefined,
    Object? billingPolicy = _undefined,
    Object? createdAt = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        status: status == _undefined || status == null
            ? _instance.status
            : (status as Enum$SubscriptionContractSubscriptionStatus),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        billingPolicy: billingPolicy == _undefined || billingPolicy == null
            ? _instance.billingPolicy
            : (billingPolicy
                as Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
      TRes> get billingPolicy {
    final local$billingPolicy = _instance.billingPolicy;
    return CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
        local$billingPolicy, (e) => call(billingPolicy: e));
  }
}

class _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract<
            TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract(
      this._res);

  TRes _res;

  call({
    String? id,
    String? nextBillingDate,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? updatedAt,
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy?
        billingPolicy,
    String? createdAt,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
          TRes>
      get billingPolicy =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
              .stub(_res);
}

class Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy {
  Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SubscriptionBillingPolicy',
  });

  factory Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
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
            is Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy) ||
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

extension UtilityExtension$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
    on Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy {
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy>
      get copyWith =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
    TRes> {
  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
        instance,
    TRes Function(
            Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy)
        then,
  ) = _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy;

  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
            TRes> {
  _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy
      _instance;

  final TRes Function(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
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

class _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy<
            TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$subscriptionBillingAttempt$subscriptionContract$billingPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors {
  Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors({
    this.field,
    this.code,
    required this.message,
    this.$__typename = 'BillingAttemptUserError',
  });

  factory Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$code = json['code'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      code: l$code == null
          ? null
          : fromJson$Enum$BillingAttemptUserErrorCode((l$code as String)),
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String>? field;

  final Enum$BillingAttemptUserErrorCode? code;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$field = field;
    _resultData['field'] = l$field?.map((e) => e).toList();
    final l$code = code;
    _resultData['code'] =
        l$code == null ? null : toJson$Enum$BillingAttemptUserErrorCode(l$code);
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$field = field;
    final l$code = code;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$field == null ? null : Object.hashAll(l$field.map((v) => v)),
      l$code,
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
            is Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors) ||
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
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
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

extension UtilityExtension$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors
    on Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors {
  CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors>
      get copyWith =>
          CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
    TRes> {
  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
    Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors
        instance,
    TRes Function(
            Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors;

  factory CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors;

  TRes call({
    List<String>? field,
    Enum$BillingAttemptUserErrorCode? code,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors
      _instance;

  final TRes Function(
          Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? code = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        code: code == _undefined
            ? _instance.code
            : (code as Enum$BillingAttemptUserErrorCode?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$attemptBilling$subscriptionBillingAttemptCreate$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    Enum$BillingAttemptUserErrorCode? code,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
