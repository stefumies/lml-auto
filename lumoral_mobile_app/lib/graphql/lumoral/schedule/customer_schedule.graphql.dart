import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$CustomerSchedule {
  Query$CustomerSchedule({
    required this.customer,
    required this.scheduleRecommendations,
    this.$__typename = 'Query',
  });

  factory Query$CustomerSchedule.fromJson(Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$scheduleRecommendations = json['scheduleRecommendations'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule(
      customer: Query$CustomerSchedule$customer.fromJson(
          (l$customer as Map<String, dynamic>)),
      scheduleRecommendations: (l$scheduleRecommendations as List<dynamic>)
          .map((e) => Query$CustomerSchedule$scheduleRecommendations.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$CustomerSchedule$customer customer;

  final List<Query$CustomerSchedule$scheduleRecommendations>
      scheduleRecommendations;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customer = customer;
    _resultData['customer'] = l$customer.toJson();
    final l$scheduleRecommendations = scheduleRecommendations;
    _resultData['scheduleRecommendations'] =
        l$scheduleRecommendations.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customer = customer;
    final l$scheduleRecommendations = scheduleRecommendations;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customer,
      Object.hashAll(l$scheduleRecommendations.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$CustomerSchedule) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
      return false;
    }
    final l$scheduleRecommendations = scheduleRecommendations;
    final lOther$scheduleRecommendations = other.scheduleRecommendations;
    if (l$scheduleRecommendations.length !=
        lOther$scheduleRecommendations.length) {
      return false;
    }
    for (int i = 0; i < l$scheduleRecommendations.length; i++) {
      final l$scheduleRecommendations$entry = l$scheduleRecommendations[i];
      final lOther$scheduleRecommendations$entry =
          lOther$scheduleRecommendations[i];
      if (l$scheduleRecommendations$entry !=
          lOther$scheduleRecommendations$entry) {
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

extension UtilityExtension$Query$CustomerSchedule on Query$CustomerSchedule {
  CopyWith$Query$CustomerSchedule<Query$CustomerSchedule> get copyWith =>
      CopyWith$Query$CustomerSchedule(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$CustomerSchedule<TRes> {
  factory CopyWith$Query$CustomerSchedule(
    Query$CustomerSchedule instance,
    TRes Function(Query$CustomerSchedule) then,
  ) = _CopyWithImpl$Query$CustomerSchedule;

  factory CopyWith$Query$CustomerSchedule.stub(TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule;

  TRes call({
    Query$CustomerSchedule$customer? customer,
    List<Query$CustomerSchedule$scheduleRecommendations>?
        scheduleRecommendations,
    String? $__typename,
  });
  CopyWith$Query$CustomerSchedule$customer<TRes> get customer;
  TRes scheduleRecommendations(
      Iterable<Query$CustomerSchedule$scheduleRecommendations> Function(
              Iterable<
                  CopyWith$Query$CustomerSchedule$scheduleRecommendations<
                      Query$CustomerSchedule$scheduleRecommendations>>)
          _fn);
}

class _CopyWithImpl$Query$CustomerSchedule<TRes>
    implements CopyWith$Query$CustomerSchedule<TRes> {
  _CopyWithImpl$Query$CustomerSchedule(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule _instance;

  final TRes Function(Query$CustomerSchedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? scheduleRecommendations = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Query$CustomerSchedule$customer),
        scheduleRecommendations: scheduleRecommendations == _undefined ||
                scheduleRecommendations == null
            ? _instance.scheduleRecommendations
            : (scheduleRecommendations
                as List<Query$CustomerSchedule$scheduleRecommendations>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$CustomerSchedule$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Query$CustomerSchedule$customer(
        local$customer, (e) => call(customer: e));
  }

  TRes scheduleRecommendations(
          Iterable<Query$CustomerSchedule$scheduleRecommendations> Function(
                  Iterable<
                      CopyWith$Query$CustomerSchedule$scheduleRecommendations<
                          Query$CustomerSchedule$scheduleRecommendations>>)
              _fn) =>
      call(
          scheduleRecommendations: _fn(_instance.scheduleRecommendations.map(
              (e) => CopyWith$Query$CustomerSchedule$scheduleRecommendations(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$CustomerSchedule<TRes>
    implements CopyWith$Query$CustomerSchedule<TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule(this._res);

  TRes _res;

  call({
    Query$CustomerSchedule$customer? customer,
    List<Query$CustomerSchedule$scheduleRecommendations>?
        scheduleRecommendations,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$CustomerSchedule$customer<TRes> get customer =>
      CopyWith$Query$CustomerSchedule$customer.stub(_res);

  scheduleRecommendations(_fn) => _res;
}

const documentNodeQueryCustomerSchedule = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'CustomerSchedule'),
    variableDefinitions: [],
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
            name: NameNode(value: 'email'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'fullName'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'languageCode'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'schedule'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'daysWithTime'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'dayOfWeek'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'hour'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'minute'),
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
        name: NameNode(value: 'scheduleRecommendations'),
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
            name: NameNode(value: 'title'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'daysWithTime'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'hour'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'minute'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'dayOfWeek'),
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
Query$CustomerSchedule _parserFn$Query$CustomerSchedule(
        Map<String, dynamic> data) =>
    Query$CustomerSchedule.fromJson(data);
typedef OnQueryComplete$Query$CustomerSchedule = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$CustomerSchedule?,
);

class Options$Query$CustomerSchedule
    extends graphql.QueryOptions<Query$CustomerSchedule> {
  Options$Query$CustomerSchedule({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$CustomerSchedule? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$CustomerSchedule? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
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
                    data == null
                        ? null
                        : _parserFn$Query$CustomerSchedule(data),
                  ),
          onError: onError,
          document: documentNodeQueryCustomerSchedule,
          parserFn: _parserFn$Query$CustomerSchedule,
        );

  final OnQueryComplete$Query$CustomerSchedule? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$CustomerSchedule
    extends graphql.WatchQueryOptions<Query$CustomerSchedule> {
  WatchOptions$Query$CustomerSchedule({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$CustomerSchedule? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQueryCustomerSchedule,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$CustomerSchedule,
        );
}

class FetchMoreOptions$Query$CustomerSchedule extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$CustomerSchedule(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryCustomerSchedule,
        );
}

extension ClientExtension$Query$CustomerSchedule on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$CustomerSchedule>> query$CustomerSchedule(
          [Options$Query$CustomerSchedule? options]) async =>
      await this.query(options ?? Options$Query$CustomerSchedule());

  graphql.ObservableQuery<Query$CustomerSchedule> watchQuery$CustomerSchedule(
          [WatchOptions$Query$CustomerSchedule? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$CustomerSchedule());

  void writeQuery$CustomerSchedule({
    required Query$CustomerSchedule data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQueryCustomerSchedule)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$CustomerSchedule? readQuery$CustomerSchedule({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQueryCustomerSchedule)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$CustomerSchedule.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$CustomerSchedule>
    useQuery$CustomerSchedule([Options$Query$CustomerSchedule? options]) =>
        graphql_flutter.useQuery(options ?? Options$Query$CustomerSchedule());
graphql.ObservableQuery<Query$CustomerSchedule> useWatchQuery$CustomerSchedule(
        [WatchOptions$Query$CustomerSchedule? options]) =>
    graphql_flutter
        .useWatchQuery(options ?? WatchOptions$Query$CustomerSchedule());

class Query$CustomerSchedule$Widget
    extends graphql_flutter.Query<Query$CustomerSchedule> {
  Query$CustomerSchedule$Widget({
    widgets.Key? key,
    Options$Query$CustomerSchedule? options,
    required graphql_flutter.QueryBuilder<Query$CustomerSchedule> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$CustomerSchedule(),
          builder: builder,
        );
}

class Query$CustomerSchedule$customer {
  Query$CustomerSchedule$customer({
    required this.id,
    required this.email,
    required this.fullName,
    required this.languageCode,
    this.schedule,
    this.$__typename = 'Customer',
  });

  factory Query$CustomerSchedule$customer.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$fullName = json['fullName'];
    final l$languageCode = json['languageCode'];
    final l$schedule = json['schedule'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule$customer(
      id: (l$id as String),
      email: (l$email as String),
      fullName: (l$fullName as String),
      languageCode: fromJson$Enum$LanguageCode((l$languageCode as String)),
      schedule: l$schedule == null
          ? null
          : Query$CustomerSchedule$customer$schedule.fromJson(
              (l$schedule as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String fullName;

  final Enum$LanguageCode languageCode;

  final Query$CustomerSchedule$customer$schedule? schedule;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$fullName = fullName;
    _resultData['fullName'] = l$fullName;
    final l$languageCode = languageCode;
    _resultData['languageCode'] = toJson$Enum$LanguageCode(l$languageCode);
    final l$schedule = schedule;
    _resultData['schedule'] = l$schedule?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$fullName = fullName;
    final l$languageCode = languageCode;
    final l$schedule = schedule;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$fullName,
      l$languageCode,
      l$schedule,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$CustomerSchedule$customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$schedule = schedule;
    final lOther$schedule = other.schedule;
    if (l$schedule != lOther$schedule) {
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

extension UtilityExtension$Query$CustomerSchedule$customer
    on Query$CustomerSchedule$customer {
  CopyWith$Query$CustomerSchedule$customer<Query$CustomerSchedule$customer>
      get copyWith => CopyWith$Query$CustomerSchedule$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$CustomerSchedule$customer<TRes> {
  factory CopyWith$Query$CustomerSchedule$customer(
    Query$CustomerSchedule$customer instance,
    TRes Function(Query$CustomerSchedule$customer) then,
  ) = _CopyWithImpl$Query$CustomerSchedule$customer;

  factory CopyWith$Query$CustomerSchedule$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule$customer;

  TRes call({
    String? id,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    Query$CustomerSchedule$customer$schedule? schedule,
    String? $__typename,
  });
  CopyWith$Query$CustomerSchedule$customer$schedule<TRes> get schedule;
}

class _CopyWithImpl$Query$CustomerSchedule$customer<TRes>
    implements CopyWith$Query$CustomerSchedule$customer<TRes> {
  _CopyWithImpl$Query$CustomerSchedule$customer(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule$customer _instance;

  final TRes Function(Query$CustomerSchedule$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? fullName = _undefined,
    Object? languageCode = _undefined,
    Object? schedule = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        fullName: fullName == _undefined || fullName == null
            ? _instance.fullName
            : (fullName as String),
        languageCode: languageCode == _undefined || languageCode == null
            ? _instance.languageCode
            : (languageCode as Enum$LanguageCode),
        schedule: schedule == _undefined
            ? _instance.schedule
            : (schedule as Query$CustomerSchedule$customer$schedule?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$CustomerSchedule$customer$schedule<TRes> get schedule {
    final local$schedule = _instance.schedule;
    return local$schedule == null
        ? CopyWith$Query$CustomerSchedule$customer$schedule.stub(
            _then(_instance))
        : CopyWith$Query$CustomerSchedule$customer$schedule(
            local$schedule, (e) => call(schedule: e));
  }
}

class _CopyWithStubImpl$Query$CustomerSchedule$customer<TRes>
    implements CopyWith$Query$CustomerSchedule$customer<TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule$customer(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    Query$CustomerSchedule$customer$schedule? schedule,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$CustomerSchedule$customer$schedule<TRes> get schedule =>
      CopyWith$Query$CustomerSchedule$customer$schedule.stub(_res);
}

class Query$CustomerSchedule$customer$schedule {
  Query$CustomerSchedule$customer$schedule({
    required this.daysWithTime,
    this.$__typename = 'Schedule',
  });

  factory Query$CustomerSchedule$customer$schedule.fromJson(
      Map<String, dynamic> json) {
    final l$daysWithTime = json['daysWithTime'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule$customer$schedule(
      daysWithTime: (l$daysWithTime as List<dynamic>)
          .map((e) =>
              Query$CustomerSchedule$customer$schedule$daysWithTime.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$CustomerSchedule$customer$schedule$daysWithTime>
      daysWithTime;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$daysWithTime = daysWithTime;
    _resultData['daysWithTime'] =
        l$daysWithTime.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$daysWithTime = daysWithTime;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$daysWithTime.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$CustomerSchedule$customer$schedule) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$daysWithTime = daysWithTime;
    final lOther$daysWithTime = other.daysWithTime;
    if (l$daysWithTime.length != lOther$daysWithTime.length) {
      return false;
    }
    for (int i = 0; i < l$daysWithTime.length; i++) {
      final l$daysWithTime$entry = l$daysWithTime[i];
      final lOther$daysWithTime$entry = lOther$daysWithTime[i];
      if (l$daysWithTime$entry != lOther$daysWithTime$entry) {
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

extension UtilityExtension$Query$CustomerSchedule$customer$schedule
    on Query$CustomerSchedule$customer$schedule {
  CopyWith$Query$CustomerSchedule$customer$schedule<
          Query$CustomerSchedule$customer$schedule>
      get copyWith => CopyWith$Query$CustomerSchedule$customer$schedule(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$CustomerSchedule$customer$schedule<TRes> {
  factory CopyWith$Query$CustomerSchedule$customer$schedule(
    Query$CustomerSchedule$customer$schedule instance,
    TRes Function(Query$CustomerSchedule$customer$schedule) then,
  ) = _CopyWithImpl$Query$CustomerSchedule$customer$schedule;

  factory CopyWith$Query$CustomerSchedule$customer$schedule.stub(TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule;

  TRes call({
    List<Query$CustomerSchedule$customer$schedule$daysWithTime>? daysWithTime,
    String? $__typename,
  });
  TRes daysWithTime(
      Iterable<Query$CustomerSchedule$customer$schedule$daysWithTime> Function(
              Iterable<
                  CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<
                      Query$CustomerSchedule$customer$schedule$daysWithTime>>)
          _fn);
}

class _CopyWithImpl$Query$CustomerSchedule$customer$schedule<TRes>
    implements CopyWith$Query$CustomerSchedule$customer$schedule<TRes> {
  _CopyWithImpl$Query$CustomerSchedule$customer$schedule(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule$customer$schedule _instance;

  final TRes Function(Query$CustomerSchedule$customer$schedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? daysWithTime = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule$customer$schedule(
        daysWithTime: daysWithTime == _undefined || daysWithTime == null
            ? _instance.daysWithTime
            : (daysWithTime
                as List<Query$CustomerSchedule$customer$schedule$daysWithTime>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes daysWithTime(
          Iterable<Query$CustomerSchedule$customer$schedule$daysWithTime> Function(
                  Iterable<
                      CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<
                          Query$CustomerSchedule$customer$schedule$daysWithTime>>)
              _fn) =>
      call(
          daysWithTime: _fn(_instance.daysWithTime.map((e) =>
              CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule<TRes>
    implements CopyWith$Query$CustomerSchedule$customer$schedule<TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule(this._res);

  TRes _res;

  call({
    List<Query$CustomerSchedule$customer$schedule$daysWithTime>? daysWithTime,
    String? $__typename,
  }) =>
      _res;

  daysWithTime(_fn) => _res;
}

class Query$CustomerSchedule$customer$schedule$daysWithTime {
  Query$CustomerSchedule$customer$schedule$daysWithTime({
    required this.dayOfWeek,
    required this.hour,
    required this.minute,
    this.$__typename = 'ScheduleDayWithTime',
  });

  factory Query$CustomerSchedule$customer$schedule$daysWithTime.fromJson(
      Map<String, dynamic> json) {
    final l$dayOfWeek = json['dayOfWeek'];
    final l$hour = json['hour'];
    final l$minute = json['minute'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule$customer$schedule$daysWithTime(
      dayOfWeek: (l$dayOfWeek as int),
      hour: (l$hour as int),
      minute: (l$minute as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int dayOfWeek;

  final int hour;

  final int minute;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$dayOfWeek = dayOfWeek;
    _resultData['dayOfWeek'] = l$dayOfWeek;
    final l$hour = hour;
    _resultData['hour'] = l$hour;
    final l$minute = minute;
    _resultData['minute'] = l$minute;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$dayOfWeek = dayOfWeek;
    final l$hour = hour;
    final l$minute = minute;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$dayOfWeek,
      l$hour,
      l$minute,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$CustomerSchedule$customer$schedule$daysWithTime) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dayOfWeek = dayOfWeek;
    final lOther$dayOfWeek = other.dayOfWeek;
    if (l$dayOfWeek != lOther$dayOfWeek) {
      return false;
    }
    final l$hour = hour;
    final lOther$hour = other.hour;
    if (l$hour != lOther$hour) {
      return false;
    }
    final l$minute = minute;
    final lOther$minute = other.minute;
    if (l$minute != lOther$minute) {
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

extension UtilityExtension$Query$CustomerSchedule$customer$schedule$daysWithTime
    on Query$CustomerSchedule$customer$schedule$daysWithTime {
  CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<
          Query$CustomerSchedule$customer$schedule$daysWithTime>
      get copyWith =>
          CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<
    TRes> {
  factory CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime(
    Query$CustomerSchedule$customer$schedule$daysWithTime instance,
    TRes Function(Query$CustomerSchedule$customer$schedule$daysWithTime) then,
  ) = _CopyWithImpl$Query$CustomerSchedule$customer$schedule$daysWithTime;

  factory CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime.stub(
          TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule$daysWithTime;

  TRes call({
    int? dayOfWeek,
    int? hour,
    int? minute,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$CustomerSchedule$customer$schedule$daysWithTime<TRes>
    implements
        CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<TRes> {
  _CopyWithImpl$Query$CustomerSchedule$customer$schedule$daysWithTime(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule$customer$schedule$daysWithTime _instance;

  final TRes Function(Query$CustomerSchedule$customer$schedule$daysWithTime)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dayOfWeek = _undefined,
    Object? hour = _undefined,
    Object? minute = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule$customer$schedule$daysWithTime(
        dayOfWeek: dayOfWeek == _undefined || dayOfWeek == null
            ? _instance.dayOfWeek
            : (dayOfWeek as int),
        hour:
            hour == _undefined || hour == null ? _instance.hour : (hour as int),
        minute: minute == _undefined || minute == null
            ? _instance.minute
            : (minute as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule$daysWithTime<
        TRes>
    implements
        CopyWith$Query$CustomerSchedule$customer$schedule$daysWithTime<TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule$customer$schedule$daysWithTime(
      this._res);

  TRes _res;

  call({
    int? dayOfWeek,
    int? hour,
    int? minute,
    String? $__typename,
  }) =>
      _res;
}

class Query$CustomerSchedule$scheduleRecommendations {
  Query$CustomerSchedule$scheduleRecommendations({
    required this.id,
    required this.title,
    required this.daysWithTime,
    this.$__typename = 'ScheduleRecommendation',
  });

  factory Query$CustomerSchedule$scheduleRecommendations.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$daysWithTime = json['daysWithTime'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule$scheduleRecommendations(
      id: (l$id as String),
      title: (l$title as String),
      daysWithTime: (l$daysWithTime as List<dynamic>)
          .map((e) =>
              Query$CustomerSchedule$scheduleRecommendations$daysWithTime
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String title;

  final List<Query$CustomerSchedule$scheduleRecommendations$daysWithTime>
      daysWithTime;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$daysWithTime = daysWithTime;
    _resultData['daysWithTime'] =
        l$daysWithTime.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$daysWithTime = daysWithTime;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      Object.hashAll(l$daysWithTime.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$CustomerSchedule$scheduleRecommendations) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$daysWithTime = daysWithTime;
    final lOther$daysWithTime = other.daysWithTime;
    if (l$daysWithTime.length != lOther$daysWithTime.length) {
      return false;
    }
    for (int i = 0; i < l$daysWithTime.length; i++) {
      final l$daysWithTime$entry = l$daysWithTime[i];
      final lOther$daysWithTime$entry = lOther$daysWithTime[i];
      if (l$daysWithTime$entry != lOther$daysWithTime$entry) {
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

extension UtilityExtension$Query$CustomerSchedule$scheduleRecommendations
    on Query$CustomerSchedule$scheduleRecommendations {
  CopyWith$Query$CustomerSchedule$scheduleRecommendations<
          Query$CustomerSchedule$scheduleRecommendations>
      get copyWith => CopyWith$Query$CustomerSchedule$scheduleRecommendations(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$CustomerSchedule$scheduleRecommendations<TRes> {
  factory CopyWith$Query$CustomerSchedule$scheduleRecommendations(
    Query$CustomerSchedule$scheduleRecommendations instance,
    TRes Function(Query$CustomerSchedule$scheduleRecommendations) then,
  ) = _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations;

  factory CopyWith$Query$CustomerSchedule$scheduleRecommendations.stub(
          TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations;

  TRes call({
    String? id,
    String? title,
    List<Query$CustomerSchedule$scheduleRecommendations$daysWithTime>?
        daysWithTime,
    String? $__typename,
  });
  TRes daysWithTime(
      Iterable<Query$CustomerSchedule$scheduleRecommendations$daysWithTime> Function(
              Iterable<
                  CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
                      Query$CustomerSchedule$scheduleRecommendations$daysWithTime>>)
          _fn);
}

class _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations<TRes>
    implements CopyWith$Query$CustomerSchedule$scheduleRecommendations<TRes> {
  _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule$scheduleRecommendations _instance;

  final TRes Function(Query$CustomerSchedule$scheduleRecommendations) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? daysWithTime = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule$scheduleRecommendations(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        daysWithTime: daysWithTime == _undefined || daysWithTime == null
            ? _instance.daysWithTime
            : (daysWithTime as List<
                Query$CustomerSchedule$scheduleRecommendations$daysWithTime>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes daysWithTime(
          Iterable<Query$CustomerSchedule$scheduleRecommendations$daysWithTime> Function(
                  Iterable<
                      CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
                          Query$CustomerSchedule$scheduleRecommendations$daysWithTime>>)
              _fn) =>
      call(
          daysWithTime: _fn(_instance.daysWithTime.map((e) =>
              CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations<TRes>
    implements CopyWith$Query$CustomerSchedule$scheduleRecommendations<TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    List<Query$CustomerSchedule$scheduleRecommendations$daysWithTime>?
        daysWithTime,
    String? $__typename,
  }) =>
      _res;

  daysWithTime(_fn) => _res;
}

class Query$CustomerSchedule$scheduleRecommendations$daysWithTime {
  Query$CustomerSchedule$scheduleRecommendations$daysWithTime({
    required this.hour,
    required this.minute,
    required this.dayOfWeek,
    this.$__typename = 'ScheduleDayWithTime',
  });

  factory Query$CustomerSchedule$scheduleRecommendations$daysWithTime.fromJson(
      Map<String, dynamic> json) {
    final l$hour = json['hour'];
    final l$minute = json['minute'];
    final l$dayOfWeek = json['dayOfWeek'];
    final l$$__typename = json['__typename'];
    return Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
      hour: (l$hour as int),
      minute: (l$minute as int),
      dayOfWeek: (l$dayOfWeek as int),
      $__typename: (l$$__typename as String),
    );
  }

  final int hour;

  final int minute;

  final int dayOfWeek;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$hour = hour;
    _resultData['hour'] = l$hour;
    final l$minute = minute;
    _resultData['minute'] = l$minute;
    final l$dayOfWeek = dayOfWeek;
    _resultData['dayOfWeek'] = l$dayOfWeek;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$hour = hour;
    final l$minute = minute;
    final l$dayOfWeek = dayOfWeek;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$hour,
      l$minute,
      l$dayOfWeek,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$CustomerSchedule$scheduleRecommendations$daysWithTime) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$hour = hour;
    final lOther$hour = other.hour;
    if (l$hour != lOther$hour) {
      return false;
    }
    final l$minute = minute;
    final lOther$minute = other.minute;
    if (l$minute != lOther$minute) {
      return false;
    }
    final l$dayOfWeek = dayOfWeek;
    final lOther$dayOfWeek = other.dayOfWeek;
    if (l$dayOfWeek != lOther$dayOfWeek) {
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

extension UtilityExtension$Query$CustomerSchedule$scheduleRecommendations$daysWithTime
    on Query$CustomerSchedule$scheduleRecommendations$daysWithTime {
  CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
          Query$CustomerSchedule$scheduleRecommendations$daysWithTime>
      get copyWith =>
          CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
    TRes> {
  factory CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
    Query$CustomerSchedule$scheduleRecommendations$daysWithTime instance,
    TRes Function(Query$CustomerSchedule$scheduleRecommendations$daysWithTime)
        then,
  ) = _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime;

  factory CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime.stub(
          TRes res) =
      _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime;

  TRes call({
    int? hour,
    int? minute,
    int? dayOfWeek,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
        TRes>
    implements
        CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
            TRes> {
  _CopyWithImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
    this._instance,
    this._then,
  );

  final Query$CustomerSchedule$scheduleRecommendations$daysWithTime _instance;

  final TRes Function(
      Query$CustomerSchedule$scheduleRecommendations$daysWithTime) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? hour = _undefined,
    Object? minute = _undefined,
    Object? dayOfWeek = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
        hour:
            hour == _undefined || hour == null ? _instance.hour : (hour as int),
        minute: minute == _undefined || minute == null
            ? _instance.minute
            : (minute as int),
        dayOfWeek: dayOfWeek == _undefined || dayOfWeek == null
            ? _instance.dayOfWeek
            : (dayOfWeek as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
        TRes>
    implements
        CopyWith$Query$CustomerSchedule$scheduleRecommendations$daysWithTime<
            TRes> {
  _CopyWithStubImpl$Query$CustomerSchedule$scheduleRecommendations$daysWithTime(
      this._res);

  TRes _res;

  call({
    int? hour,
    int? minute,
    int? dayOfWeek,
    String? $__typename,
  }) =>
      _res;
}
