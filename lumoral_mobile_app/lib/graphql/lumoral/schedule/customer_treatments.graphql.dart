import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$Treatments {
  factory Variables$Query$Treatments(
          {required Input$TreatmentDateRangeInput input}) =>
      Variables$Query$Treatments._({
        r'input': input,
      });

  Variables$Query$Treatments._(this._$data);

  factory Variables$Query$Treatments.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$TreatmentDateRangeInput.fromJson(
        (l$input as Map<String, dynamic>));
    return Variables$Query$Treatments._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$TreatmentDateRangeInput get input =>
      (_$data['input'] as Input$TreatmentDateRangeInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Query$Treatments<Variables$Query$Treatments>
      get copyWith => CopyWith$Variables$Query$Treatments(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$Treatments) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith$Variables$Query$Treatments<TRes> {
  factory CopyWith$Variables$Query$Treatments(
    Variables$Query$Treatments instance,
    TRes Function(Variables$Query$Treatments) then,
  ) = _CopyWithImpl$Variables$Query$Treatments;

  factory CopyWith$Variables$Query$Treatments.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$Treatments;

  TRes call({Input$TreatmentDateRangeInput? input});
}

class _CopyWithImpl$Variables$Query$Treatments<TRes>
    implements CopyWith$Variables$Query$Treatments<TRes> {
  _CopyWithImpl$Variables$Query$Treatments(
    this._instance,
    this._then,
  );

  final Variables$Query$Treatments _instance;

  final TRes Function(Variables$Query$Treatments) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Query$Treatments._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$TreatmentDateRangeInput),
      }));
}

class _CopyWithStubImpl$Variables$Query$Treatments<TRes>
    implements CopyWith$Variables$Query$Treatments<TRes> {
  _CopyWithStubImpl$Variables$Query$Treatments(this._res);

  TRes _res;

  call({Input$TreatmentDateRangeInput? input}) => _res;
}

class Query$Treatments {
  Query$Treatments({
    required this.customer,
    this.$__typename = 'Query',
  });

