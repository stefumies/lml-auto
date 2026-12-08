import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$changeBillingDate {
  factory Variables$Mutation$changeBillingDate({
    required String contractId,
    required String date,
  }) =>
      Variables$Mutation$changeBillingDate._({
        r'contractId': contractId,
        r'date': date,
      });

  Variables$Mutation$changeBillingDate._(this._$data);

  factory Variables$Mutation$changeBillingDate.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$contractId = data['contractId'];
    result$data['contractId'] = (l$contractId as String);
    final l$date = data['date'];
    result$data['date'] = (l$date as String);
    return Variables$Mutation$changeBillingDate._(result$data);
  }

  Map<String, dynamic> _$data;

  String get contractId => (_$data['contractId'] as String);

  String get date => (_$data['date'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$contractId = contractId;
    result$data['contractId'] = l$contractId;
    final l$date = date;
    result$data['date'] = l$date;
    return result$data;
  }

  CopyWith$Variables$Mutation$changeBillingDate<
          Variables$Mutation$changeBillingDate>
      get copyWith => CopyWith$Variables$Mutation$changeBillingDate(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$changeBillingDate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contractId = contractId;
    final lOther$contractId = other.contractId;
    if (l$contractId != lOther$contractId) {
      return false;
    }
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$contractId = contractId;
    final l$date = date;
    return Object.hashAll([
      l$contractId,
      l$date,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$changeBillingDate<TRes> {
  factory CopyWith$Variables$Mutation$changeBillingDate(
    Variables$Mutation$changeBillingDate instance,
    TRes Function(Variables$Mutation$changeBillingDate) then,
  ) = _CopyWithImpl$Variables$Mutation$changeBillingDate;

  factory CopyWith$Variables$Mutation$changeBillingDate.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$changeBillingDate;

  TRes call({
    String? contractId,
    String? date,
  });
}

class _CopyWithImpl$Variables$Mutation$changeBillingDate<TRes>
    implements CopyWith$Variables$Mutation$changeBillingDate<TRes> {
  _CopyWithImpl$Variables$Mutation$changeBillingDate(
    this._instance,
    this._then,
  );

  final Variables$Mutation$changeBillingDate _instance;

  final TRes Function(Variables$Mutation$changeBillingDate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? contractId = _undefined,
    Object? date = _undefined,
  }) =>
      _then(Variables$Mutation$changeBillingDate._({
        ..._instance._$data,
        if (contractId != _undefined && contractId != null)
          'contractId': (contractId as String),
        if (date != _undefined && date != null) 'date': (date as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$changeBillingDate<TRes>
    implements CopyWith$Variables$Mutation$changeBillingDate<TRes> {
  _CopyWithStubImpl$Variables$Mutation$changeBillingDate(this._res);

  TRes _res;

  call({
    String? contractId,
    String? date,
  }) =>
      _res;
}

class Mutation$changeBillingDate {
  Mutation$changeBillingDate({
    this.subscriptionContractSetNextBillingDate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$changeBillingDate.fromJson(Map<String, dynamic> json) {
    final l$subscriptionContractSetNextBillingDate =
        json['subscriptionContractSetNextBillingDate'];
    final l$$__typename = json['__typename'];
    return Mutation$changeBillingDate(
      subscriptionContractSetNextBillingDate:
          l$subscriptionContractSetNextBillingDate == null
              ? null
              : Mutation$changeBillingDate$subscriptionContractSetNextBillingDate
                  .fromJson((l$subscriptionContractSetNextBillingDate
                      as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$changeBillingDate$subscriptionContractSetNextBillingDate?
      subscriptionContractSetNextBillingDate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionContractSetNextBillingDate =
        subscriptionContractSetNextBillingDate;
    _resultData['subscriptionContractSetNextBillingDate'] =
        l$subscriptionContractSetNextBillingDate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionContractSetNextBillingDate =
        subscriptionContractSetNextBillingDate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionContractSetNextBillingDate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$changeBillingDate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionContractSetNextBillingDate =
        subscriptionContractSetNextBillingDate;
    final lOther$subscriptionContractSetNextBillingDate =
        other.subscriptionContractSetNextBillingDate;
    if (l$subscriptionContractSetNextBillingDate !=
        lOther$subscriptionContractSetNextBillingDate) {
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

extension UtilityExtension$Mutation$changeBillingDate
    on Mutation$changeBillingDate {
  CopyWith$Mutation$changeBillingDate<Mutation$changeBillingDate>
      get copyWith => CopyWith$Mutation$changeBillingDate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$changeBillingDate<TRes> {
  factory CopyWith$Mutation$changeBillingDate(
    Mutation$changeBillingDate instance,
    TRes Function(Mutation$changeBillingDate) then,
  ) = _CopyWithImpl$Mutation$changeBillingDate;

  factory CopyWith$Mutation$changeBillingDate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$changeBillingDate;

  TRes call({
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate?
        subscriptionContractSetNextBillingDate,
    String? $__typename,
  });
  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
      TRes> get subscriptionContractSetNextBillingDate;
}

class _CopyWithImpl$Mutation$changeBillingDate<TRes>
    implements CopyWith$Mutation$changeBillingDate<TRes> {
  _CopyWithImpl$Mutation$changeBillingDate(
    this._instance,
    this._then,
  );

  final Mutation$changeBillingDate _instance;

  final TRes Function(Mutation$changeBillingDate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionContractSetNextBillingDate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$changeBillingDate(
        subscriptionContractSetNextBillingDate:
            subscriptionContractSetNextBillingDate == _undefined
                ? _instance.subscriptionContractSetNextBillingDate
                : (subscriptionContractSetNextBillingDate
                    as Mutation$changeBillingDate$subscriptionContractSetNextBillingDate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
      TRes> get subscriptionContractSetNextBillingDate {
    final local$subscriptionContractSetNextBillingDate =
        _instance.subscriptionContractSetNextBillingDate;
    return local$subscriptionContractSetNextBillingDate == null
        ? CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate
            .stub(_then(_instance))
        : CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
            local$subscriptionContractSetNextBillingDate,
            (e) => call(subscriptionContractSetNextBillingDate: e));
  }
}

class _CopyWithStubImpl$Mutation$changeBillingDate<TRes>
    implements CopyWith$Mutation$changeBillingDate<TRes> {
  _CopyWithStubImpl$Mutation$changeBillingDate(this._res);

  TRes _res;

  call({
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate?
        subscriptionContractSetNextBillingDate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
          TRes>
      get subscriptionContractSetNextBillingDate =>
          CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate
              .stub(_res);
}

const documentNodeMutationchangeBillingDate = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'changeBillingDate'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'contractId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'date')),
        type: NamedTypeNode(
          name: NameNode(value: 'DateTime'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionContractSetNextBillingDate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'contractId'),
            value: VariableNode(name: NameNode(value: 'contractId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'date'),
            value: VariableNode(name: NameNode(value: 'date')),
          ),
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
Mutation$changeBillingDate _parserFn$Mutation$changeBillingDate(
        Map<String, dynamic> data) =>
    Mutation$changeBillingDate.fromJson(data);
typedef OnMutationCompleted$Mutation$changeBillingDate = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation$changeBillingDate?,
);

class Options$Mutation$changeBillingDate
    extends graphql.MutationOptions<Mutation$changeBillingDate> {
  Options$Mutation$changeBillingDate({
    String? operationName,
    required Variables$Mutation$changeBillingDate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$changeBillingDate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$changeBillingDate? onCompleted,
    graphql.OnMutationUpdate<Mutation$changeBillingDate>? update,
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
                        : _parserFn$Mutation$changeBillingDate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationchangeBillingDate,
          parserFn: _parserFn$Mutation$changeBillingDate,
        );

  final OnMutationCompleted$Mutation$changeBillingDate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$changeBillingDate
    extends graphql.WatchQueryOptions<Mutation$changeBillingDate> {
  WatchOptions$Mutation$changeBillingDate({
    String? operationName,
    required Variables$Mutation$changeBillingDate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$changeBillingDate? typedOptimisticResult,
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
          document: documentNodeMutationchangeBillingDate,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$changeBillingDate,
        );
}

extension ClientExtension$Mutation$changeBillingDate on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$changeBillingDate>>
      mutate$changeBillingDate(
              Options$Mutation$changeBillingDate options) async =>
          await this.mutate(options);

  graphql.ObservableQuery<Mutation$changeBillingDate>
      watchMutation$changeBillingDate(
              WatchOptions$Mutation$changeBillingDate options) =>
          this.watchMutation(options);
}

class Mutation$changeBillingDate$HookResult {
  Mutation$changeBillingDate$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$changeBillingDate runMutation;

  final graphql.QueryResult<Mutation$changeBillingDate> result;
}

Mutation$changeBillingDate$HookResult useMutation$changeBillingDate(
    [WidgetOptions$Mutation$changeBillingDate? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$changeBillingDate());
  return Mutation$changeBillingDate$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$changeBillingDate>
    useWatchMutation$changeBillingDate(
            WatchOptions$Mutation$changeBillingDate options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$changeBillingDate
    extends graphql.MutationOptions<Mutation$changeBillingDate> {
  WidgetOptions$Mutation$changeBillingDate({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$changeBillingDate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$changeBillingDate? onCompleted,
    graphql.OnMutationUpdate<Mutation$changeBillingDate>? update,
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
                        : _parserFn$Mutation$changeBillingDate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationchangeBillingDate,
          parserFn: _parserFn$Mutation$changeBillingDate,
        );

  final OnMutationCompleted$Mutation$changeBillingDate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$changeBillingDate
    = graphql.MultiSourceResult<Mutation$changeBillingDate> Function(
  Variables$Mutation$changeBillingDate, {
  Object? optimisticResult,
  Mutation$changeBillingDate? typedOptimisticResult,
});
typedef Builder$Mutation$changeBillingDate = widgets.Widget Function(
  RunMutation$Mutation$changeBillingDate,
  graphql.QueryResult<Mutation$changeBillingDate>?,
);

class Mutation$changeBillingDate$Widget
    extends graphql_flutter.Mutation<Mutation$changeBillingDate> {
  Mutation$changeBillingDate$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$changeBillingDate? options,
    required Builder$Mutation$changeBillingDate builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$changeBillingDate(),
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

class Mutation$changeBillingDate$subscriptionContractSetNextBillingDate {
  Mutation$changeBillingDate$subscriptionContractSetNextBillingDate({
    this.contract,
    this.$__typename = 'SubscriptionContractSetNextBillingDatePayload',
  });

  factory Mutation$changeBillingDate$subscriptionContractSetNextBillingDate.fromJson(
      Map<String, dynamic> json) {
    final l$contract = json['contract'];
    final l$$__typename = json['__typename'];
    return Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
      contract: l$contract == null
          ? null
          : Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
              .fromJson((l$contract as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract?
      contract;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$contract = contract;
    _resultData['contract'] = l$contract?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$contract = contract;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$contract,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$changeBillingDate$subscriptionContractSetNextBillingDate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$contract = contract;
    final lOther$contract = other.contract;
    if (l$contract != lOther$contract) {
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

extension UtilityExtension$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate
    on Mutation$changeBillingDate$subscriptionContractSetNextBillingDate {
  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
          Mutation$changeBillingDate$subscriptionContractSetNextBillingDate>
      get copyWith =>
          CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
    TRes> {
  factory CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate instance,
    TRes Function(
            Mutation$changeBillingDate$subscriptionContractSetNextBillingDate)
        then,
  ) = _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate;

  factory CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate;

  TRes call({
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract?
        contract,
    String? $__typename,
  });
  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
      TRes> get contract;
}

class _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
        TRes>
    implements
        CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
            TRes> {
  _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
    this._instance,
    this._then,
  );

  final Mutation$changeBillingDate$subscriptionContractSetNextBillingDate
      _instance;

  final TRes Function(
      Mutation$changeBillingDate$subscriptionContractSetNextBillingDate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? contract = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
        contract: contract == _undefined
            ? _instance.contract
            : (contract
                as Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
      TRes> get contract {
    final local$contract = _instance.contract;
    return local$contract == null
        ? CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
            .stub(_then(_instance))
        : CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
            local$contract, (e) => call(contract: e));
  }
}

class _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
        TRes>
    implements
        CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate<
            TRes> {
  _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate(
      this._res);

  TRes _res;

  call({
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract?
        contract,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
          TRes>
      get contract =>
          CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
              .stub(_res);
}

class Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract {
  Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract({
    required this.id,
    this.nextBillingDate,
    this.$__typename = 'SubscriptionContract',
  });

  factory Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$nextBillingDate = json['nextBillingDate'];
    final l$$__typename = json['__typename'];
    return Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
      id: (l$id as String),
      nextBillingDate: (l$nextBillingDate as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? nextBillingDate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$nextBillingDate = nextBillingDate;
    _resultData['nextBillingDate'] = l$nextBillingDate;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$nextBillingDate = nextBillingDate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$nextBillingDate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract) ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
    on Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract {
  CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
          Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract>
      get copyWith =>
          CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
    TRes> {
  factory CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
    Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
        instance,
    TRes Function(
            Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract)
        then,
  ) = _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract;

  factory CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract;

  TRes call({
    String? id,
    String? nextBillingDate,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
        TRes>
    implements
        CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
            TRes> {
  _CopyWithImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
    this._instance,
    this._then,
  );

  final Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract
      _instance;

  final TRes Function(
          Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? nextBillingDate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        nextBillingDate: nextBillingDate == _undefined
            ? _instance.nextBillingDate
            : (nextBillingDate as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
        TRes>
    implements
        CopyWith$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract<
            TRes> {
  _CopyWithStubImpl$Mutation$changeBillingDate$subscriptionContractSetNextBillingDate$contract(
      this._res);

  TRes _res;

  call({
    String? id,
    String? nextBillingDate,
    String? $__typename,
  }) =>
      _res;
}
