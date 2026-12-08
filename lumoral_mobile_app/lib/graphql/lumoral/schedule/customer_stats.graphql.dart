import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$Stats {
  factory Variables$Query$Stats({
    required Input$FeedbackStatInput input,
    required Input$SessionWeeklyStatInput sessionsPerWeekInput2,
  }) =>
      Variables$Query$Stats._({
        r'input': input,
        r'sessionsPerWeekInput2': sessionsPerWeekInput2,
      });

  Variables$Query$Stats._(this._$data);

  factory Variables$Query$Stats.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$FeedbackStatInput.fromJson((l$input as Map<String, dynamic>));
    final l$sessionsPerWeekInput2 = data['sessionsPerWeekInput2'];
    result$data['sessionsPerWeekInput2'] =
        Input$SessionWeeklyStatInput.fromJson(
            (l$sessionsPerWeekInput2 as Map<String, dynamic>));
    return Variables$Query$Stats._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FeedbackStatInput get input =>
      (_$data['input'] as Input$FeedbackStatInput);

  Input$SessionWeeklyStatInput get sessionsPerWeekInput2 =>
      (_$data['sessionsPerWeekInput2'] as Input$SessionWeeklyStatInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    final l$sessionsPerWeekInput2 = sessionsPerWeekInput2;
    result$data['sessionsPerWeekInput2'] = l$sessionsPerWeekInput2.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$Stats<Variables$Query$Stats> get copyWith =>
      CopyWith$Variables$Query$Stats(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$Stats) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$sessionsPerWeekInput2 = sessionsPerWeekInput2;
    final lOther$sessionsPerWeekInput2 = other.sessionsPerWeekInput2;
    if (l$sessionsPerWeekInput2 != lOther$sessionsPerWeekInput2) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$sessionsPerWeekInput2 = sessionsPerWeekInput2;
    return Object.hashAll([
      l$input,
      l$sessionsPerWeekInput2,
    ]);
  }
}

abstract class CopyWith$Variables$Query$Stats<TRes> {
  factory CopyWith$Variables$Query$Stats(
    Variables$Query$Stats instance,
    TRes Function(Variables$Query$Stats) then,
  ) = _CopyWithImpl$Variables$Query$Stats;

  factory CopyWith$Variables$Query$Stats.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$Stats;

  TRes call({
    Input$FeedbackStatInput? input,
    Input$SessionWeeklyStatInput? sessionsPerWeekInput2,
  });
}

class _CopyWithImpl$Variables$Query$Stats<TRes>
    implements CopyWith$Variables$Query$Stats<TRes> {
  _CopyWithImpl$Variables$Query$Stats(
    this._instance,
    this._then,
  );

  final Variables$Query$Stats _instance;

  final TRes Function(Variables$Query$Stats) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? input = _undefined,
    Object? sessionsPerWeekInput2 = _undefined,
  }) =>
      _then(Variables$Query$Stats._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$FeedbackStatInput),
        if (sessionsPerWeekInput2 != _undefined &&
            sessionsPerWeekInput2 != null)
          'sessionsPerWeekInput2':
              (sessionsPerWeekInput2 as Input$SessionWeeklyStatInput),
      }));
}

class _CopyWithStubImpl$Variables$Query$Stats<TRes>
    implements CopyWith$Variables$Query$Stats<TRes> {
  _CopyWithStubImpl$Variables$Query$Stats(this._res);

  TRes _res;

  call({
    Input$FeedbackStatInput? input,
    Input$SessionWeeklyStatInput? sessionsPerWeekInput2,
  }) =>
      _res;
}

class Query$Stats {
  Query$Stats({
    required this.customer,
    this.$__typename = 'Query',
  });

