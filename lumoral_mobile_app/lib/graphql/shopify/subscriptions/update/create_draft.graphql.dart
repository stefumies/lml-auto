import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$createDraft {
  factory Variables$Mutation$createDraft({required String contractId}) =>
      Variables$Mutation$createDraft._({
        r'contractId': contractId,
      });

  Variables$Mutation$createDraft._(this._$data);

  factory Variables$Mutation$createDraft.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$contractId = data['contractId'];
    result$data['contractId'] = (l$contractId as String);
    return Variables$Mutation$createDraft._(result$data);
  }

  Map<String, dynamic> _$data;

  String get contractId => (_$data['contractId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$contractId = contractId;
    result$data['contractId'] = l$contractId;
    return result$data;
  }

  CopyWith$Variables$Mutation$createDraft<Variables$Mutation$createDraft>
      get copyWith => CopyWith$Variables$Mutation$createDraft(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$createDraft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contractId = contractId;
    final lOther$contractId = other.contractId;
    if (l$contractId != lOther$contractId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$contractId = contractId;
    return Object.hashAll([l$contractId]);
  }
}

abstract class CopyWith$Variables$Mutation$createDraft<TRes> {
  factory CopyWith$Variables$Mutation$createDraft(
    Variables$Mutation$createDraft instance,
    TRes Function(Variables$Mutation$createDraft) then,
  ) = _CopyWithImpl$Variables$Mutation$createDraft;

  factory CopyWith$Variables$Mutation$createDraft.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$createDraft;

  TRes call({String? contractId});
}

class _CopyWithImpl$Variables$Mutation$createDraft<TRes>
    implements CopyWith$Variables$Mutation$createDraft<TRes> {
  _CopyWithImpl$Variables$Mutation$createDraft(
    this._instance,
    this._then,
  );

  final Variables$Mutation$createDraft _instance;

  final TRes Function(Variables$Mutation$createDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? contractId = _undefined}) =>
      _then(Variables$Mutation$createDraft._({
        ..._instance._$data,
        if (contractId != _undefined && contractId != null)
          'contractId': (contractId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$createDraft<TRes>
    implements CopyWith$Variables$Mutation$createDraft<TRes> {
  _CopyWithStubImpl$Variables$Mutation$createDraft(this._res);

  TRes _res;

  call({String? contractId}) => _res;
}

class Mutation$createDraft {
  Mutation$createDraft({
    this.subscriptionContractUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$createDraft.fromJson(Map<String, dynamic> json) {
    final l$subscriptionContractUpdate = json['subscriptionContractUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$createDraft(
      subscriptionContractUpdate: l$subscriptionContractUpdate == null
          ? null
          : Mutation$createDraft$subscriptionContractUpdate.fromJson(
              (l$subscriptionContractUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createDraft$subscriptionContractUpdate?
      subscriptionContractUpdate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionContractUpdate = subscriptionContractUpdate;
    _resultData['subscriptionContractUpdate'] =
        l$subscriptionContractUpdate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionContractUpdate = subscriptionContractUpdate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionContractUpdate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$createDraft) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionContractUpdate = subscriptionContractUpdate;
    final lOther$subscriptionContractUpdate = other.subscriptionContractUpdate;
    if (l$subscriptionContractUpdate != lOther$subscriptionContractUpdate) {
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

extension UtilityExtension$Mutation$createDraft on Mutation$createDraft {
  CopyWith$Mutation$createDraft<Mutation$createDraft> get copyWith =>
      CopyWith$Mutation$createDraft(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$createDraft<TRes> {
  factory CopyWith$Mutation$createDraft(
    Mutation$createDraft instance,
    TRes Function(Mutation$createDraft) then,
  ) = _CopyWithImpl$Mutation$createDraft;

  factory CopyWith$Mutation$createDraft.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createDraft;

  TRes call({
    Mutation$createDraft$subscriptionContractUpdate? subscriptionContractUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes>
      get subscriptionContractUpdate;
}

class _CopyWithImpl$Mutation$createDraft<TRes>
    implements CopyWith$Mutation$createDraft<TRes> {
  _CopyWithImpl$Mutation$createDraft(
    this._instance,
    this._then,
  );

  final Mutation$createDraft _instance;

  final TRes Function(Mutation$createDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionContractUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createDraft(
        subscriptionContractUpdate: subscriptionContractUpdate == _undefined
            ? _instance.subscriptionContractUpdate
            : (subscriptionContractUpdate
                as Mutation$createDraft$subscriptionContractUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes>
      get subscriptionContractUpdate {
    final local$subscriptionContractUpdate =
        _instance.subscriptionContractUpdate;
    return local$subscriptionContractUpdate == null
        ? CopyWith$Mutation$createDraft$subscriptionContractUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$createDraft$subscriptionContractUpdate(
            local$subscriptionContractUpdate,
            (e) => call(subscriptionContractUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$createDraft<TRes>
    implements CopyWith$Mutation$createDraft<TRes> {
  _CopyWithStubImpl$Mutation$createDraft(this._res);

  TRes _res;

  call({
    Mutation$createDraft$subscriptionContractUpdate? subscriptionContractUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes>
      get subscriptionContractUpdate =>
          CopyWith$Mutation$createDraft$subscriptionContractUpdate.stub(_res);
}

const documentNodeMutationcreateDraft = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'createDraft'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'contractId')),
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
        name: NameNode(value: 'subscriptionContractUpdate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'contractId'),
            value: VariableNode(name: NameNode(value: 'contractId')),
          )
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
Mutation$createDraft _parserFn$Mutation$createDraft(
        Map<String, dynamic> data) =>
    Mutation$createDraft.fromJson(data);
typedef OnMutationCompleted$Mutation$createDraft = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$createDraft?,
);

class Options$Mutation$createDraft
    extends graphql.MutationOptions<Mutation$createDraft> {
  Options$Mutation$createDraft({
    String? operationName,
    required Variables$Mutation$createDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$createDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$createDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateDraft,
          parserFn: _parserFn$Mutation$createDraft,
        );

  final OnMutationCompleted$Mutation$createDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$createDraft
    extends graphql.WatchQueryOptions<Mutation$createDraft> {
  WatchOptions$Mutation$createDraft({
    String? operationName,
    required Variables$Mutation$createDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createDraft? typedOptimisticResult,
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
          document: documentNodeMutationcreateDraft,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$createDraft,
        );
}

extension ClientExtension$Mutation$createDraft on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$createDraft>> mutate$createDraft(
          Options$Mutation$createDraft options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$createDraft> watchMutation$createDraft(
          WatchOptions$Mutation$createDraft options) =>
      this.watchMutation(options);
}

class Mutation$createDraft$HookResult {
  Mutation$createDraft$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$createDraft runMutation;

  final graphql.QueryResult<Mutation$createDraft> result;
}

Mutation$createDraft$HookResult useMutation$createDraft(
    [WidgetOptions$Mutation$createDraft? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$createDraft());
  return Mutation$createDraft$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$createDraft> useWatchMutation$createDraft(
        WatchOptions$Mutation$createDraft options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$createDraft
    extends graphql.MutationOptions<Mutation$createDraft> {
  WidgetOptions$Mutation$createDraft({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$createDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$createDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateDraft,
          parserFn: _parserFn$Mutation$createDraft,
        );

  final OnMutationCompleted$Mutation$createDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$createDraft
    = graphql.MultiSourceResult<Mutation$createDraft> Function(
  Variables$Mutation$createDraft, {
  Object? optimisticResult,
  Mutation$createDraft? typedOptimisticResult,
});
typedef Builder$Mutation$createDraft = widgets.Widget Function(
  RunMutation$Mutation$createDraft,
  graphql.QueryResult<Mutation$createDraft>?,
);

class Mutation$createDraft$Widget
    extends graphql_flutter.Mutation<Mutation$createDraft> {
  Mutation$createDraft$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$createDraft? options,
    required Builder$Mutation$createDraft builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$createDraft(),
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

class Mutation$createDraft$subscriptionContractUpdate {
  Mutation$createDraft$subscriptionContractUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionContractUpdatePayload',
  });

  factory Mutation$createDraft$subscriptionContractUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$createDraft$subscriptionContractUpdate(
      draft: l$draft == null
          ? null
          : Mutation$createDraft$subscriptionContractUpdate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) => Mutation$createDraft$subscriptionContractUpdate$userErrors
              .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createDraft$subscriptionContractUpdate$draft? draft;

  final List<Mutation$createDraft$subscriptionContractUpdate$userErrors>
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
    if (!(other is Mutation$createDraft$subscriptionContractUpdate) ||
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

extension UtilityExtension$Mutation$createDraft$subscriptionContractUpdate
    on Mutation$createDraft$subscriptionContractUpdate {
  CopyWith$Mutation$createDraft$subscriptionContractUpdate<
          Mutation$createDraft$subscriptionContractUpdate>
      get copyWith => CopyWith$Mutation$createDraft$subscriptionContractUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes> {
  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate(
    Mutation$createDraft$subscriptionContractUpdate instance,
    TRes Function(Mutation$createDraft$subscriptionContractUpdate) then,
  ) = _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate;

  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate;

  TRes call({
    Mutation$createDraft$subscriptionContractUpdate$draft? draft,
    List<Mutation$createDraft$subscriptionContractUpdate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<TRes>
      get draft;
  TRes userErrors(
      Iterable<Mutation$createDraft$subscriptionContractUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
                      Mutation$createDraft$subscriptionContractUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate<TRes>
    implements CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes> {
  _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate(
    this._instance,
    this._then,
  );

  final Mutation$createDraft$subscriptionContractUpdate _instance;

  final TRes Function(Mutation$createDraft$subscriptionContractUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createDraft$subscriptionContractUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft as Mutation$createDraft$subscriptionContractUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$createDraft$subscriptionContractUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<TRes>
      get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft.stub(
            _then(_instance))
        : CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$createDraft$subscriptionContractUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
                          Mutation$createDraft$subscriptionContractUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate<TRes>
    implements CopyWith$Mutation$createDraft$subscriptionContractUpdate<TRes> {
  _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate(this._res);

  TRes _res;

  call({
    Mutation$createDraft$subscriptionContractUpdate$draft? draft,
    List<Mutation$createDraft$subscriptionContractUpdate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<TRes>
      get draft =>
          CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft.stub(
              _res);

  userErrors(_fn) => _res;
}

class Mutation$createDraft$subscriptionContractUpdate$draft {
  Mutation$createDraft$subscriptionContractUpdate$draft({
    required this.id,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$createDraft$subscriptionContractUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createDraft$subscriptionContractUpdate$draft(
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
    if (!(other is Mutation$createDraft$subscriptionContractUpdate$draft) ||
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

extension UtilityExtension$Mutation$createDraft$subscriptionContractUpdate$draft
    on Mutation$createDraft$subscriptionContractUpdate$draft {
  CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<
          Mutation$createDraft$subscriptionContractUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft(
    Mutation$createDraft$subscriptionContractUpdate$draft instance,
    TRes Function(Mutation$createDraft$subscriptionContractUpdate$draft) then,
  ) = _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$draft;

  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$draft;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$draft<TRes>
    implements
        CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<TRes> {
  _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$createDraft$subscriptionContractUpdate$draft _instance;

  final TRes Function(Mutation$createDraft$subscriptionContractUpdate$draft)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createDraft$subscriptionContractUpdate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$draft<
        TRes>
    implements
        CopyWith$Mutation$createDraft$subscriptionContractUpdate$draft<TRes> {
  _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createDraft$subscriptionContractUpdate$userErrors {
  Mutation$createDraft$subscriptionContractUpdate$userErrors({
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$createDraft$subscriptionContractUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$createDraft$subscriptionContractUpdate$userErrors(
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
            is Mutation$createDraft$subscriptionContractUpdate$userErrors) ||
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

extension UtilityExtension$Mutation$createDraft$subscriptionContractUpdate$userErrors
    on Mutation$createDraft$subscriptionContractUpdate$userErrors {
  CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
          Mutation$createDraft$subscriptionContractUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors(
    Mutation$createDraft$subscriptionContractUpdate$userErrors instance,
    TRes Function(Mutation$createDraft$subscriptionContractUpdate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors;

  factory CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$createDraft$subscriptionContractUpdate$userErrors _instance;

  final TRes Function(
      Mutation$createDraft$subscriptionContractUpdate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createDraft$subscriptionContractUpdate$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$createDraft$subscriptionContractUpdate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$createDraft$subscriptionContractUpdate$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
