import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$pauseDraft {
  factory Variables$Mutation$pauseDraft({required String draftId}) =>
      Variables$Mutation$pauseDraft._({
        r'draftId': draftId,
      });

  Variables$Mutation$pauseDraft._(this._$data);

  factory Variables$Mutation$pauseDraft.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    return Variables$Mutation$pauseDraft._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    return result$data;
  }

  CopyWith$Variables$Mutation$pauseDraft<Variables$Mutation$pauseDraft>
      get copyWith => CopyWith$Variables$Mutation$pauseDraft(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$pauseDraft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draftId = draftId;
    final lOther$draftId = other.draftId;
    if (l$draftId != lOther$draftId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$draftId = draftId;
    return Object.hashAll([l$draftId]);
  }
}

abstract class CopyWith$Variables$Mutation$pauseDraft<TRes> {
  factory CopyWith$Variables$Mutation$pauseDraft(
    Variables$Mutation$pauseDraft instance,
    TRes Function(Variables$Mutation$pauseDraft) then,
  ) = _CopyWithImpl$Variables$Mutation$pauseDraft;

  factory CopyWith$Variables$Mutation$pauseDraft.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$pauseDraft;

  TRes call({String? draftId});
}

class _CopyWithImpl$Variables$Mutation$pauseDraft<TRes>
    implements CopyWith$Variables$Mutation$pauseDraft<TRes> {
  _CopyWithImpl$Variables$Mutation$pauseDraft(
    this._instance,
    this._then,
  );

  final Variables$Mutation$pauseDraft _instance;

  final TRes Function(Variables$Mutation$pauseDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? draftId = _undefined}) =>
      _then(Variables$Mutation$pauseDraft._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$pauseDraft<TRes>
    implements CopyWith$Variables$Mutation$pauseDraft<TRes> {
  _CopyWithStubImpl$Variables$Mutation$pauseDraft(this._res);

  TRes _res;

  call({String? draftId}) => _res;
}

class Mutation$pauseDraft {
  Mutation$pauseDraft({
    this.subscriptionDraftUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$pauseDraft.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftUpdate = json['subscriptionDraftUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$pauseDraft(
      subscriptionDraftUpdate: l$subscriptionDraftUpdate == null
          ? null
          : Mutation$pauseDraft$subscriptionDraftUpdate.fromJson(
              (l$subscriptionDraftUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$pauseDraft$subscriptionDraftUpdate? subscriptionDraftUpdate;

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
    if (!(other is Mutation$pauseDraft) || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$pauseDraft on Mutation$pauseDraft {
  CopyWith$Mutation$pauseDraft<Mutation$pauseDraft> get copyWith =>
      CopyWith$Mutation$pauseDraft(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$pauseDraft<TRes> {
  factory CopyWith$Mutation$pauseDraft(
    Mutation$pauseDraft instance,
    TRes Function(Mutation$pauseDraft) then,
  ) = _CopyWithImpl$Mutation$pauseDraft;

  factory CopyWith$Mutation$pauseDraft.stub(TRes res) =
      _CopyWithStubImpl$Mutation$pauseDraft;

  TRes call({
    Mutation$pauseDraft$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate;
}

class _CopyWithImpl$Mutation$pauseDraft<TRes>
    implements CopyWith$Mutation$pauseDraft<TRes> {
  _CopyWithImpl$Mutation$pauseDraft(
    this._instance,
    this._then,
  );

  final Mutation$pauseDraft _instance;

  final TRes Function(Mutation$pauseDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$pauseDraft(
        subscriptionDraftUpdate: subscriptionDraftUpdate == _undefined
            ? _instance.subscriptionDraftUpdate
            : (subscriptionDraftUpdate
                as Mutation$pauseDraft$subscriptionDraftUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate {
    final local$subscriptionDraftUpdate = _instance.subscriptionDraftUpdate;
    return local$subscriptionDraftUpdate == null
        ? CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate(
            local$subscriptionDraftUpdate,
            (e) => call(subscriptionDraftUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$pauseDraft<TRes>
    implements CopyWith$Mutation$pauseDraft<TRes> {
  _CopyWithStubImpl$Mutation$pauseDraft(this._res);

  TRes _res;

  call({
    Mutation$pauseDraft$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate =>
          CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate.stub(_res);
}

const documentNodeMutationpauseDraft = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'pauseDraft'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'draftId')),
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
                name: NameNode(value: 'status'),
                value: EnumValueNode(name: NameNode(value: 'PAUSED')),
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
                name: NameNode(value: 'status'),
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
Mutation$pauseDraft _parserFn$Mutation$pauseDraft(Map<String, dynamic> data) =>
    Mutation$pauseDraft.fromJson(data);
typedef OnMutationCompleted$Mutation$pauseDraft = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$pauseDraft?,
);

class Options$Mutation$pauseDraft
    extends graphql.MutationOptions<Mutation$pauseDraft> {
  Options$Mutation$pauseDraft({
    String? operationName,
    required Variables$Mutation$pauseDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$pauseDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$pauseDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$pauseDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$pauseDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationpauseDraft,
          parserFn: _parserFn$Mutation$pauseDraft,
        );

  final OnMutationCompleted$Mutation$pauseDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$pauseDraft
    extends graphql.WatchQueryOptions<Mutation$pauseDraft> {
  WatchOptions$Mutation$pauseDraft({
    String? operationName,
    required Variables$Mutation$pauseDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$pauseDraft? typedOptimisticResult,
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
          document: documentNodeMutationpauseDraft,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$pauseDraft,
        );
}

extension ClientExtension$Mutation$pauseDraft on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$pauseDraft>> mutate$pauseDraft(
          Options$Mutation$pauseDraft options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$pauseDraft> watchMutation$pauseDraft(
          WatchOptions$Mutation$pauseDraft options) =>
      this.watchMutation(options);
}

class Mutation$pauseDraft$HookResult {
  Mutation$pauseDraft$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$pauseDraft runMutation;

  final graphql.QueryResult<Mutation$pauseDraft> result;
}

Mutation$pauseDraft$HookResult useMutation$pauseDraft(
    [WidgetOptions$Mutation$pauseDraft? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$pauseDraft());
  return Mutation$pauseDraft$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$pauseDraft> useWatchMutation$pauseDraft(
        WatchOptions$Mutation$pauseDraft options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$pauseDraft
    extends graphql.MutationOptions<Mutation$pauseDraft> {
  WidgetOptions$Mutation$pauseDraft({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$pauseDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$pauseDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$pauseDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$pauseDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationpauseDraft,
          parserFn: _parserFn$Mutation$pauseDraft,
        );

  final OnMutationCompleted$Mutation$pauseDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$pauseDraft
    = graphql.MultiSourceResult<Mutation$pauseDraft> Function(
  Variables$Mutation$pauseDraft, {
  Object? optimisticResult,
  Mutation$pauseDraft? typedOptimisticResult,
});
typedef Builder$Mutation$pauseDraft = widgets.Widget Function(
  RunMutation$Mutation$pauseDraft,
  graphql.QueryResult<Mutation$pauseDraft>?,
);

class Mutation$pauseDraft$Widget
    extends graphql_flutter.Mutation<Mutation$pauseDraft> {
  Mutation$pauseDraft$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$pauseDraft? options,
    required Builder$Mutation$pauseDraft builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$pauseDraft(),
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

class Mutation$pauseDraft$subscriptionDraftUpdate {
  Mutation$pauseDraft$subscriptionDraftUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftUpdatePayload',
  });

  factory Mutation$pauseDraft$subscriptionDraftUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$pauseDraft$subscriptionDraftUpdate(
      draft: l$draft == null
          ? null
          : Mutation$pauseDraft$subscriptionDraftUpdate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$pauseDraft$subscriptionDraftUpdate$userErrors.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$pauseDraft$subscriptionDraftUpdate$draft? draft;

  final List<Mutation$pauseDraft$subscriptionDraftUpdate$userErrors> userErrors;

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
    if (!(other is Mutation$pauseDraft$subscriptionDraftUpdate) ||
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

extension UtilityExtension$Mutation$pauseDraft$subscriptionDraftUpdate
    on Mutation$pauseDraft$subscriptionDraftUpdate {
  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<
          Mutation$pauseDraft$subscriptionDraftUpdate>
      get copyWith => CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes> {
  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate(
    Mutation$pauseDraft$subscriptionDraftUpdate instance,
    TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate) then,
  ) = _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate;

  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate;

  TRes call({
    Mutation$pauseDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>? userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes> get draft;
  TRes userErrors(
      Iterable<Mutation$pauseDraft$subscriptionDraftUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<
                      Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate(
    this._instance,
    this._then,
  );

  final Mutation$pauseDraft$subscriptionDraftUpdate _instance;

  final TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$pauseDraft$subscriptionDraftUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft as Mutation$pauseDraft$subscriptionDraftUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes> get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft.stub(
            _then(_instance))
        : CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$pauseDraft$subscriptionDraftUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<
                          Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate(this._res);

  TRes _res;

  call({
    Mutation$pauseDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>? userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes> get draft =>
      CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft.stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$pauseDraft$subscriptionDraftUpdate$draft {
  Mutation$pauseDraft$subscriptionDraftUpdate$draft({
    required this.id,
    this.status,
    this.nextBillingDate,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$pauseDraft$subscriptionDraftUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$status = json['status'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$$__typename = json['__typename'];
    return Mutation$pauseDraft$subscriptionDraftUpdate$draft(
      id: (l$id as String),
      status: l$status == null
          ? null
          : fromJson$Enum$SubscriptionContractSubscriptionStatus(
              (l$status as String)),
      nextBillingDate: (l$nextBillingDate as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$SubscriptionContractSubscriptionStatus? status;

  final String? nextBillingDate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$status = status;
    _resultData['status'] = l$status == null
        ? null
        : toJson$Enum$SubscriptionContractSubscriptionStatus(l$status);
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$status = status;
    final l$nextBillingDate = nextBillingDate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$status,
      l$nextBillingDate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$pauseDraft$subscriptionDraftUpdate$draft) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$nextBillingDate = nextBillingDate;
    final lOther$nextBillingDate = other.nextBillingDate;
    if (l$nextBillingDate != lOther$nextBillingDate) {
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

extension UtilityExtension$Mutation$pauseDraft$subscriptionDraftUpdate$draft
    on Mutation$pauseDraft$subscriptionDraftUpdate$draft {
  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<
          Mutation$pauseDraft$subscriptionDraftUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft(
    Mutation$pauseDraft$subscriptionDraftUpdate$draft instance,
    TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate$draft) then,
  ) = _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft;

  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft;

  TRes call({
    String? id,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? nextBillingDate,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes>
    implements
        CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$pauseDraft$subscriptionDraftUpdate$draft _instance;

  final TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate$draft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? status = _undefined,
    Object? nextBillingDate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$pauseDraft$subscriptionDraftUpdate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        status: status == _undefined
            ? _instance.status
            : (status as Enum$SubscriptionContractSubscriptionStatus?),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes>
    implements
        CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? nextBillingDate,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$pauseDraft$subscriptionDraftUpdate$userErrors {
  Mutation$pauseDraft$subscriptionDraftUpdate$userErrors({
    this.code,
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$pauseDraft$subscriptionDraftUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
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
    if (!(other is Mutation$pauseDraft$subscriptionDraftUpdate$userErrors) ||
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

extension UtilityExtension$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors
    on Mutation$pauseDraft$subscriptionDraftUpdate$userErrors {
  CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<
          Mutation$pauseDraft$subscriptionDraftUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
    Mutation$pauseDraft$subscriptionDraftUpdate$userErrors instance,
    TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate$userErrors) then,
  ) = _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors;

  factory CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors;

  TRes call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<TRes>
    implements
        CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<TRes> {
  _CopyWithImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$pauseDraft$subscriptionDraftUpdate$userErrors _instance;

  final TRes Function(Mutation$pauseDraft$subscriptionDraftUpdate$userErrors)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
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

class _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors<TRes> {
  _CopyWithStubImpl$Mutation$pauseDraft$subscriptionDraftUpdate$userErrors(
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