  factory Query$Treatments.fromJson(Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Query$Treatments(
      customer: Query$Treatments$customer.fromJson(
          (l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Treatments$customer customer;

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
    if (!(other is Query$Treatments) || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$Treatments on Query$Treatments {
  CopyWith$Query$Treatments<Query$Treatments> get copyWith =>
      CopyWith$Query$Treatments(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Treatments<TRes> {
  factory CopyWith$Query$Treatments(
    Query$Treatments instance,
    TRes Function(Query$Treatments) then,
  ) = _CopyWithImpl$Query$Treatments;

  factory CopyWith$Query$Treatments.stub(TRes res) =
      _CopyWithStubImpl$Query$Treatments;

  TRes call({
    Query$Treatments$customer? customer,
    String? $__typename,
  });
  CopyWith$Query$Treatments$customer<TRes> get customer;
}

class _CopyWithImpl$Query$Treatments<TRes>
    implements CopyWith$Query$Treatments<TRes> {
  _CopyWithImpl$Query$Treatments(
    this._instance,
    this._then,
  );

  final Query$Treatments _instance;

  final TRes Function(Query$Treatments) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Query$Treatments$customer),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Treatments$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Query$Treatments$customer(
        local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Query$Treatments<TRes>
    implements CopyWith$Query$Treatments<TRes> {
  _CopyWithStubImpl$Query$Treatments(this._res);

  TRes _res;

  call({
    Query$Treatments$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Treatments$customer<TRes> get customer =>
      CopyWith$Query$Treatments$customer.stub(_res);
}

const documentNodeQueryTreatments = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'Treatments'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'TreatmentDateRangeInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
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
            name: NameNode(value: 'id'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'treatments'),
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
                name: NameNode(value: 'date'),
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
                    name: NameNode(value: 'question'),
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
                        name: NameNode(value: 'text'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'expectedType'),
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
                    name: NameNode(value: 'response'),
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
                name: NameNode(value: 'session'),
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
                    name: NameNode(value: 'startedAt'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'finishedAt'),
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
                name: NameNode(value: 'state'),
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
Query$Treatments _parserFn$Query$Treatments(Map<String, dynamic> data) =>
    Query$Treatments.fromJson(data);
typedef OnQueryComplete$Query$Treatments = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$Treatments?,
);

class Options$Query$Treatments extends graphql.QueryOptions<Query$Treatments> {
  Options$Query$Treatments({
    String? operationName,
    required Variables$Query$Treatments variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Treatments? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Treatments? onComplete,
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
                    data == null ? null : _parserFn$Query$Treatments(data),
                  ),
          onError: onError,
          document: documentNodeQueryTreatments,
          parserFn: _parserFn$Query$Treatments,
        );

  final OnQueryComplete$Query$Treatments? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$Treatments
    extends graphql.WatchQueryOptions<Query$Treatments> {
  WatchOptions$Query$Treatments({
    String? operationName,
    required Variables$Query$Treatments variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Treatments? typedOptimisticResult,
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
          document: documentNodeQueryTreatments,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$Treatments,
        );
}

class FetchMoreOptions$Query$Treatments extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Treatments({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$Treatments variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryTreatments,
        );
}

extension ClientExtension$Query$Treatments on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Treatments>> query$Treatments(
          Options$Query$Treatments options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$Treatments> watchQuery$Treatments(
          WatchOptions$Query$Treatments options) =>
      this.watchQuery(options);

  void writeQuery$Treatments({
    required Query$Treatments data,
    required Variables$Query$Treatments variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryTreatments),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Treatments? readQuery$Treatments({
    required Variables$Query$Treatments variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryTreatments),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Treatments.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Treatments> useQuery$Treatments(
        Options$Query$Treatments options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$Treatments> useWatchQuery$Treatments(
        WatchOptions$Query$Treatments options) =>
    graphql_flutter.useWatchQuery(options);

class Query$Treatments$Widget extends graphql_flutter.Query<Query$Treatments> {
  Query$Treatments$Widget({
    widgets.Key? key,
    required Options$Query$Treatments options,
    required graphql_flutter.QueryBuilder<Query$Treatments> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$Treatments$customer {
  Query$Treatments$customer({
    required this.id,
    required this.treatments,
    this.$__typename = 'Customer',
  });

  factory Query$Treatments$customer.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$treatments = json['treatments'];
    final l$$__typename = json['__typename'];
    return Query$Treatments$customer(
      id: (l$id as String),
      treatments: (l$treatments as List<dynamic>)
          .map((e) => Query$Treatments$customer$treatments.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<Query$Treatments$customer$treatments> treatments;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$treatments = treatments;
    _resultData['treatments'] = l$treatments.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$treatments = treatments;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      Object.hashAll(l$treatments.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Treatments$customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$treatments = treatments;
    final lOther$treatments = other.treatments;
    if (l$treatments.length != lOther$treatments.length) {
      return false;
    }
    for (int i = 0; i < l$treatments.length; i++) {
      final l$treatments$entry = l$treatments[i];
      final lOther$treatments$entry = lOther$treatments[i];
      if (l$treatments$entry != lOther$treatments$entry) {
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

extension UtilityExtension$Query$Treatments$customer
    on Query$Treatments$customer {
  CopyWith$Query$Treatments$customer<Query$Treatments$customer> get copyWith =>
      CopyWith$Query$Treatments$customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Treatments$customer<TRes> {
  factory CopyWith$Query$Treatments$customer(
    Query$Treatments$customer instance,
    TRes Function(Query$Treatments$customer) then,
  ) = _CopyWithImpl$Query$Treatments$customer;

  factory CopyWith$Query$Treatments$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Treatments$customer;

  TRes call({
    String? id,
    List<Query$Treatments$customer$treatments>? treatments,
    String? $__typename,
  });
  TRes treatments(
      Iterable<Query$Treatments$customer$treatments> Function(
              Iterable<
                  CopyWith$Query$Treatments$customer$treatments<
                      Query$Treatments$customer$treatments>>)
          _fn);
}

class _CopyWithImpl$Query$Treatments$customer<TRes>
    implements CopyWith$Query$Treatments$customer<TRes> {
  _CopyWithImpl$Query$Treatments$customer(
    this._instance,
    this._then,
  );

  final Query$Treatments$customer _instance;

  final TRes Function(Query$Treatments$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? treatments = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        treatments: treatments == _undefined || treatments == null
            ? _instance.treatments
            : (treatments as List<Query$Treatments$customer$treatments>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes treatments(
          Iterable<Query$Treatments$customer$treatments> Function(
                  Iterable<
                      CopyWith$Query$Treatments$customer$treatments<
                          Query$Treatments$customer$treatments>>)
              _fn) =>
      call(
          treatments: _fn(_instance.treatments
              .map((e) => CopyWith$Query$Treatments$customer$treatments(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$Treatments$customer<TRes>
    implements CopyWith$Query$Treatments$customer<TRes> {
  _CopyWithStubImpl$Query$Treatments$customer(this._res);

  TRes _res;

  call({
    String? id,
    List<Query$Treatments$customer$treatments>? treatments,
    String? $__typename,
  }) =>
      _res;

  treatments(_fn) => _res;
}

class Query$Treatments$customer$treatments {
  Query$Treatments$customer$treatments({
    required this.date,
    required this.feedback,
    this.session,
    required this.state,
    this.$__typename = 'Treatment',
  });

  factory Query$Treatments$customer$treatments.fromJson(
      Map<String, dynamic> json) {
    final l$date = json['date'];
    final l$feedback = json['feedback'];
    final l$session = json['session'];
    final l$state = json['state'];
    final l$$__typename = json['__typename'];
    return Query$Treatments$customer$treatments(
      date: (l$date as String),
      feedback: (l$feedback as List<dynamic>)
          .map((e) => Query$Treatments$customer$treatments$feedback.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      session: l$session == null
          ? null
          : Query$Treatments$customer$treatments$session.fromJson(
              (l$session as Map<String, dynamic>)),
      state: fromJson$Enum$TreatmentState((l$state as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String date;

  final List<Query$Treatments$customer$treatments$feedback> feedback;

  final Query$Treatments$customer$treatments$session? session;

  final Enum$TreatmentState state;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$date = date;
    _resultData['date'] = l$date;
    final l$feedback = feedback;
    _resultData['feedback'] = l$feedback.map((e) => e.toJson()).toList();
    final l$session = session;
    _resultData['session'] = l$session?.toJson();
    final l$state = state;
    _resultData['state'] = toJson$Enum$TreatmentState(l$state);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$date = date;
    final l$feedback = feedback;
    final l$session = session;
    final l$state = state;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$date,
      Object.hashAll(l$feedback.map((v) => v)),
      l$session,
      l$state,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Treatments$customer$treatments) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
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
    final l$session = session;
    final lOther$session = other.session;
    if (l$session != lOther$session) {
      return false;
    }
    final l$state = state;
    final lOther$state = other.state;
    if (l$state != lOther$state) {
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

extension UtilityExtension$Query$Treatments$customer$treatments
    on Query$Treatments$customer$treatments {
  CopyWith$Query$Treatments$customer$treatments<
          Query$Treatments$customer$treatments>
      get copyWith => CopyWith$Query$Treatments$customer$treatments(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Treatments$customer$treatments<TRes> {
  factory CopyWith$Query$Treatments$customer$treatments(
    Query$Treatments$customer$treatments instance,
    TRes Function(Query$Treatments$customer$treatments) then,
  ) = _CopyWithImpl$Query$Treatments$customer$treatments;

  factory CopyWith$Query$Treatments$customer$treatments.stub(TRes res) =
      _CopyWithStubImpl$Query$Treatments$customer$treatments;

  TRes call({
    String? date,
    List<Query$Treatments$customer$treatments$feedback>? feedback,
    Query$Treatments$customer$treatments$session? session,
    Enum$TreatmentState? state,
    String? $__typename,
  });
  TRes feedback(
      Iterable<Query$Treatments$customer$treatments$feedback> Function(
              Iterable<
                  CopyWith$Query$Treatments$customer$treatments$feedback<
                      Query$Treatments$customer$treatments$feedback>>)
          _fn);
  CopyWith$Query$Treatments$customer$treatments$session<TRes> get session;
}

class _CopyWithImpl$Query$Treatments$customer$treatments<TRes>
    implements CopyWith$Query$Treatments$customer$treatments<TRes> {
  _CopyWithImpl$Query$Treatments$customer$treatments(
    this._instance,
    this._then,
  );

  final Query$Treatments$customer$treatments _instance;

  final TRes Function(Query$Treatments$customer$treatments) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? date = _undefined,
    Object? feedback = _undefined,
    Object? session = _undefined,
    Object? state = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments$customer$treatments(
        date: date == _undefined || date == null
            ? _instance.date
            : (date as String),
        feedback: feedback == _undefined || feedback == null
            ? _instance.feedback
            : (feedback as List<Query$Treatments$customer$treatments$feedback>),
        session: session == _undefined
            ? _instance.session
            : (session as Query$Treatments$customer$treatments$session?),
        state: state == _undefined || state == null
            ? _instance.state
            : (state as Enum$TreatmentState),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes feedback(
          Iterable<Query$Treatments$customer$treatments$feedback> Function(
                  Iterable<
                      CopyWith$Query$Treatments$customer$treatments$feedback<
                          Query$Treatments$customer$treatments$feedback>>)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback.map(
              (e) => CopyWith$Query$Treatments$customer$treatments$feedback(
                    e,
                    (i) => i,
                  ))).toList());

  CopyWith$Query$Treatments$customer$treatments$session<TRes> get session {
    final local$session = _instance.session;
    return local$session == null
        ? CopyWith$Query$Treatments$customer$treatments$session.stub(
            _then(_instance))
        : CopyWith$Query$Treatments$customer$treatments$session(
            local$session, (e) => call(session: e));
  }
}

class _CopyWithStubImpl$Query$Treatments$customer$treatments<TRes>
    implements CopyWith$Query$Treatments$customer$treatments<TRes> {
  _CopyWithStubImpl$Query$Treatments$customer$treatments(this._res);

  TRes _res;

  call({
    String? date,
    List<Query$Treatments$customer$treatments$feedback>? feedback,
    Query$Treatments$customer$treatments$session? session,
    Enum$TreatmentState? state,
    String? $__typename,
  }) =>
      _res;

  feedback(_fn) => _res;

  CopyWith$Query$Treatments$customer$treatments$session<TRes> get session =>
      CopyWith$Query$Treatments$customer$treatments$session.stub(_res);
}

class Query$Treatments$customer$treatments$feedback {
  Query$Treatments$customer$treatments$feedback({
    required this.question,
    required this.response,
    this.$__typename = 'TreatmentFeedback',
  });

  factory Query$Treatments$customer$treatments$feedback.fromJson(
      Map<String, dynamic> json) {
    final l$question = json['question'];
    final l$response = json['response'];
    final l$$__typename = json['__typename'];
    return Query$Treatments$customer$treatments$feedback(
      question: Query$Treatments$customer$treatments$feedback$question.fromJson(
          (l$question as Map<String, dynamic>)),
      response: (l$response as dynamic),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Treatments$customer$treatments$feedback$question question;

  final dynamic response;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$question = question;
    _resultData['question'] = l$question.toJson();
    final l$response = response;
    _resultData['response'] = l$response;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$question = question;
    final l$response = response;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$question,
      l$response,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Treatments$customer$treatments$feedback) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$question = question;
    final lOther$question = other.question;
    if (l$question != lOther$question) {
      return false;
    }
    final l$response = response;
    final lOther$response = other.response;
    if (l$response != lOther$response) {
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

extension UtilityExtension$Query$Treatments$customer$treatments$feedback
    on Query$Treatments$customer$treatments$feedback {
  CopyWith$Query$Treatments$customer$treatments$feedback<
          Query$Treatments$customer$treatments$feedback>
      get copyWith => CopyWith$Query$Treatments$customer$treatments$feedback(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Treatments$customer$treatments$feedback<TRes> {
  factory CopyWith$Query$Treatments$customer$treatments$feedback(
    Query$Treatments$customer$treatments$feedback instance,
    TRes Function(Query$Treatments$customer$treatments$feedback) then,
  ) = _CopyWithImpl$Query$Treatments$customer$treatments$feedback;

  factory CopyWith$Query$Treatments$customer$treatments$feedback.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback;

  TRes call({
    Query$Treatments$customer$treatments$feedback$question? question,
    dynamic? response,
    String? $__typename,
  });
  CopyWith$Query$Treatments$customer$treatments$feedback$question<TRes>
      get question;
}

class _CopyWithImpl$Query$Treatments$customer$treatments$feedback<TRes>
    implements CopyWith$Query$Treatments$customer$treatments$feedback<TRes> {
  _CopyWithImpl$Query$Treatments$customer$treatments$feedback(
    this._instance,
    this._then,
  );

  final Query$Treatments$customer$treatments$feedback _instance;

  final TRes Function(Query$Treatments$customer$treatments$feedback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? question = _undefined,
    Object? response = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments$customer$treatments$feedback(
        question: question == _undefined || question == null
            ? _instance.question
            : (question
                as Query$Treatments$customer$treatments$feedback$question),
        response: response == _undefined || response == null
            ? _instance.response
            : (response as dynamic),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Treatments$customer$treatments$feedback$question<TRes>
      get question {
    final local$question = _instance.question;
    return CopyWith$Query$Treatments$customer$treatments$feedback$question(
        local$question, (e) => call(question: e));
  }
}

class _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback<TRes>
    implements CopyWith$Query$Treatments$customer$treatments$feedback<TRes> {
  _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback(this._res);

  TRes _res;

  call({
    Query$Treatments$customer$treatments$feedback$question? question,
    dynamic? response,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Treatments$customer$treatments$feedback$question<TRes>
      get question =>
          CopyWith$Query$Treatments$customer$treatments$feedback$question.stub(
              _res);
}

class Query$Treatments$customer$treatments$feedback$question {
  Query$Treatments$customer$treatments$feedback$question({
    required this.id,
    required this.text,
    required this.expectedType,
    this.$__typename = 'TreatmentFeedbackQuestion',
  });

  factory Query$Treatments$customer$treatments$feedback$question.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$text = json['text'];
    final l$expectedType = json['expectedType'];
    final l$$__typename = json['__typename'];
    return Query$Treatments$customer$treatments$feedback$question(
      id: (l$id as String),
      text: (l$text as String),
      expectedType: fromJson$Enum$TreatmentFeedbackQuestionExpectedType(
          (l$expectedType as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String text;

  final Enum$TreatmentFeedbackQuestionExpectedType expectedType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$text = text;
    _resultData['text'] = l$text;
    final l$expectedType = expectedType;
    _resultData['expectedType'] =
        toJson$Enum$TreatmentFeedbackQuestionExpectedType(l$expectedType);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$text = text;
    final l$expectedType = expectedType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$text,
      l$expectedType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Treatments$customer$treatments$feedback$question) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$text = text;
    final lOther$text = other.text;
    if (l$text != lOther$text) {
      return false;
    }
    final l$expectedType = expectedType;
    final lOther$expectedType = other.expectedType;
    if (l$expectedType != lOther$expectedType) {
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

extension UtilityExtension$Query$Treatments$customer$treatments$feedback$question
    on Query$Treatments$customer$treatments$feedback$question {
  CopyWith$Query$Treatments$customer$treatments$feedback$question<
          Query$Treatments$customer$treatments$feedback$question>
      get copyWith =>
          CopyWith$Query$Treatments$customer$treatments$feedback$question(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Treatments$customer$treatments$feedback$question<
    TRes> {
  factory CopyWith$Query$Treatments$customer$treatments$feedback$question(
    Query$Treatments$customer$treatments$feedback$question instance,
    TRes Function(Query$Treatments$customer$treatments$feedback$question) then,
  ) = _CopyWithImpl$Query$Treatments$customer$treatments$feedback$question;

  factory CopyWith$Query$Treatments$customer$treatments$feedback$question.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback$question;

  TRes call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Treatments$customer$treatments$feedback$question<TRes>
    implements
        CopyWith$Query$Treatments$customer$treatments$feedback$question<TRes> {
  _CopyWithImpl$Query$Treatments$customer$treatments$feedback$question(
    this._instance,
    this._then,
  );

  final Query$Treatments$customer$treatments$feedback$question _instance;

  final TRes Function(Query$Treatments$customer$treatments$feedback$question)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? text = _undefined,
    Object? expectedType = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments$customer$treatments$feedback$question(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        text: text == _undefined || text == null
            ? _instance.text
            : (text as String),
        expectedType: expectedType == _undefined || expectedType == null
            ? _instance.expectedType
            : (expectedType as Enum$TreatmentFeedbackQuestionExpectedType),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback$question<
        TRes>
    implements
        CopyWith$Query$Treatments$customer$treatments$feedback$question<TRes> {
  _CopyWithStubImpl$Query$Treatments$customer$treatments$feedback$question(
      this._res);

  TRes _res;

  call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  }) =>
      _res;
}

class Query$Treatments$customer$treatments$session {
  Query$Treatments$customer$treatments$session({
    required this.id,
    required this.startedAt,
    this.finishedAt,
    this.$__typename = 'TreatmentSession',
  });

  factory Query$Treatments$customer$treatments$session.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$startedAt = json['startedAt'];
    final l$finishedAt = json['finishedAt'];
    final l$$__typename = json['__typename'];
    return Query$Treatments$customer$treatments$session(
      id: (l$id as String),
      startedAt: (l$startedAt as String),
      finishedAt: (l$finishedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String startedAt;

  final String? finishedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$startedAt = startedAt;
    _resultData['startedAt'] = l$startedAt;
    final l$finishedAt = finishedAt;
    _resultData['finishedAt'] = l$finishedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$startedAt = startedAt;
    final l$finishedAt = finishedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$startedAt,
      l$finishedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Treatments$customer$treatments$session) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$startedAt = startedAt;
    final lOther$startedAt = other.startedAt;
    if (l$startedAt != lOther$startedAt) {
      return false;
    }
    final l$finishedAt = finishedAt;
    final lOther$finishedAt = other.finishedAt;
    if (l$finishedAt != lOther$finishedAt) {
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

extension UtilityExtension$Query$Treatments$customer$treatments$session
    on Query$Treatments$customer$treatments$session {
  CopyWith$Query$Treatments$customer$treatments$session<
          Query$Treatments$customer$treatments$session>
      get copyWith => CopyWith$Query$Treatments$customer$treatments$session(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Treatments$customer$treatments$session<TRes> {
  factory CopyWith$Query$Treatments$customer$treatments$session(
    Query$Treatments$customer$treatments$session instance,
    TRes Function(Query$Treatments$customer$treatments$session) then,
  ) = _CopyWithImpl$Query$Treatments$customer$treatments$session;

  factory CopyWith$Query$Treatments$customer$treatments$session.stub(TRes res) =
      _CopyWithStubImpl$Query$Treatments$customer$treatments$session;

  TRes call({
    String? id,
    String? startedAt,
    String? finishedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Treatments$customer$treatments$session<TRes>
    implements CopyWith$Query$Treatments$customer$treatments$session<TRes> {
  _CopyWithImpl$Query$Treatments$customer$treatments$session(
    this._instance,
    this._then,
  );

  final Query$Treatments$customer$treatments$session _instance;

  final TRes Function(Query$Treatments$customer$treatments$session) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? startedAt = _undefined,
    Object? finishedAt = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Treatments$customer$treatments$session(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        startedAt: startedAt == _undefined || startedAt == null
            ? _instance.startedAt
            : (startedAt as String),
        finishedAt: finishedAt == _undefined
            ? _instance.finishedAt
            : (finishedAt as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$Treatments$customer$treatments$session<TRes>
    implements CopyWith$Query$Treatments$customer$treatments$session<TRes> {
  _CopyWithStubImpl$Query$Treatments$customer$treatments$session(this._res);

  TRes _res;

  call({
    String? id,
    String? startedAt,
    String? finishedAt,
    String? $__typename,
  }) =>
      _res;
}
