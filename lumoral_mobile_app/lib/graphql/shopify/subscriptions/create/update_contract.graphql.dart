import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$updateContract {
  factory Variables$Mutation$updateContract({
    required String draftId,
    required String paymentMethodId,
  }) =>
      Variables$Mutation$updateContract._({
        r'draftId': draftId,
        r'paymentMethodId': paymentMethodId,
      });

  Variables$Mutation$updateContract._(this._$data);

  factory Variables$Mutation$updateContract.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = (l$paymentMethodId as String);
    return Variables$Mutation$updateContract._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  String get paymentMethodId => (_$data['paymentMethodId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Variables$Mutation$updateContract<Variables$Mutation$updateContract>
      get copyWith => CopyWith$Variables$Mutation$updateContract(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$updateContract) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draftId = draftId;
    final lOther$draftId = other.draftId;
    if (l$draftId != lOther$draftId) {
      return false;
    }
    final l$paymentMethodId = paymentMethodId;
    final lOther$paymentMethodId = other.paymentMethodId;
    if (l$paymentMethodId != lOther$paymentMethodId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$draftId = draftId;
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([
      l$draftId,
      l$paymentMethodId,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$updateContract<TRes> {
  factory CopyWith$Variables$Mutation$updateContract(
    Variables$Mutation$updateContract instance,
    TRes Function(Variables$Mutation$updateContract) then,
  ) = _CopyWithImpl$Variables$Mutation$updateContract;

  factory CopyWith$Variables$Mutation$updateContract.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$updateContract;

  TRes call({
    String? draftId,
    String? paymentMethodId,
  });
}

class _CopyWithImpl$Variables$Mutation$updateContract<TRes>
    implements CopyWith$Variables$Mutation$updateContract<TRes> {
  _CopyWithImpl$Variables$Mutation$updateContract(
    this._instance,
    this._then,
  );

  final Variables$Mutation$updateContract _instance;

  final TRes Function(Variables$Mutation$updateContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draftId = _undefined,
    Object? paymentMethodId = _undefined,
  }) =>
      _then(Variables$Mutation$updateContract._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
        if (paymentMethodId != _undefined && paymentMethodId != null)
          'paymentMethodId': (paymentMethodId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$updateContract<TRes>
    implements CopyWith$Variables$Mutation$updateContract<TRes> {
  _CopyWithStubImpl$Variables$Mutation$updateContract(this._res);

  TRes _res;

  call({
    String? draftId,
    String? paymentMethodId,
  }) =>
      _res;
}

class Mutation$updateContract {
  Mutation$updateContract({
    this.subscriptionDraftUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$updateContract.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftUpdate = json['subscriptionDraftUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$updateContract(
      subscriptionDraftUpdate: l$subscriptionDraftUpdate == null
          ? null
          : Mutation$updateContract$subscriptionDraftUpdate.fromJson(
              (l$subscriptionDraftUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateContract$subscriptionDraftUpdate?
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
    if (!(other is Mutation$updateContract) ||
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

extension UtilityExtension$Mutation$updateContract on Mutation$updateContract {
  CopyWith$Mutation$updateContract<Mutation$updateContract> get copyWith =>
      CopyWith$Mutation$updateContract(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$updateContract<TRes> {
  factory CopyWith$Mutation$updateContract(
    Mutation$updateContract instance,
    TRes Function(Mutation$updateContract) then,
  ) = _CopyWithImpl$Mutation$updateContract;

  factory CopyWith$Mutation$updateContract.stub(TRes res) =
      _CopyWithStubImpl$Mutation$updateContract;

  TRes call({
    Mutation$updateContract$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate;
}

class _CopyWithImpl$Mutation$updateContract<TRes>
    implements CopyWith$Mutation$updateContract<TRes> {
  _CopyWithImpl$Mutation$updateContract(
    this._instance,
    this._then,
  );

  final Mutation$updateContract _instance;

  final TRes Function(Mutation$updateContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateContract(
        subscriptionDraftUpdate: subscriptionDraftUpdate == _undefined
            ? _instance.subscriptionDraftUpdate
            : (subscriptionDraftUpdate
                as Mutation$updateContract$subscriptionDraftUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate {
    final local$subscriptionDraftUpdate = _instance.subscriptionDraftUpdate;
    return local$subscriptionDraftUpdate == null
        ? CopyWith$Mutation$updateContract$subscriptionDraftUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$updateContract$subscriptionDraftUpdate(
            local$subscriptionDraftUpdate,
            (e) => call(subscriptionDraftUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$updateContract<TRes>
    implements CopyWith$Mutation$updateContract<TRes> {
  _CopyWithStubImpl$Mutation$updateContract(this._res);

  TRes _res;

  call({
    Mutation$updateContract$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate =>
          CopyWith$Mutation$updateContract$subscriptionDraftUpdate.stub(_res);
}

const documentNodeMutationupdateContract = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'updateContract'),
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
        variable: VariableNode(name: NameNode(value: 'paymentMethodId')),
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
                name: NameNode(value: 'paymentMethodId'),
                value: VariableNode(name: NameNode(value: 'paymentMethodId')),
              )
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
Mutation$updateContract _parserFn$Mutation$updateContract(
        Map<String, dynamic> data) =>
    Mutation$updateContract.fromJson(data);
typedef OnMutationCompleted$Mutation$updateContract = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$updateContract?,
);

class Options$Mutation$updateContract
    extends graphql.MutationOptions<Mutation$updateContract> {
  Options$Mutation$updateContract({
    String? operationName,
    required Variables$Mutation$updateContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateContract>? update,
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
                        : _parserFn$Mutation$updateContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateContract,
          parserFn: _parserFn$Mutation$updateContract,
        );

  final OnMutationCompleted$Mutation$updateContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$updateContract
    extends graphql.WatchQueryOptions<Mutation$updateContract> {
  WatchOptions$Mutation$updateContract({
    String? operationName,
    required Variables$Mutation$updateContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateContract? typedOptimisticResult,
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
          document: documentNodeMutationupdateContract,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$updateContract,
        );
}

extension ClientExtension$Mutation$updateContract on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$updateContract>> mutate$updateContract(
          Options$Mutation$updateContract options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$updateContract> watchMutation$updateContract(
          WatchOptions$Mutation$updateContract options) =>
      this.watchMutation(options);
}

class Mutation$updateContract$HookResult {
  Mutation$updateContract$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$updateContract runMutation;

  final graphql.QueryResult<Mutation$updateContract> result;
}

Mutation$updateContract$HookResult useMutation$updateContract(
    [WidgetOptions$Mutation$updateContract? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$updateContract());
  return Mutation$updateContract$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$updateContract>
    useWatchMutation$updateContract(
            WatchOptions$Mutation$updateContract options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$updateContract
    extends graphql.MutationOptions<Mutation$updateContract> {
  WidgetOptions$Mutation$updateContract({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$updateContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$updateContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$updateContract>? update,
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
                        : _parserFn$Mutation$updateContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationupdateContract,
          parserFn: _parserFn$Mutation$updateContract,
        );

  final OnMutationCompleted$Mutation$updateContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$updateContract
    = graphql.MultiSourceResult<Mutation$updateContract> Function(
  Variables$Mutation$updateContract, {
  Object? optimisticResult,
  Mutation$updateContract? typedOptimisticResult,
});
typedef Builder$Mutation$updateContract = widgets.Widget Function(
  RunMutation$Mutation$updateContract,
  graphql.QueryResult<Mutation$updateContract>?,
);

class Mutation$updateContract$Widget
    extends graphql_flutter.Mutation<Mutation$updateContract> {
  Mutation$updateContract$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$updateContract? options,
    required Builder$Mutation$updateContract builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$updateContract(),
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

class Mutation$updateContract$subscriptionDraftUpdate {
  Mutation$updateContract$subscriptionDraftUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftUpdatePayload',
  });

  factory Mutation$updateContract$subscriptionDraftUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$updateContract$subscriptionDraftUpdate(
      draft: l$draft == null
          ? null
          : Mutation$updateContract$subscriptionDraftUpdate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) => Mutation$updateContract$subscriptionDraftUpdate$userErrors
              .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$updateContract$subscriptionDraftUpdate$draft? draft;

  final List<Mutation$updateContract$subscriptionDraftUpdate$userErrors>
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
    if (!(other is Mutation$updateContract$subscriptionDraftUpdate) ||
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

extension UtilityExtension$Mutation$updateContract$subscriptionDraftUpdate
    on Mutation$updateContract$subscriptionDraftUpdate {
  CopyWith$Mutation$updateContract$subscriptionDraftUpdate<
          Mutation$updateContract$subscriptionDraftUpdate>
      get copyWith => CopyWith$Mutation$updateContract$subscriptionDraftUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes> {
  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate(
    Mutation$updateContract$subscriptionDraftUpdate instance,
    TRes Function(Mutation$updateContract$subscriptionDraftUpdate) then,
  ) = _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate;

  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate;

  TRes call({
    Mutation$updateContract$subscriptionDraftUpdate$draft? draft,
    List<Mutation$updateContract$subscriptionDraftUpdate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes>
      get draft;
  TRes userErrors(
      Iterable<Mutation$updateContract$subscriptionDraftUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
                      Mutation$updateContract$subscriptionDraftUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes> {
  _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate(
    this._instance,
    this._then,
  );

  final Mutation$updateContract$subscriptionDraftUpdate _instance;

  final TRes Function(Mutation$updateContract$subscriptionDraftUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateContract$subscriptionDraftUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft as Mutation$updateContract$subscriptionDraftUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$updateContract$subscriptionDraftUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes>
      get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft.stub(
            _then(_instance))
        : CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$updateContract$subscriptionDraftUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
                          Mutation$updateContract$subscriptionDraftUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$updateContract$subscriptionDraftUpdate<TRes> {
  _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate(this._res);

  TRes _res;

  call({
    Mutation$updateContract$subscriptionDraftUpdate$draft? draft,
    List<Mutation$updateContract$subscriptionDraftUpdate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes>
      get draft =>
          CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft.stub(
              _res);

  userErrors(_fn) => _res;
}

class Mutation$updateContract$subscriptionDraftUpdate$draft {
  Mutation$updateContract$subscriptionDraftUpdate$draft({
    required this.id,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$updateContract$subscriptionDraftUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$updateContract$subscriptionDraftUpdate$draft(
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
    if (!(other is Mutation$updateContract$subscriptionDraftUpdate$draft) ||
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

extension UtilityExtension$Mutation$updateContract$subscriptionDraftUpdate$draft
    on Mutation$updateContract$subscriptionDraftUpdate$draft {
  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<
          Mutation$updateContract$subscriptionDraftUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft(
    Mutation$updateContract$subscriptionDraftUpdate$draft instance,
    TRes Function(Mutation$updateContract$subscriptionDraftUpdate$draft) then,
  ) = _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$draft;

  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$draft;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes>
    implements
        CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$updateContract$subscriptionDraftUpdate$draft _instance;

  final TRes Function(Mutation$updateContract$subscriptionDraftUpdate$draft)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateContract$subscriptionDraftUpdate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$updateContract$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$updateContract$subscriptionDraftUpdate$userErrors {
  Mutation$updateContract$subscriptionDraftUpdate$userErrors({
    this.code,
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$updateContract$subscriptionDraftUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$updateContract$subscriptionDraftUpdate$userErrors(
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
            is Mutation$updateContract$subscriptionDraftUpdate$userErrors) ||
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

extension UtilityExtension$Mutation$updateContract$subscriptionDraftUpdate$userErrors
    on Mutation$updateContract$subscriptionDraftUpdate$userErrors {
  CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
          Mutation$updateContract$subscriptionDraftUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors(
    Mutation$updateContract$subscriptionDraftUpdate$userErrors instance,
    TRes Function(Mutation$updateContract$subscriptionDraftUpdate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors;

  factory CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors;

  TRes call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$updateContract$subscriptionDraftUpdate$userErrors _instance;

  final TRes Function(
      Mutation$updateContract$subscriptionDraftUpdate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$updateContract$subscriptionDraftUpdate$userErrors(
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

class _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$updateContract$subscriptionDraftUpdate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$updateContract$subscriptionDraftUpdate$userErrors(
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