  factory Query$Stats.fromJson(Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Query$Stats(
      customer:
          Query$Stats$customer.fromJson((l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Stats$customer customer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customer = customer;
    _resultData['customer'] = l$customer.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customer = customer;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customer,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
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

extension UtilityExtension$Query$Stats on Query$Stats {
  CopyWith$Query$Stats<Query$Stats> get copyWith => CopyWith$Query$Stats(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Stats<TRes> {
  factory CopyWith$Query$Stats(
    Query$Stats instance,
    TRes Function(Query$Stats) then,
  ) = _CopyWithImpl$Query$Stats;

  factory CopyWith$Query$Stats.stub(TRes res) = _CopyWithStubImpl$Query$Stats;

  TRes call({
    Query$Stats$customer? customer,
    String? $__typename,
  });
  CopyWith$Query$Stats$customer<TRes> get customer;
}

class _CopyWithImpl$Query$Stats<TRes> implements CopyWith$Query$Stats<TRes> {
  _CopyWithImpl$Query$Stats(
    this._instance,
    this._then,
  );

  final Query$Stats _instance;

  final TRes Function(Query$Stats) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Query$Stats$customer),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Stats$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Query$Stats$customer(
        local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Query$Stats<TRes>
    implements CopyWith$Query$Stats<TRes> {
  _CopyWithStubImpl$Query$Stats(this._res);

  TRes _res;

  call({
    Query$Stats$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Stats$customer<TRes> get customer =>
      CopyWith$Query$Stats$customer.stub(_res);
}

const documentNodeQueryStats = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'Stats'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'FeedbackStatInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'sessionsPerWeekInput2')),
        type: NamedTypeNode(
          name: NameNode(value: 'SessionWeeklyStatInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customer'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'stats'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'sessionCount'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'last30Days'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'last12Months'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'totalSessions'),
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
                name: NameNode(value: 'sessionStreak'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'weeks'),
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
                name: NameNode(value: 'feedback'),
                alias: null,
                arguments: [
                  ArgumentNode(
                    name: NameNode(value: 'input'),
                    value: VariableNode(name: NameNode(value: 'input')),
                  )
                ],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'tag'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'color'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'feedback'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'response'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'date'),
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
                name: NameNode(value: 'sessionsPerWeek'),
                alias: null,
                arguments: [
                  ArgumentNode(
                    name: NameNode(value: 'input'),
                    value: VariableNode(
                        name: NameNode(value: 'sessionsPerWeekInput2')),
                  )
                ],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'totalSessions'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'week'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'year'),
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
Query$Stats _parserFn$Query$Stats(Map<String, dynamic> data) =>
    Query$Stats.fromJson(data);
typedef OnQueryComplete$Query$Stats = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$Stats?,
);

class Options$Query$Stats extends graphql.QueryOptions<Query$Stats> {
  Options$Query$Stats({
    String? operationName,
    required Variables$Query$Stats variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Stats? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Stats? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn$Query$Stats(data),
                  ),
          onError: onError,
          document: documentNodeQueryStats,
          parserFn: _parserFn$Query$Stats,
        );

  final OnQueryComplete$Query$Stats? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$Stats extends graphql.WatchQueryOptions<Query$Stats> {
  WatchOptions$Query$Stats({
    String? operationName,
    required Variables$Query$Stats variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Stats? typedOptimisticResult,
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
          document: documentNodeQueryStats,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$Stats,
        );
}

class FetchMoreOptions$Query$Stats extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Stats({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$Stats variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryStats,
        );
}

extension ClientExtension$Query$Stats on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Stats>> query$Stats(
          Options$Query$Stats options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$Stats> watchQuery$Stats(
          WatchOptions$Query$Stats options) =>
      this.watchQuery(options);

  void writeQuery$Stats({
    required Query$Stats data,
    required Variables$Query$Stats variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryStats),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Stats? readQuery$Stats({
    required Variables$Query$Stats variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryStats),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Stats.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Stats> useQuery$Stats(
        Options$Query$Stats options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$Stats> useWatchQuery$Stats(
        WatchOptions$Query$Stats options) =>
    graphql_flutter.useWatchQuery(options);

class Query$Stats$Widget extends graphql_flutter.Query<Query$Stats> {
  Query$Stats$Widget({
    widgets.Key? key,
    required Options$Query$Stats options,
    required graphql_flutter.QueryBuilder<Query$Stats> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$Stats$customer {
  Query$Stats$customer({
    required this.stats,
    this.$__typename = 'Customer',
  });

  factory Query$Stats$customer.fromJson(Map<String, dynamic> json) {
    final l$stats = json['stats'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer(
      stats: Query$Stats$customer$stats.fromJson(
          (l$stats as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Stats$customer$stats stats;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$stats = stats;
    _resultData['stats'] = l$stats.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$stats = stats;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$stats,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$stats = stats;
    final lOther$stats = other.stats;
    if (l$stats != lOther$stats) {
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

extension UtilityExtension$Query$Stats$customer on Query$Stats$customer {
  CopyWith$Query$Stats$customer<Query$Stats$customer> get copyWith =>
      CopyWith$Query$Stats$customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Stats$customer<TRes> {
  factory CopyWith$Query$Stats$customer(
    Query$Stats$customer instance,
    TRes Function(Query$Stats$customer) then,
  ) = _CopyWithImpl$Query$Stats$customer;

  factory CopyWith$Query$Stats$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer;

  TRes call({
    Query$Stats$customer$stats? stats,
    String? $__typename,
  });
  CopyWith$Query$Stats$customer$stats<TRes> get stats;
}

class _CopyWithImpl$Query$Stats$customer<TRes>
    implements CopyWith$Query$Stats$customer<TRes> {
  _CopyWithImpl$Query$Stats$customer(
    this._instance,
    this._then,
  );

  final Query$Stats$customer _instance;

  final TRes Function(Query$Stats$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stats = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer(
        stats: stats == _undefined || stats == null
            ? _instance.stats
            : (stats as Query$Stats$customer$stats),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Stats$customer$stats<TRes> get stats {
    final local$stats = _instance.stats;
    return CopyWith$Query$Stats$customer$stats(
        local$stats, (e) => call(stats: e));
  }
}

class _CopyWithStubImpl$Query$Stats$customer<TRes>
    implements CopyWith$Query$Stats$customer<TRes> {
  _CopyWithStubImpl$Query$Stats$customer(this._res);

  TRes _res;

  call({
    Query$Stats$customer$stats? stats,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Stats$customer$stats<TRes> get stats =>
      CopyWith$Query$Stats$customer$stats.stub(_res);
}

class Query$Stats$customer$stats {
  Query$Stats$customer$stats({
    required this.sessionCount,
    required this.sessionStreak,
    required this.feedback,
    required this.sessionsPerWeek,
    this.$__typename = 'Stats',
  });

  factory Query$Stats$customer$stats.fromJson(Map<String, dynamic> json) {
    final l$sessionCount = json['sessionCount'];
    final l$sessionStreak = json['sessionStreak'];
    final l$feedback = json['feedback'];
    final l$sessionsPerWeek = json['sessionsPerWeek'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats(
      sessionCount: Query$Stats$customer$stats$sessionCount.fromJson(
          (l$sessionCount as Map<String, dynamic>)),
      sessionStreak: Query$Stats$customer$stats$sessionStreak.fromJson(
          (l$sessionStreak as Map<String, dynamic>)),
      feedback: (l$feedback as List<dynamic>)
          .map((e) => Query$Stats$customer$stats$feedback.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      sessionsPerWeek: (l$sessionsPerWeek as List<dynamic>)
          .map((e) => Query$Stats$customer$stats$sessionsPerWeek.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Stats$customer$stats$sessionCount sessionCount;

  final Query$Stats$customer$stats$sessionStreak sessionStreak;

  final List<Query$Stats$customer$stats$feedback> feedback;

  final List<Query$Stats$customer$stats$sessionsPerWeek> sessionsPerWeek;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sessionCount = sessionCount;
    _resultData['sessionCount'] = l$sessionCount.toJson();
    final l$sessionStreak = sessionStreak;
    _resultData['sessionStreak'] = l$sessionStreak.toJson();
    final l$feedback = feedback;
    _resultData['feedback'] = l$feedback.map((e) => e.toJson()).toList();
    final l$sessionsPerWeek = sessionsPerWeek;
    _resultData['sessionsPerWeek'] =
        l$sessionsPerWeek.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sessionCount = sessionCount;
    final l$sessionStreak = sessionStreak;
    final l$feedback = feedback;
    final l$sessionsPerWeek = sessionsPerWeek;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sessionCount,
      l$sessionStreak,
      Object.hashAll(l$feedback.map((v) => v)),
      Object.hashAll(l$sessionsPerWeek.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sessionCount = sessionCount;
    final lOther$sessionCount = other.sessionCount;
    if (l$sessionCount != lOther$sessionCount) {
      return false;
    }
    final l$sessionStreak = sessionStreak;
    final lOther$sessionStreak = other.sessionStreak;
    if (l$sessionStreak != lOther$sessionStreak) {
      return false;
    }
    final l$feedback = feedback;
    final lOther$feedback = other.feedback;
    if (l$feedback.length != lOther$feedback.length) {
      return false;
    }
    for (int i = 0; i < l$feedback.length; i++) {
      final l$feedback$entry = l$feedback[i];
      final lOther$feedback$entry = lOther$feedback[i];
      if (l$feedback$entry != lOther$feedback$entry) {
        return false;
      }
    }
    final l$sessionsPerWeek = sessionsPerWeek;
    final lOther$sessionsPerWeek = other.sessionsPerWeek;
    if (l$sessionsPerWeek.length != lOther$sessionsPerWeek.length) {
      return false;
    }
    for (int i = 0; i < l$sessionsPerWeek.length; i++) {
      final l$sessionsPerWeek$entry = l$sessionsPerWeek[i];
      final lOther$sessionsPerWeek$entry = lOther$sessionsPerWeek[i];
      if (l$sessionsPerWeek$entry != lOther$sessionsPerWeek$entry) {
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

extension UtilityExtension$Query$Stats$customer$stats
    on Query$Stats$customer$stats {
  CopyWith$Query$Stats$customer$stats<Query$Stats$customer$stats>
      get copyWith => CopyWith$Query$Stats$customer$stats(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats<TRes> {
  factory CopyWith$Query$Stats$customer$stats(
    Query$Stats$customer$stats instance,
    TRes Function(Query$Stats$customer$stats) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats;

  factory CopyWith$Query$Stats$customer$stats.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats;

  TRes call({
    Query$Stats$customer$stats$sessionCount? sessionCount,
    Query$Stats$customer$stats$sessionStreak? sessionStreak,
    List<Query$Stats$customer$stats$feedback>? feedback,
    List<Query$Stats$customer$stats$sessionsPerWeek>? sessionsPerWeek,
    String? $__typename,
  });
  CopyWith$Query$Stats$customer$stats$sessionCount<TRes> get sessionCount;
  CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> get sessionStreak;
  TRes feedback(
      Iterable<Query$Stats$customer$stats$feedback> Function(
              Iterable<
                  CopyWith$Query$Stats$customer$stats$feedback<
                      Query$Stats$customer$stats$feedback>>)
          _fn);
  TRes sessionsPerWeek(
      Iterable<Query$Stats$customer$stats$sessionsPerWeek> Function(
              Iterable<
                  CopyWith$Query$Stats$customer$stats$sessionsPerWeek<
                      Query$Stats$customer$stats$sessionsPerWeek>>)
          _fn);
}

class _CopyWithImpl$Query$Stats$customer$stats<TRes>
    implements CopyWith$Query$Stats$customer$stats<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats _instance;

  final TRes Function(Query$Stats$customer$stats) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sessionCount = _undefined,
    Object? sessionStreak = _undefined,
    Object? feedback = _undefined,
    Object? sessionsPerWeek = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats(
        sessionCount: sessionCount == _undefined || sessionCount == null
            ? _instance.sessionCount
            : (sessionCount as Query$Stats$customer$stats$sessionCount),
        sessionStreak: sessionStreak == _undefined || sessionStreak == null
            ? _instance.sessionStreak
            : (sessionStreak as Query$Stats$customer$stats$sessionStreak),
        feedback: feedback == _undefined || feedback == null
            ? _instance.feedback
            : (feedback as List<Query$Stats$customer$stats$feedback>),
        sessionsPerWeek:
            sessionsPerWeek == _undefined || sessionsPerWeek == null
                ? _instance.sessionsPerWeek
                : (sessionsPerWeek
                    as List<Query$Stats$customer$stats$sessionsPerWeek>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Stats$customer$stats$sessionCount<TRes> get sessionCount {
    final local$sessionCount = _instance.sessionCount;
    return CopyWith$Query$Stats$customer$stats$sessionCount(
        local$sessionCount, (e) => call(sessionCount: e));
  }

  CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> get sessionStreak {
    final local$sessionStreak = _instance.sessionStreak;
    return CopyWith$Query$Stats$customer$stats$sessionStreak(
        local$sessionStreak, (e) => call(sessionStreak: e));
  }

  TRes feedback(
          Iterable<Query$Stats$customer$stats$feedback> Function(
                  Iterable<
                      CopyWith$Query$Stats$customer$stats$feedback<
                          Query$Stats$customer$stats$feedback>>)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback
              .map((e) => CopyWith$Query$Stats$customer$stats$feedback(
                    e,
                    (i) => i,
                  ))).toList());

  TRes sessionsPerWeek(
          Iterable<Query$Stats$customer$stats$sessionsPerWeek> Function(
                  Iterable<
                      CopyWith$Query$Stats$customer$stats$sessionsPerWeek<
                          Query$Stats$customer$stats$sessionsPerWeek>>)
              _fn) =>
      call(
          sessionsPerWeek: _fn(_instance.sessionsPerWeek
              .map((e) => CopyWith$Query$Stats$customer$stats$sessionsPerWeek(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$Stats$customer$stats<TRes>
    implements CopyWith$Query$Stats$customer$stats<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats(this._res);

  TRes _res;

  call({
    Query$Stats$customer$stats$sessionCount? sessionCount,
    Query$Stats$customer$stats$sessionStreak? sessionStreak,
    List<Query$Stats$customer$stats$feedback>? feedback,
    List<Query$Stats$customer$stats$sessionsPerWeek>? sessionsPerWeek,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Stats$customer$stats$sessionCount<TRes> get sessionCount =>
      CopyWith$Query$Stats$customer$stats$sessionCount.stub(_res);

  CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> get sessionStreak =>
      CopyWith$Query$Stats$customer$stats$sessionStreak.stub(_res);

  feedback(_fn) => _res;

  sessionsPerWeek(_fn) => _res;
}

class Query$Stats$customer$stats$sessionCount {
  Query$Stats$customer$stats$sessionCount({
    required this.last30Days,
    required this.last12Months,
    required this.totalSessions,
    this.$__typename = 'SessionCountStat',
  });

  factory Query$Stats$customer$stats$sessionCount.fromJson(
      Map<String, dynamic> json) {
    final l$last30Days = json['last30Days'];
    final l$last12Months = json['last12Months'];
    final l$totalSessions = json['totalSessions'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats$sessionCount(
      last30Days: (l$last30Days as int),
      last12Months: (l$last12Months as int),
      totalSessions: (l$totalSessions as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int last30Days;

  final int last12Months;

  final int totalSessions;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$last30Days = last30Days;
    _resultData['last30Days'] = l$last30Days;
    final l$last12Months = last12Months;
    _resultData['last12Months'] = l$last12Months;
    final l$totalSessions = totalSessions;
    _resultData['totalSessions'] = l$totalSessions;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$last30Days = last30Days;
    final l$last12Months = last12Months;
    final l$totalSessions = totalSessions;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$last30Days,
      l$last12Months,
      l$totalSessions,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats$sessionCount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$last30Days = last30Days;
    final lOther$last30Days = other.last30Days;
    if (l$last30Days != lOther$last30Days) {
      return false;
    }
    final l$last12Months = last12Months;
    final lOther$last12Months = other.last12Months;
    if (l$last12Months != lOther$last12Months) {
      return false;
    }
    final l$totalSessions = totalSessions;
    final lOther$totalSessions = other.totalSessions;
    if (l$totalSessions != lOther$totalSessions) {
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

extension UtilityExtension$Query$Stats$customer$stats$sessionCount
    on Query$Stats$customer$stats$sessionCount {
  CopyWith$Query$Stats$customer$stats$sessionCount<
          Query$Stats$customer$stats$sessionCount>
      get copyWith => CopyWith$Query$Stats$customer$stats$sessionCount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats$sessionCount<TRes> {
  factory CopyWith$Query$Stats$customer$stats$sessionCount(
    Query$Stats$customer$stats$sessionCount instance,
    TRes Function(Query$Stats$customer$stats$sessionCount) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats$sessionCount;

  factory CopyWith$Query$Stats$customer$stats$sessionCount.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats$sessionCount;

  TRes call({
    int? last30Days,
    int? last12Months,
    int? totalSessions,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Stats$customer$stats$sessionCount<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionCount<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats$sessionCount(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats$sessionCount _instance;

  final TRes Function(Query$Stats$customer$stats$sessionCount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? last30Days = _undefined,
    Object? last12Months = _undefined,
    Object? totalSessions = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats$sessionCount(
        last30Days: last30Days == _undefined || last30Days == null
            ? _instance.last30Days
            : (last30Days as int),
        last12Months: last12Months == _undefined || last12Months == null
            ? _instance.last12Months
            : (last12Months as int),
        totalSessions: totalSessions == _undefined || totalSessions == null
            ? _instance.totalSessions
            : (totalSessions as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Stats$customer$stats$sessionCount<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionCount<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats$sessionCount(this._res);

  TRes _res;

  call({
    int? last30Days,
    int? last12Months,
    int? totalSessions,
    String? $__typename,
  }) =>
      _res;
}

class Query$Stats$customer$stats$sessionStreak {
  Query$Stats$customer$stats$sessionStreak({
    required this.weeks,
    this.$__typename = 'SessionStreakStat',
  });

  factory Query$Stats$customer$stats$sessionStreak.fromJson(
      Map<String, dynamic> json) {
    final l$weeks = json['weeks'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats$sessionStreak(
      weeks: (l$weeks as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int weeks;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$weeks = weeks;
    _resultData['weeks'] = l$weeks;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$weeks = weeks;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$weeks,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats$sessionStreak) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$weeks = weeks;
    final lOther$weeks = other.weeks;
    if (l$weeks != lOther$weeks) {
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

extension UtilityExtension$Query$Stats$customer$stats$sessionStreak
    on Query$Stats$customer$stats$sessionStreak {
  CopyWith$Query$Stats$customer$stats$sessionStreak<
          Query$Stats$customer$stats$sessionStreak>
      get copyWith => CopyWith$Query$Stats$customer$stats$sessionStreak(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> {
  factory CopyWith$Query$Stats$customer$stats$sessionStreak(
    Query$Stats$customer$stats$sessionStreak instance,
    TRes Function(Query$Stats$customer$stats$sessionStreak) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats$sessionStreak;

  factory CopyWith$Query$Stats$customer$stats$sessionStreak.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats$sessionStreak;

  TRes call({
    int? weeks,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Stats$customer$stats$sessionStreak<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats$sessionStreak(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats$sessionStreak _instance;

  final TRes Function(Query$Stats$customer$stats$sessionStreak) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? weeks = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats$sessionStreak(
        weeks: weeks == _undefined || weeks == null
            ? _instance.weeks
            : (weeks as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Stats$customer$stats$sessionStreak<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionStreak<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats$sessionStreak(this._res);

  TRes _res;

  call({
    int? weeks,
    String? $__typename,
  }) =>
      _res;
}

class Query$Stats$customer$stats$feedback {
  Query$Stats$customer$stats$feedback({
    required this.tag,
    required this.color,
    required this.feedback,
    this.$__typename = 'FeedbackStat',
  });

  factory Query$Stats$customer$stats$feedback.fromJson(
      Map<String, dynamic> json) {
    final l$tag = json['tag'];
    final l$color = json['color'];
    final l$feedback = json['feedback'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats$feedback(
      tag: (l$tag as String),
      color: (l$color as String),
      feedback: (l$feedback as List<dynamic>)
          .map((e) => Query$Stats$customer$stats$feedback$feedback.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String tag;

  final String color;

  final List<Query$Stats$customer$stats$feedback$feedback> feedback;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$tag = tag;
    _resultData['tag'] = l$tag;
    final l$color = color;
    _resultData['color'] = l$color;
    final l$feedback = feedback;
    _resultData['feedback'] = l$feedback.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$tag = tag;
    final l$color = color;
    final l$feedback = feedback;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$tag,
      l$color,
      Object.hashAll(l$feedback.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats$feedback) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$tag = tag;
    final lOther$tag = other.tag;
    if (l$tag != lOther$tag) {
      return false;
    }
    final l$color = color;
    final lOther$color = other.color;
    if (l$color != lOther$color) {
      return false;
    }
    final l$feedback = feedback;
    final lOther$feedback = other.feedback;
    if (l$feedback.length != lOther$feedback.length) {
      return false;
    }
    for (int i = 0; i < l$feedback.length; i++) {
      final l$feedback$entry = l$feedback[i];
      final lOther$feedback$entry = lOther$feedback[i];
      if (l$feedback$entry != lOther$feedback$entry) {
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

extension UtilityExtension$Query$Stats$customer$stats$feedback
    on Query$Stats$customer$stats$feedback {
  CopyWith$Query$Stats$customer$stats$feedback<
          Query$Stats$customer$stats$feedback>
      get copyWith => CopyWith$Query$Stats$customer$stats$feedback(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats$feedback<TRes> {
  factory CopyWith$Query$Stats$customer$stats$feedback(
    Query$Stats$customer$stats$feedback instance,
    TRes Function(Query$Stats$customer$stats$feedback) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats$feedback;

  factory CopyWith$Query$Stats$customer$stats$feedback.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats$feedback;

  TRes call({
    String? tag,
    String? color,
    List<Query$Stats$customer$stats$feedback$feedback>? feedback,
    String? $__typename,
  });
  TRes feedback(
      Iterable<Query$Stats$customer$stats$feedback$feedback> Function(
              Iterable<
                  CopyWith$Query$Stats$customer$stats$feedback$feedback<
                      Query$Stats$customer$stats$feedback$feedback>>)
          _fn);
}

class _CopyWithImpl$Query$Stats$customer$stats$feedback<TRes>
    implements CopyWith$Query$Stats$customer$stats$feedback<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats$feedback(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats$feedback _instance;

  final TRes Function(Query$Stats$customer$stats$feedback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? tag = _undefined,
    Object? color = _undefined,
    Object? feedback = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats$feedback(
        tag: tag == _undefined || tag == null ? _instance.tag : (tag as String),
        color: color == _undefined || color == null
            ? _instance.color
            : (color as String),
        feedback: feedback == _undefined || feedback == null
            ? _instance.feedback
            : (feedback as List<Query$Stats$customer$stats$feedback$feedback>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes feedback(
          Iterable<Query$Stats$customer$stats$feedback$feedback> Function(
                  Iterable<
                      CopyWith$Query$Stats$customer$stats$feedback$feedback<
                          Query$Stats$customer$stats$feedback$feedback>>)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback
              .map((e) => CopyWith$Query$Stats$customer$stats$feedback$feedback(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$Stats$customer$stats$feedback<TRes>
    implements CopyWith$Query$Stats$customer$stats$feedback<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats$feedback(this._res);

  TRes _res;

  call({
    String? tag,
    String? color,
    List<Query$Stats$customer$stats$feedback$feedback>? feedback,
    String? $__typename,
  }) =>
      _res;

  feedback(_fn) => _res;
}

class Query$Stats$customer$stats$feedback$feedback {
  Query$Stats$customer$stats$feedback$feedback({
    required this.response,
    required this.date,
    this.$__typename = 'FeedbackStatValue',
  });

  factory Query$Stats$customer$stats$feedback$feedback.fromJson(
      Map<String, dynamic> json) {
    final l$response = json['response'];
    final l$date = json['date'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats$feedback$feedback(
      response: (l$response as dynamic),
      date: (l$date as String),
      $__typename: (l$$__typename as String),
    );
  }

  final dynamic response;

  final String date;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$response = response;
    _resultData['response'] = l$response;
    final l$date = date;
    _resultData['date'] = l$date;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$response = response;
    final l$date = date;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$response,
      l$date,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats$feedback$feedback) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$response = response;
    final lOther$response = other.response;
    if (l$response != lOther$response) {
      return false;
    }
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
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

extension UtilityExtension$Query$Stats$customer$stats$feedback$feedback
    on Query$Stats$customer$stats$feedback$feedback {
  CopyWith$Query$Stats$customer$stats$feedback$feedback<
          Query$Stats$customer$stats$feedback$feedback>
      get copyWith => CopyWith$Query$Stats$customer$stats$feedback$feedback(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats$feedback$feedback<TRes> {
  factory CopyWith$Query$Stats$customer$stats$feedback$feedback(
    Query$Stats$customer$stats$feedback$feedback instance,
    TRes Function(Query$Stats$customer$stats$feedback$feedback) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats$feedback$feedback;

  factory CopyWith$Query$Stats$customer$stats$feedback$feedback.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats$feedback$feedback;

  TRes call({
    dynamic? response,
    String? date,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Stats$customer$stats$feedback$feedback<TRes>
    implements CopyWith$Query$Stats$customer$stats$feedback$feedback<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats$feedback$feedback(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats$feedback$feedback _instance;

  final TRes Function(Query$Stats$customer$stats$feedback$feedback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? response = _undefined,
    Object? date = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats$feedback$feedback(
        response: response == _undefined || response == null
            ? _instance.response
            : (response as dynamic),
        date: date == _undefined || date == null
            ? _instance.date
            : (date as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Stats$customer$stats$feedback$feedback<TRes>
    implements CopyWith$Query$Stats$customer$stats$feedback$feedback<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats$feedback$feedback(this._res);

  TRes _res;

  call({
    dynamic? response,
    String? date,
    String? $__typename,
  }) =>
      _res;
}

class Query$Stats$customer$stats$sessionsPerWeek {
  Query$Stats$customer$stats$sessionsPerWeek({
    required this.totalSessions,
    required this.week,
    required this.year,
    this.$__typename = 'SessionWeeklyStat',
  });

  factory Query$Stats$customer$stats$sessionsPerWeek.fromJson(
      Map<String, dynamic> json) {
    final l$totalSessions = json['totalSessions'];
    final l$week = json['week'];
    final l$year = json['year'];
    final l$$__typename = json['__typename'];
    return Query$Stats$customer$stats$sessionsPerWeek(
      totalSessions: (l$totalSessions as int),
      week: (l$week as int),
      year: (l$year as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int totalSessions;

  final int week;

  final int year;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$totalSessions = totalSessions;
    _resultData['totalSessions'] = l$totalSessions;
    final l$week = week;
    _resultData['week'] = l$week;
    final l$year = year;
    _resultData['year'] = l$year;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$totalSessions = totalSessions;
    final l$week = week;
    final l$year = year;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$totalSessions,
      l$week,
      l$year,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Stats$customer$stats$sessionsPerWeek) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$totalSessions = totalSessions;
    final lOther$totalSessions = other.totalSessions;
    if (l$totalSessions != lOther$totalSessions) {
      return false;
    }
    final l$week = week;
    final lOther$week = other.week;
    if (l$week != lOther$week) {
      return false;
    }
    final l$year = year;
    final lOther$year = other.year;
    if (l$year != lOther$year) {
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

extension UtilityExtension$Query$Stats$customer$stats$sessionsPerWeek
    on Query$Stats$customer$stats$sessionsPerWeek {
  CopyWith$Query$Stats$customer$stats$sessionsPerWeek<
          Query$Stats$customer$stats$sessionsPerWeek>
      get copyWith => CopyWith$Query$Stats$customer$stats$sessionsPerWeek(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Stats$customer$stats$sessionsPerWeek<TRes> {
  factory CopyWith$Query$Stats$customer$stats$sessionsPerWeek(
    Query$Stats$customer$stats$sessionsPerWeek instance,
    TRes Function(Query$Stats$customer$stats$sessionsPerWeek) then,
  ) = _CopyWithImpl$Query$Stats$customer$stats$sessionsPerWeek;

  factory CopyWith$Query$Stats$customer$stats$sessionsPerWeek.stub(TRes res) =
      _CopyWithStubImpl$Query$Stats$customer$stats$sessionsPerWeek;

  TRes call({
    int? totalSessions,
    int? week,
    int? year,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Stats$customer$stats$sessionsPerWeek<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionsPerWeek<TRes> {
  _CopyWithImpl$Query$Stats$customer$stats$sessionsPerWeek(
    this._instance,
    this._then,
  );

  final Query$Stats$customer$stats$sessionsPerWeek _instance;

  final TRes Function(Query$Stats$customer$stats$sessionsPerWeek) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? totalSessions = _undefined,
    Object? week = _undefined,
    Object? year = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Stats$customer$stats$sessionsPerWeek(
        totalSessions: totalSessions == _undefined || totalSessions == null
            ? _instance.totalSessions
            : (totalSessions as int),
        week:
            week == _undefined || week == null ? _instance.week : (week as int),
        year:
            year == _undefined || year == null ? _instance.year : (year as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Stats$customer$stats$sessionsPerWeek<TRes>
    implements CopyWith$Query$Stats$customer$stats$sessionsPerWeek<TRes> {
  _CopyWithStubImpl$Query$Stats$customer$stats$sessionsPerWeek(this._res);

  TRes _res;

  call({
    int? totalSessions,
    int? week,
    int? year,
    String? $__typename,
  }) =>
      _res;
}
