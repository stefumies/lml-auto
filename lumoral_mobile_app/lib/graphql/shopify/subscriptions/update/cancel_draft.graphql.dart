import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$cancelDraft {
  factory Variables$Mutation$cancelDraft({required String draftId}) =>
      Variables$Mutation$cancelDraft._({
        r'draftId': draftId,
      });

  Variables$Mutation$cancelDraft._(this._$data);

  factory Variables$Mutation$cancelDraft.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    return Variables$Mutation$cancelDraft._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    return result$data;
  }

  CopyWith$Variables$Mutation$cancelDraft<Variables$Mutation$cancelDraft>
      get copyWith => CopyWith$Variables$Mutation$cancelDraft(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$cancelDraft) ||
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

abstract class CopyWith$Variables$Mutation$cancelDraft<TRes> {
  factory CopyWith$Variables$Mutation$cancelDraft(
    Variables$Mutation$cancelDraft instance,
    TRes Function(Variables$Mutation$cancelDraft) then,
  ) = _CopyWithImpl$Variables$Mutation$cancelDraft;

  factory CopyWith$Variables$Mutation$cancelDraft.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$cancelDraft;

  TRes call({String? draftId});
}

class _CopyWithImpl$Variables$Mutation$cancelDraft<TRes>
    implements CopyWith$Variables$Mutation$cancelDraft<TRes> {
  _CopyWithImpl$Variables$Mutation$cancelDraft(
    this._instance,
    this._then,
  );

  final Variables$Mutation$cancelDraft _instance;

  final TRes Function(Variables$Mutation$cancelDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? draftId = _undefined}) =>
      _then(Variables$Mutation$cancelDraft._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$cancelDraft<TRes>
    implements CopyWith$Variables$Mutation$cancelDraft<TRes> {
  _CopyWithStubImpl$Variables$Mutation$cancelDraft(this._res);

  TRes _res;

  call({String? draftId}) => _res;
}

class Mutation$cancelDraft {
  Mutation$cancelDraft({
    this.subscriptionDraftUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$cancelDraft.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftUpdate = json['subscriptionDraftUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$cancelDraft(
      subscriptionDraftUpdate: l$subscriptionDraftUpdate == null
          ? null
          : Mutation$cancelDraft$subscriptionDraftUpdate.fromJson(
              (l$subscriptionDraftUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$cancelDraft$subscriptionDraftUpdate? subscriptionDraftUpdate;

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
    if (!(other is Mutation$cancelDraft) || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$cancelDraft on Mutation$cancelDraft {
  CopyWith$Mutation$cancelDraft<Mutation$cancelDraft> get copyWith =>
      CopyWith$Mutation$cancelDraft(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$cancelDraft<TRes> {
  factory CopyWith$Mutation$cancelDraft(
    Mutation$cancelDraft instance,
    TRes Function(Mutation$cancelDraft) then,
  ) = _CopyWithImpl$Mutation$cancelDraft;

  factory CopyWith$Mutation$cancelDraft.stub(TRes res) =
      _CopyWithStubImpl$Mutation$cancelDraft;

  TRes call({
    Mutation$cancelDraft$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate;
}

class _CopyWithImpl$Mutation$cancelDraft<TRes>
    implements CopyWith$Mutation$cancelDraft<TRes> {
  _CopyWithImpl$Mutation$cancelDraft(
    this._instance,
    this._then,
  );

  final Mutation$cancelDraft _instance;

  final TRes Function(Mutation$cancelDraft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$cancelDraft(
        subscriptionDraftUpdate: subscriptionDraftUpdate == _undefined
            ? _instance.subscriptionDraftUpdate
            : (subscriptionDraftUpdate
                as Mutation$cancelDraft$subscriptionDraftUpdate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate {
    final local$subscriptionDraftUpdate = _instance.subscriptionDraftUpdate;
    return local$subscriptionDraftUpdate == null
        ? CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate.stub(
            _then(_instance))
        : CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate(
            local$subscriptionDraftUpdate,
            (e) => call(subscriptionDraftUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$cancelDraft<TRes>
    implements CopyWith$Mutation$cancelDraft<TRes> {
  _CopyWithStubImpl$Mutation$cancelDraft(this._res);

  TRes _res;

  call({
    Mutation$cancelDraft$subscriptionDraftUpdate? subscriptionDraftUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes>
      get subscriptionDraftUpdate =>
          CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate.stub(_res);
}

const documentNodeMutationcancelDraft = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'cancelDraft'),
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
                value: EnumValueNode(name: NameNode(value: 'CANCELLED')),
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
Mutation$cancelDraft _parserFn$Mutation$cancelDraft(
        Map<String, dynamic> data) =>
    Mutation$cancelDraft.fromJson(data);
typedef OnMutationCompleted$Mutation$cancelDraft = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$cancelDraft?,
);

class Options$Mutation$cancelDraft
    extends graphql.MutationOptions<Mutation$cancelDraft> {
  Options$Mutation$cancelDraft({
    String? operationName,
    required Variables$Mutation$cancelDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$cancelDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$cancelDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$cancelDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$cancelDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcancelDraft,
          parserFn: _parserFn$Mutation$cancelDraft,
        );

  final OnMutationCompleted$Mutation$cancelDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$cancelDraft
    extends graphql.WatchQueryOptions<Mutation$cancelDraft> {
  WatchOptions$Mutation$cancelDraft({
    String? operationName,
    required Variables$Mutation$cancelDraft variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$cancelDraft? typedOptimisticResult,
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
          document: documentNodeMutationcancelDraft,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$cancelDraft,
        );
}

extension ClientExtension$Mutation$cancelDraft on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$cancelDraft>> mutate$cancelDraft(
          Options$Mutation$cancelDraft options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$cancelDraft> watchMutation$cancelDraft(
          WatchOptions$Mutation$cancelDraft options) =>
      this.watchMutation(options);
}

class Mutation$cancelDraft$HookResult {
  Mutation$cancelDraft$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$cancelDraft runMutation;

  final graphql.QueryResult<Mutation$cancelDraft> result;
}

Mutation$cancelDraft$HookResult useMutation$cancelDraft(
    [WidgetOptions$Mutation$cancelDraft? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$cancelDraft());
  return Mutation$cancelDraft$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$cancelDraft> useWatchMutation$cancelDraft(
        WatchOptions$Mutation$cancelDraft options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$cancelDraft
    extends graphql.MutationOptions<Mutation$cancelDraft> {
  WidgetOptions$Mutation$cancelDraft({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$cancelDraft? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$cancelDraft? onCompleted,
    graphql.OnMutationUpdate<Mutation$cancelDraft>? update,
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
                    data == null ? null : _parserFn$Mutation$cancelDraft(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcancelDraft,
          parserFn: _parserFn$Mutation$cancelDraft,
        );

  final OnMutationCompleted$Mutation$cancelDraft? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$cancelDraft
    = graphql.MultiSourceResult<Mutation$cancelDraft> Function(
  Variables$Mutation$cancelDraft, {
  Object? optimisticResult,
  Mutation$cancelDraft? typedOptimisticResult,
});
typedef Builder$Mutation$cancelDraft = widgets.Widget Function(
  RunMutation$Mutation$cancelDraft,
  graphql.QueryResult<Mutation$cancelDraft>?,
);

class Mutation$cancelDraft$Widget
    extends graphql_flutter.Mutation<Mutation$cancelDraft> {
  Mutation$cancelDraft$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$cancelDraft? options,
    required Builder$Mutation$cancelDraft builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$cancelDraft(),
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

class Mutation$cancelDraft$subscriptionDraftUpdate {
  Mutation$cancelDraft$subscriptionDraftUpdate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftUpdatePayload',
  });

  factory Mutation$cancelDraft$subscriptionDraftUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$cancelDraft$subscriptionDraftUpdate(
      draft: l$draft == null
          ? null
          : Mutation$cancelDraft$subscriptionDraftUpdate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$cancelDraft$subscriptionDraftUpdate$userErrors.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$cancelDraft$subscriptionDraftUpdate$draft? draft;

  final List<Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>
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
    if (!(other is Mutation$cancelDraft$subscriptionDraftUpdate) ||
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

extension UtilityExtension$Mutation$cancelDraft$subscriptionDraftUpdate
    on Mutation$cancelDraft$subscriptionDraftUpdate {
  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<
          Mutation$cancelDraft$subscriptionDraftUpdate>
      get copyWith => CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes> {
  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate(
    Mutation$cancelDraft$subscriptionDraftUpdate instance,
    TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate) then,
  ) = _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate;

  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate;

  TRes call({
    Mutation$cancelDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>? userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes> get draft;
  TRes userErrors(
      Iterable<Mutation$cancelDraft$subscriptionDraftUpdate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
                      Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate(
    this._instance,
    this._then,
  );

  final Mutation$cancelDraft$subscriptionDraftUpdate _instance;

  final TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$cancelDraft$subscriptionDraftUpdate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft as Mutation$cancelDraft$subscriptionDraftUpdate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes> get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft.stub(
            _then(_instance))
        : CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$cancelDraft$subscriptionDraftUpdate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
                          Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate<TRes>
    implements CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate<TRes> {
  _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate(this._res);

  TRes _res;

  call({
    Mutation$cancelDraft$subscriptionDraftUpdate$draft? draft,
    List<Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>? userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes> get draft =>
      CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft.stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$cancelDraft$subscriptionDraftUpdate$draft {
  Mutation$cancelDraft$subscriptionDraftUpdate$draft({
    required this.id,
    this.status,
    this.nextBillingDate,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$cancelDraft$subscriptionDraftUpdate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$status = json['status'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$$__typename = json['__typename'];
    return Mutation$cancelDraft$subscriptionDraftUpdate$draft(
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
    if (!(other is Mutation$cancelDraft$subscriptionDraftUpdate$draft) ||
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

extension UtilityExtension$Mutation$cancelDraft$subscriptionDraftUpdate$draft
    on Mutation$cancelDraft$subscriptionDraftUpdate$draft {
  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<
          Mutation$cancelDraft$subscriptionDraftUpdate$draft>
      get copyWith =>
          CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<
    TRes> {
  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft(
    Mutation$cancelDraft$subscriptionDraftUpdate$draft instance,
    TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate$draft) then,
  ) = _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft;

  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft;

  TRes call({
    String? id,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? nextBillingDate,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes>
    implements
        CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft(
    this._instance,
    this._then,
  );

  final Mutation$cancelDraft$subscriptionDraftUpdate$draft _instance;

  final TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate$draft) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? status = _undefined,
    Object? nextBillingDate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$cancelDraft$subscriptionDraftUpdate$draft(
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

class _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes>
    implements
        CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$draft<TRes> {
  _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$draft(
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

class Mutation$cancelDraft$subscriptionDraftUpdate$userErrors {
  Mutation$cancelDraft$subscriptionDraftUpdate$userErrors({
    this.code,
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$cancelDraft$subscriptionDraftUpdate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$code = json['code'];
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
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
    if (!(other is Mutation$cancelDraft$subscriptionDraftUpdate$userErrors) ||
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

extension UtilityExtension$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors
    on Mutation$cancelDraft$subscriptionDraftUpdate$userErrors {
  CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
          Mutation$cancelDraft$subscriptionDraftUpdate$userErrors>
      get copyWith =>
          CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
    TRes> {
  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
    Mutation$cancelDraft$subscriptionDraftUpdate$userErrors instance,
    TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate$userErrors) then,
  ) = _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors;

  factory CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors;

  TRes call({
    Enum$SubscriptionDraftErrorCode? code,
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<TRes> {
  _CopyWithImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$cancelDraft$subscriptionDraftUpdate$userErrors _instance;

  final TRes Function(Mutation$cancelDraft$subscriptionDraftUpdate$userErrors)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? code = _undefined,
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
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

class _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors<TRes> {
  _CopyWithStubImpl$Mutation$cancelDraft$subscriptionDraftUpdate$userErrors(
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
