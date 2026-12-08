import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$commitContract {
  factory Variables$Mutation$commitContract({required String draftId}) =>
      Variables$Mutation$commitContract._({
        r'draftId': draftId,
      });

  Variables$Mutation$commitContract._(this._$data);

  factory Variables$Mutation$commitContract.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$draftId = data['draftId'];
    result$data['draftId'] = (l$draftId as String);
    return Variables$Mutation$commitContract._(result$data);
  }

  Map<String, dynamic> _$data;

  String get draftId => (_$data['draftId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$draftId = draftId;
    result$data['draftId'] = l$draftId;
    return result$data;
  }

  CopyWith$Variables$Mutation$commitContract<Variables$Mutation$commitContract>
      get copyWith => CopyWith$Variables$Mutation$commitContract(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$commitContract) ||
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

abstract class CopyWith$Variables$Mutation$commitContract<TRes> {
  factory CopyWith$Variables$Mutation$commitContract(
    Variables$Mutation$commitContract instance,
    TRes Function(Variables$Mutation$commitContract) then,
  ) = _CopyWithImpl$Variables$Mutation$commitContract;

  factory CopyWith$Variables$Mutation$commitContract.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$commitContract;

  TRes call({String? draftId});
}

class _CopyWithImpl$Variables$Mutation$commitContract<TRes>
    implements CopyWith$Variables$Mutation$commitContract<TRes> {
  _CopyWithImpl$Variables$Mutation$commitContract(
    this._instance,
    this._then,
  );

  final Variables$Mutation$commitContract _instance;

  final TRes Function(Variables$Mutation$commitContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? draftId = _undefined}) =>
      _then(Variables$Mutation$commitContract._({
        ..._instance._$data,
        if (draftId != _undefined && draftId != null)
          'draftId': (draftId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$commitContract<TRes>
    implements CopyWith$Variables$Mutation$commitContract<TRes> {
  _CopyWithStubImpl$Variables$Mutation$commitContract(this._res);

  TRes _res;

  call({String? draftId}) => _res;
}

class Mutation$commitContract {
  Mutation$commitContract({
    this.subscriptionDraftCommit,
    this.$__typename = 'Mutation',
  });

  factory Mutation$commitContract.fromJson(Map<String, dynamic> json) {
    final l$subscriptionDraftCommit = json['subscriptionDraftCommit'];
    final l$$__typename = json['__typename'];
    return Mutation$commitContract(
      subscriptionDraftCommit: l$subscriptionDraftCommit == null
          ? null
          : Mutation$commitContract$subscriptionDraftCommit.fromJson(
              (l$subscriptionDraftCommit as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$commitContract$subscriptionDraftCommit?
      subscriptionDraftCommit;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionDraftCommit = subscriptionDraftCommit;
    _resultData['subscriptionDraftCommit'] =
        l$subscriptionDraftCommit?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionDraftCommit = subscriptionDraftCommit;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionDraftCommit,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$commitContract) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionDraftCommit = subscriptionDraftCommit;
    final lOther$subscriptionDraftCommit = other.subscriptionDraftCommit;
    if (l$subscriptionDraftCommit != lOther$subscriptionDraftCommit) {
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

extension UtilityExtension$Mutation$commitContract on Mutation$commitContract {
  CopyWith$Mutation$commitContract<Mutation$commitContract> get copyWith =>
      CopyWith$Mutation$commitContract(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$commitContract<TRes> {
  factory CopyWith$Mutation$commitContract(
    Mutation$commitContract instance,
    TRes Function(Mutation$commitContract) then,
  ) = _CopyWithImpl$Mutation$commitContract;

  factory CopyWith$Mutation$commitContract.stub(TRes res) =
      _CopyWithStubImpl$Mutation$commitContract;

  TRes call({
    Mutation$commitContract$subscriptionDraftCommit? subscriptionDraftCommit,
    String? $__typename,
  });
  CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes>
      get subscriptionDraftCommit;
}

class _CopyWithImpl$Mutation$commitContract<TRes>
    implements CopyWith$Mutation$commitContract<TRes> {
  _CopyWithImpl$Mutation$commitContract(
    this._instance,
    this._then,
  );

  final Mutation$commitContract _instance;

  final TRes Function(Mutation$commitContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionDraftCommit = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$commitContract(
        subscriptionDraftCommit: subscriptionDraftCommit == _undefined
            ? _instance.subscriptionDraftCommit
            : (subscriptionDraftCommit
                as Mutation$commitContract$subscriptionDraftCommit?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes>
      get subscriptionDraftCommit {
    final local$subscriptionDraftCommit = _instance.subscriptionDraftCommit;
    return local$subscriptionDraftCommit == null
        ? CopyWith$Mutation$commitContract$subscriptionDraftCommit.stub(
            _then(_instance))
        : CopyWith$Mutation$commitContract$subscriptionDraftCommit(
            local$subscriptionDraftCommit,
            (e) => call(subscriptionDraftCommit: e));
  }
}

class _CopyWithStubImpl$Mutation$commitContract<TRes>
    implements CopyWith$Mutation$commitContract<TRes> {
  _CopyWithStubImpl$Mutation$commitContract(this._res);

  TRes _res;

  call({
    Mutation$commitContract$subscriptionDraftCommit? subscriptionDraftCommit,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes>
      get subscriptionDraftCommit =>
          CopyWith$Mutation$commitContract$subscriptionDraftCommit.stub(_res);
}

const documentNodeMutationcommitContract = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'commitContract'),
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
        name: NameNode(value: 'subscriptionDraftCommit'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'draftId'),
            value: VariableNode(name: NameNode(value: 'draftId')),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'contract'),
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
Mutation$commitContract _parserFn$Mutation$commitContract(
        Map<String, dynamic> data) =>
    Mutation$commitContract.fromJson(data);
typedef OnMutationCompleted$Mutation$commitContract = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$commitContract?,
);

class Options$Mutation$commitContract
    extends graphql.MutationOptions<Mutation$commitContract> {
  Options$Mutation$commitContract({
    String? operationName,
    required Variables$Mutation$commitContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$commitContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$commitContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$commitContract>? update,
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
                        : _parserFn$Mutation$commitContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcommitContract,
          parserFn: _parserFn$Mutation$commitContract,
        );

  final OnMutationCompleted$Mutation$commitContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$commitContract
    extends graphql.WatchQueryOptions<Mutation$commitContract> {
  WatchOptions$Mutation$commitContract({
    String? operationName,
    required Variables$Mutation$commitContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$commitContract? typedOptimisticResult,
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
          document: documentNodeMutationcommitContract,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$commitContract,
        );
}

extension ClientExtension$Mutation$commitContract on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$commitContract>> mutate$commitContract(
          Options$Mutation$commitContract options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$commitContract> watchMutation$commitContract(
          WatchOptions$Mutation$commitContract options) =>
      this.watchMutation(options);
}

class Mutation$commitContract$HookResult {
  Mutation$commitContract$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$commitContract runMutation;

  final graphql.QueryResult<Mutation$commitContract> result;
}

Mutation$commitContract$HookResult useMutation$commitContract(
    [WidgetOptions$Mutation$commitContract? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$commitContract());
  return Mutation$commitContract$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$commitContract>
    useWatchMutation$commitContract(
            WatchOptions$Mutation$commitContract options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$commitContract
    extends graphql.MutationOptions<Mutation$commitContract> {
  WidgetOptions$Mutation$commitContract({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$commitContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$commitContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$commitContract>? update,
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
                        : _parserFn$Mutation$commitContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcommitContract,
          parserFn: _parserFn$Mutation$commitContract,
        );

  final OnMutationCompleted$Mutation$commitContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$commitContract
    = graphql.MultiSourceResult<Mutation$commitContract> Function(
  Variables$Mutation$commitContract, {
  Object? optimisticResult,
  Mutation$commitContract? typedOptimisticResult,
});
typedef Builder$Mutation$commitContract = widgets.Widget Function(
  RunMutation$Mutation$commitContract,
  graphql.QueryResult<Mutation$commitContract>?,
);

class Mutation$commitContract$Widget
    extends graphql_flutter.Mutation<Mutation$commitContract> {
  Mutation$commitContract$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$commitContract? options,
    required Builder$Mutation$commitContract builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$commitContract(),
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

class Mutation$commitContract$subscriptionDraftCommit {
  Mutation$commitContract$subscriptionDraftCommit({
    this.contract,
    required this.userErrors,
    this.$__typename = 'SubscriptionDraftCommitPayload',
  });

  factory Mutation$commitContract$subscriptionDraftCommit.fromJson(
      Map<String, dynamic> json) {
    final l$contract = json['contract'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$commitContract$subscriptionDraftCommit(
      contract: l$contract == null
          ? null
          : Mutation$commitContract$subscriptionDraftCommit$contract.fromJson(
              (l$contract as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) => Mutation$commitContract$subscriptionDraftCommit$userErrors
              .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$commitContract$subscriptionDraftCommit$contract? contract;

  final List<Mutation$commitContract$subscriptionDraftCommit$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contract = contract;
    _resultData['contract'] = l$contract?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contract = contract;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$contract,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$commitContract$subscriptionDraftCommit) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contract = contract;
    final lOther$contract = other.contract;
    if (l$contract != lOther$contract) {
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

extension UtilityExtension$Mutation$commitContract$subscriptionDraftCommit
    on Mutation$commitContract$subscriptionDraftCommit {
  CopyWith$Mutation$commitContract$subscriptionDraftCommit<
          Mutation$commitContract$subscriptionDraftCommit>
      get copyWith => CopyWith$Mutation$commitContract$subscriptionDraftCommit(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes> {
  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit(
    Mutation$commitContract$subscriptionDraftCommit instance,
    TRes Function(Mutation$commitContract$subscriptionDraftCommit) then,
  ) = _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit;

  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit;

  TRes call({
    Mutation$commitContract$subscriptionDraftCommit$contract? contract,
    List<Mutation$commitContract$subscriptionDraftCommit$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<TRes>
      get contract;
  TRes userErrors(
      Iterable<Mutation$commitContract$subscriptionDraftCommit$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
                      Mutation$commitContract$subscriptionDraftCommit$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit<TRes>
    implements CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes> {
  _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit(
    this._instance,
    this._then,
  );

  final Mutation$commitContract$subscriptionDraftCommit _instance;

  final TRes Function(Mutation$commitContract$subscriptionDraftCommit) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? contract = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$commitContract$subscriptionDraftCommit(
        contract: contract == _undefined
            ? _instance.contract
            : (contract
                as Mutation$commitContract$subscriptionDraftCommit$contract?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$commitContract$subscriptionDraftCommit$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<TRes>
      get contract {
    final local$contract = _instance.contract;
    return local$contract == null
        ? CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract
            .stub(_then(_instance))
        : CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract(
            local$contract, (e) => call(contract: e));
  }

  TRes userErrors(
          Iterable<Mutation$commitContract$subscriptionDraftCommit$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
                          Mutation$commitContract$subscriptionDraftCommit$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit<TRes>
    implements CopyWith$Mutation$commitContract$subscriptionDraftCommit<TRes> {
  _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit(this._res);

  TRes _res;

  call({
    Mutation$commitContract$subscriptionDraftCommit$contract? contract,
    List<Mutation$commitContract$subscriptionDraftCommit$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<TRes>
      get contract =>
          CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$commitContract$subscriptionDraftCommit$contract {
  Mutation$commitContract$subscriptionDraftCommit$contract({
    required this.id,
    this.$__typename = 'SubscriptionContract',
  });

  factory Mutation$commitContract$subscriptionDraftCommit$contract.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$commitContract$subscriptionDraftCommit$contract(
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
    if (!(other is Mutation$commitContract$subscriptionDraftCommit$contract) ||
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

extension UtilityExtension$Mutation$commitContract$subscriptionDraftCommit$contract
    on Mutation$commitContract$subscriptionDraftCommit$contract {
  CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<
          Mutation$commitContract$subscriptionDraftCommit$contract>
      get copyWith =>
          CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<
    TRes> {
  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract(
    Mutation$commitContract$subscriptionDraftCommit$contract instance,
    TRes Function(Mutation$commitContract$subscriptionDraftCommit$contract)
        then,
  ) = _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$contract;

  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$contract;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$contract<
        TRes>
    implements
        CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<
            TRes> {
  _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$contract(
    this._instance,
    this._then,
  );

  final Mutation$commitContract$subscriptionDraftCommit$contract _instance;

  final TRes Function(Mutation$commitContract$subscriptionDraftCommit$contract)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$commitContract$subscriptionDraftCommit$contract(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$contract<
        TRes>
    implements
        CopyWith$Mutation$commitContract$subscriptionDraftCommit$contract<
            TRes> {
  _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$contract(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$commitContract$subscriptionDraftCommit$userErrors {
  Mutation$commitContract$subscriptionDraftCommit$userErrors({
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$commitContract$subscriptionDraftCommit$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$commitContract$subscriptionDraftCommit$userErrors(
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
            is Mutation$commitContract$subscriptionDraftCommit$userErrors) ||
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

extension UtilityExtension$Mutation$commitContract$subscriptionDraftCommit$userErrors
    on Mutation$commitContract$subscriptionDraftCommit$userErrors {
  CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
          Mutation$commitContract$subscriptionDraftCommit$userErrors>
      get copyWith =>
          CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
    TRes> {
  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors(
    Mutation$commitContract$subscriptionDraftCommit$userErrors instance,
    TRes Function(Mutation$commitContract$subscriptionDraftCommit$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors;

  factory CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors<
        TRes>
    implements
        CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$commitContract$subscriptionDraftCommit$userErrors _instance;

  final TRes Function(
      Mutation$commitContract$subscriptionDraftCommit$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$commitContract$subscriptionDraftCommit$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors<
        TRes>
    implements
        CopyWith$Mutation$commitContract$subscriptionDraftCommit$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$commitContract$subscriptionDraftCommit$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
