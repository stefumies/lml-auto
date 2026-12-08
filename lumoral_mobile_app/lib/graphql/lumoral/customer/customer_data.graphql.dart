import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$Customer {
  Query$Customer({
    required this.customer,
    this.$__typename = 'Query',
  });

  factory Query$Customer.fromJson(Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Query$Customer(
      customer: Query$Customer$customer.fromJson(
          (l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Customer$customer customer;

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
    if (!(other is Query$Customer) || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$Customer on Query$Customer {
  CopyWith$Query$Customer<Query$Customer> get copyWith =>
      CopyWith$Query$Customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Customer<TRes> {
  factory CopyWith$Query$Customer(
    Query$Customer instance,
    TRes Function(Query$Customer) then,
  ) = _CopyWithImpl$Query$Customer;

  factory CopyWith$Query$Customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer;

  TRes call({
    Query$Customer$customer? customer,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer<TRes> get customer;
}

class _CopyWithImpl$Query$Customer<TRes>
    implements CopyWith$Query$Customer<TRes> {
  _CopyWithImpl$Query$Customer(
    this._instance,
    this._then,
  );

  final Query$Customer _instance;

  final TRes Function(Query$Customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Query$Customer$customer),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Query$Customer$customer(
        local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Query$Customer<TRes>
    implements CopyWith$Query$Customer<TRes> {
  _CopyWithStubImpl$Query$Customer(this._res);

  TRes _res;

  call({
    Query$Customer$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer<TRes> get customer =>
      CopyWith$Query$Customer$customer.stub(_res);
}

const documentNodeQueryCustomer = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'Customer'),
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
            name: NameNode(value: 'deviceSerialNumber'),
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
            name: NameNode(value: 'latestDoneTreatment'),
            alias: null,
            arguments: [],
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
                name: NameNode(value: 'feedback'),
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
Query$Customer _parserFn$Query$Customer(Map<String, dynamic> data) =>
    Query$Customer.fromJson(data);
typedef OnQueryComplete$Query$Customer = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$Customer?,
);

class Options$Query$Customer extends graphql.QueryOptions<Query$Customer> {
  Options$Query$Customer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Customer? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Customer? onComplete,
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
                    data == null ? null : _parserFn$Query$Customer(data),
                  ),
          onError: onError,
          document: documentNodeQueryCustomer,
          parserFn: _parserFn$Query$Customer,
        );

  final OnQueryComplete$Query$Customer? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$Customer
    extends graphql.WatchQueryOptions<Query$Customer> {
  WatchOptions$Query$Customer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Customer? typedOptimisticResult,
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
          document: documentNodeQueryCustomer,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$Customer,
        );
}

class FetchMoreOptions$Query$Customer extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Customer({required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryCustomer,
        );
}

extension ClientExtension$Query$Customer on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Customer>> query$Customer(
          [Options$Query$Customer? options]) async =>
      await this.query(options ?? Options$Query$Customer());

  graphql.ObservableQuery<Query$Customer> watchQuery$Customer(
          [WatchOptions$Query$Customer? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$Customer());

  void writeQuery$Customer({
    required Query$Customer data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation: graphql.Operation(document: documentNodeQueryCustomer)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Customer? readQuery$Customer({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryCustomer)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Customer.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Customer> useQuery$Customer(
        [Options$Query$Customer? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$Customer());
graphql.ObservableQuery<Query$Customer> useWatchQuery$Customer(
        [WatchOptions$Query$Customer? options]) =>
    graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$Customer());

class Query$Customer$Widget extends graphql_flutter.Query<Query$Customer> {
  Query$Customer$Widget({
    widgets.Key? key,
    Options$Query$Customer? options,
    required graphql_flutter.QueryBuilder<Query$Customer> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$Customer(),
          builder: builder,
        );
}

class Query$Customer$customer {
  Query$Customer$customer({
    required this.id,
    required this.email,
    required this.fullName,
    this.deviceSerialNumber,
    required this.languageCode,
    this.schedule,
    this.latestDoneTreatment,
    this.$__typename = 'Customer',
  });

  factory Query$Customer$customer.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$fullName = json['fullName'];
    final l$deviceSerialNumber = json['deviceSerialNumber'];
    final l$languageCode = json['languageCode'];
    final l$schedule = json['schedule'];
    final l$latestDoneTreatment = json['latestDoneTreatment'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer(
      id: (l$id as String),
      email: (l$email as String),
      fullName: (l$fullName as String),
      deviceSerialNumber: (l$deviceSerialNumber as String?),
      languageCode: fromJson$Enum$LanguageCode((l$languageCode as String)),
      schedule: l$schedule == null
          ? null
          : Query$Customer$customer$schedule.fromJson(
              (l$schedule as Map<String, dynamic>)),
      latestDoneTreatment: l$latestDoneTreatment == null
          ? null
          : Query$Customer$customer$latestDoneTreatment.fromJson(
              (l$latestDoneTreatment as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String fullName;

  final String? deviceSerialNumber;

  final Enum$LanguageCode languageCode;

  final Query$Customer$customer$schedule? schedule;

  final Query$Customer$customer$latestDoneTreatment? latestDoneTreatment;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$fullName = fullName;
    _resultData['fullName'] = l$fullName;
    final l$deviceSerialNumber = deviceSerialNumber;
    _resultData['deviceSerialNumber'] = l$deviceSerialNumber;
    final l$languageCode = languageCode;
    _resultData['languageCode'] = toJson$Enum$LanguageCode(l$languageCode);
    final l$schedule = schedule;
    _resultData['schedule'] = l$schedule?.toJson();
    final l$latestDoneTreatment = latestDoneTreatment;
    _resultData['latestDoneTreatment'] = l$latestDoneTreatment?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$fullName = fullName;
    final l$deviceSerialNumber = deviceSerialNumber;
    final l$languageCode = languageCode;
    final l$schedule = schedule;
    final l$latestDoneTreatment = latestDoneTreatment;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$fullName,
      l$deviceSerialNumber,
      l$languageCode,
      l$schedule,
      l$latestDoneTreatment,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer) ||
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
    final l$deviceSerialNumber = deviceSerialNumber;
    final lOther$deviceSerialNumber = other.deviceSerialNumber;
    if (l$deviceSerialNumber != lOther$deviceSerialNumber) {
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
    final l$latestDoneTreatment = latestDoneTreatment;
    final lOther$latestDoneTreatment = other.latestDoneTreatment;
    if (l$latestDoneTreatment != lOther$latestDoneTreatment) {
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

extension UtilityExtension$Query$Customer$customer on Query$Customer$customer {
  CopyWith$Query$Customer$customer<Query$Customer$customer> get copyWith =>
      CopyWith$Query$Customer$customer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$Customer$customer<TRes> {
  factory CopyWith$Query$Customer$customer(
    Query$Customer$customer instance,
    TRes Function(Query$Customer$customer) then,
  ) = _CopyWithImpl$Query$Customer$customer;

  factory CopyWith$Query$Customer$customer.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer$customer;

  TRes call({
    String? id,
    String? email,
    String? fullName,
    String? deviceSerialNumber,
    Enum$LanguageCode? languageCode,
    Query$Customer$customer$schedule? schedule,
    Query$Customer$customer$latestDoneTreatment? latestDoneTreatment,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$schedule<TRes> get schedule;
  CopyWith$Query$Customer$customer$latestDoneTreatment<TRes>
      get latestDoneTreatment;
}

class _CopyWithImpl$Query$Customer$customer<TRes>
    implements CopyWith$Query$Customer$customer<TRes> {
  _CopyWithImpl$Query$Customer$customer(
    this._instance,
    this._then,
  );

  final Query$Customer$customer _instance;

  final TRes Function(Query$Customer$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? fullName = _undefined,
    Object? deviceSerialNumber = _undefined,
    Object? languageCode = _undefined,
    Object? schedule = _undefined,
    Object? latestDoneTreatment = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        fullName: fullName == _undefined || fullName == null
            ? _instance.fullName
            : (fullName as String),
        deviceSerialNumber: deviceSerialNumber == _undefined
            ? _instance.deviceSerialNumber
            : (deviceSerialNumber as String?),
        languageCode: languageCode == _undefined || languageCode == null
            ? _instance.languageCode
            : (languageCode as Enum$LanguageCode),
        schedule: schedule == _undefined
            ? _instance.schedule
            : (schedule as Query$Customer$customer$schedule?),
        latestDoneTreatment: latestDoneTreatment == _undefined
            ? _instance.latestDoneTreatment
            : (latestDoneTreatment
                as Query$Customer$customer$latestDoneTreatment?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$schedule<TRes> get schedule {
    final local$schedule = _instance.schedule;
    return local$schedule == null
        ? CopyWith$Query$Customer$customer$schedule.stub(_then(_instance))
        : CopyWith$Query$Customer$customer$schedule(
            local$schedule, (e) => call(schedule: e));
  }

  CopyWith$Query$Customer$customer$latestDoneTreatment<TRes>
      get latestDoneTreatment {
    final local$latestDoneTreatment = _instance.latestDoneTreatment;
    return local$latestDoneTreatment == null
        ? CopyWith$Query$Customer$customer$latestDoneTreatment.stub(
            _then(_instance))
        : CopyWith$Query$Customer$customer$latestDoneTreatment(
            local$latestDoneTreatment, (e) => call(latestDoneTreatment: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer<TRes>
    implements CopyWith$Query$Customer$customer<TRes> {
  _CopyWithStubImpl$Query$Customer$customer(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? fullName,
    String? deviceSerialNumber,
    Enum$LanguageCode? languageCode,
    Query$Customer$customer$schedule? schedule,
    Query$Customer$customer$latestDoneTreatment? latestDoneTreatment,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$schedule<TRes> get schedule =>
      CopyWith$Query$Customer$customer$schedule.stub(_res);

  CopyWith$Query$Customer$customer$latestDoneTreatment<TRes>
      get latestDoneTreatment =>
          CopyWith$Query$Customer$customer$latestDoneTreatment.stub(_res);
}

class Query$Customer$customer$schedule {
  Query$Customer$customer$schedule({
    required this.daysWithTime,
    this.$__typename = 'Schedule',
  });

  factory Query$Customer$customer$schedule.fromJson(Map<String, dynamic> json) {
    final l$daysWithTime = json['daysWithTime'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$schedule(
      daysWithTime: (l$daysWithTime as List<dynamic>)
          .map((e) => Query$Customer$customer$schedule$daysWithTime.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$Customer$customer$schedule$daysWithTime> daysWithTime;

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
    if (!(other is Query$Customer$customer$schedule) ||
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

extension UtilityExtension$Query$Customer$customer$schedule
    on Query$Customer$customer$schedule {
  CopyWith$Query$Customer$customer$schedule<Query$Customer$customer$schedule>
      get copyWith => CopyWith$Query$Customer$customer$schedule(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$schedule<TRes> {
  factory CopyWith$Query$Customer$customer$schedule(
    Query$Customer$customer$schedule instance,
    TRes Function(Query$Customer$customer$schedule) then,
  ) = _CopyWithImpl$Query$Customer$customer$schedule;

  factory CopyWith$Query$Customer$customer$schedule.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$schedule;

  TRes call({
    List<Query$Customer$customer$schedule$daysWithTime>? daysWithTime,
    String? $__typename,
  });
  TRes daysWithTime(
      Iterable<Query$Customer$customer$schedule$daysWithTime> Function(
              Iterable<
                  CopyWith$Query$Customer$customer$schedule$daysWithTime<
                      Query$Customer$customer$schedule$daysWithTime>>)
          _fn);
}

class _CopyWithImpl$Query$Customer$customer$schedule<TRes>
    implements CopyWith$Query$Customer$customer$schedule<TRes> {
  _CopyWithImpl$Query$Customer$customer$schedule(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$schedule _instance;

  final TRes Function(Query$Customer$customer$schedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? daysWithTime = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$schedule(
        daysWithTime: daysWithTime == _undefined || daysWithTime == null
            ? _instance.daysWithTime
            : (daysWithTime
                as List<Query$Customer$customer$schedule$daysWithTime>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes daysWithTime(
          Iterable<Query$Customer$customer$schedule$daysWithTime> Function(
                  Iterable<
                      CopyWith$Query$Customer$customer$schedule$daysWithTime<
                          Query$Customer$customer$schedule$daysWithTime>>)
              _fn) =>
      call(
          daysWithTime: _fn(_instance.daysWithTime.map(
              (e) => CopyWith$Query$Customer$customer$schedule$daysWithTime(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$Customer$customer$schedule<TRes>
    implements CopyWith$Query$Customer$customer$schedule<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$schedule(this._res);

  TRes _res;

  call({
    List<Query$Customer$customer$schedule$daysWithTime>? daysWithTime,
    String? $__typename,
  }) =>
      _res;

  daysWithTime(_fn) => _res;
}

class Query$Customer$customer$schedule$daysWithTime {
  Query$Customer$customer$schedule$daysWithTime({
    required this.dayOfWeek,
    required this.hour,
    required this.minute,
    this.$__typename = 'ScheduleDayWithTime',
  });

  factory Query$Customer$customer$schedule$daysWithTime.fromJson(
      Map<String, dynamic> json) {
    final l$dayOfWeek = json['dayOfWeek'];
    final l$hour = json['hour'];
    final l$minute = json['minute'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$schedule$daysWithTime(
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
    if (!(other is Query$Customer$customer$schedule$daysWithTime) ||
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

extension UtilityExtension$Query$Customer$customer$schedule$daysWithTime
    on Query$Customer$customer$schedule$daysWithTime {
  CopyWith$Query$Customer$customer$schedule$daysWithTime<
          Query$Customer$customer$schedule$daysWithTime>
      get copyWith => CopyWith$Query$Customer$customer$schedule$daysWithTime(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$schedule$daysWithTime<TRes> {
  factory CopyWith$Query$Customer$customer$schedule$daysWithTime(
    Query$Customer$customer$schedule$daysWithTime instance,
    TRes Function(Query$Customer$customer$schedule$daysWithTime) then,
  ) = _CopyWithImpl$Query$Customer$customer$schedule$daysWithTime;

  factory CopyWith$Query$Customer$customer$schedule$daysWithTime.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$schedule$daysWithTime;

  TRes call({
    int? dayOfWeek,
    int? hour,
    int? minute,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$schedule$daysWithTime<TRes>
    implements CopyWith$Query$Customer$customer$schedule$daysWithTime<TRes> {
  _CopyWithImpl$Query$Customer$customer$schedule$daysWithTime(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$schedule$daysWithTime _instance;

  final TRes Function(Query$Customer$customer$schedule$daysWithTime) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dayOfWeek = _undefined,
    Object? hour = _undefined,
    Object? minute = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$schedule$daysWithTime(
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

class _CopyWithStubImpl$Query$Customer$customer$schedule$daysWithTime<TRes>
    implements CopyWith$Query$Customer$customer$schedule$daysWithTime<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$schedule$daysWithTime(this._res);

  TRes _res;

  call({
    int? dayOfWeek,
    int? hour,
    int? minute,
    String? $__typename,
  }) =>
      _res;
}

class Query$Customer$customer$latestDoneTreatment {
  Query$Customer$customer$latestDoneTreatment({
    required this.date,
    this.session,
    required this.feedback,
    this.$__typename = 'Treatment',
  });

  factory Query$Customer$customer$latestDoneTreatment.fromJson(
      Map<String, dynamic> json) {
    final l$date = json['date'];
    final l$session = json['session'];
    final l$feedback = json['feedback'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$latestDoneTreatment(
      date: (l$date as String),
      session: l$session == null
          ? null
          : Query$Customer$customer$latestDoneTreatment$session.fromJson(
              (l$session as Map<String, dynamic>)),
      feedback: (l$feedback as List<dynamic>)
          .map((e) =>
              Query$Customer$customer$latestDoneTreatment$feedback.fromJson(
                  (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String date;

  final Query$Customer$customer$latestDoneTreatment$session? session;

  final List<Query$Customer$customer$latestDoneTreatment$feedback> feedback;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$date = date;
    _resultData['date'] = l$date;
    final l$session = session;
    _resultData['session'] = l$session?.toJson();
    final l$feedback = feedback;
    _resultData['feedback'] = l$feedback.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$date = date;
    final l$session = session;
    final l$feedback = feedback;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$date,
      l$session,
      Object.hashAll(l$feedback.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$Customer$customer$latestDoneTreatment) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
      return false;
    }
    final l$session = session;
    final lOther$session = other.session;
    if (l$session != lOther$session) {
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

extension UtilityExtension$Query$Customer$customer$latestDoneTreatment
    on Query$Customer$customer$latestDoneTreatment {
  CopyWith$Query$Customer$customer$latestDoneTreatment<
          Query$Customer$customer$latestDoneTreatment>
      get copyWith => CopyWith$Query$Customer$customer$latestDoneTreatment(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$latestDoneTreatment<TRes> {
  factory CopyWith$Query$Customer$customer$latestDoneTreatment(
    Query$Customer$customer$latestDoneTreatment instance,
    TRes Function(Query$Customer$customer$latestDoneTreatment) then,
  ) = _CopyWithImpl$Query$Customer$customer$latestDoneTreatment;

  factory CopyWith$Query$Customer$customer$latestDoneTreatment.stub(TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment;

  TRes call({
    String? date,
    Query$Customer$customer$latestDoneTreatment$session? session,
    List<Query$Customer$customer$latestDoneTreatment$feedback>? feedback,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$latestDoneTreatment$session<TRes>
      get session;
  TRes feedback(
      Iterable<Query$Customer$customer$latestDoneTreatment$feedback> Function(
              Iterable<
                  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<
                      Query$Customer$customer$latestDoneTreatment$feedback>>)
          _fn);
}

class _CopyWithImpl$Query$Customer$customer$latestDoneTreatment<TRes>
    implements CopyWith$Query$Customer$customer$latestDoneTreatment<TRes> {
  _CopyWithImpl$Query$Customer$customer$latestDoneTreatment(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$latestDoneTreatment _instance;

  final TRes Function(Query$Customer$customer$latestDoneTreatment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? date = _undefined,
    Object? session = _undefined,
    Object? feedback = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$latestDoneTreatment(
        date: date == _undefined || date == null
            ? _instance.date
            : (date as String),
        session: session == _undefined
            ? _instance.session
            : (session as Query$Customer$customer$latestDoneTreatment$session?),
        feedback: feedback == _undefined || feedback == null
            ? _instance.feedback
            : (feedback
                as List<Query$Customer$customer$latestDoneTreatment$feedback>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$latestDoneTreatment$session<TRes>
      get session {
    final local$session = _instance.session;
    return local$session == null
        ? CopyWith$Query$Customer$customer$latestDoneTreatment$session.stub(
            _then(_instance))
        : CopyWith$Query$Customer$customer$latestDoneTreatment$session(
            local$session, (e) => call(session: e));
  }

  TRes feedback(
          Iterable<Query$Customer$customer$latestDoneTreatment$feedback> Function(
                  Iterable<
                      CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<
                          Query$Customer$customer$latestDoneTreatment$feedback>>)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback.map((e) =>
              CopyWith$Query$Customer$customer$latestDoneTreatment$feedback(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment<TRes>
    implements CopyWith$Query$Customer$customer$latestDoneTreatment<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment(this._res);

  TRes _res;

  call({
    String? date,
    Query$Customer$customer$latestDoneTreatment$session? session,
    List<Query$Customer$customer$latestDoneTreatment$feedback>? feedback,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$latestDoneTreatment$session<TRes>
      get session =>
          CopyWith$Query$Customer$customer$latestDoneTreatment$session.stub(
              _res);

  feedback(_fn) => _res;
}

class Query$Customer$customer$latestDoneTreatment$session {
  Query$Customer$customer$latestDoneTreatment$session({
    required this.id,
    required this.startedAt,
    this.finishedAt,
    this.$__typename = 'TreatmentSession',
  });

  factory Query$Customer$customer$latestDoneTreatment$session.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$startedAt = json['startedAt'];
    final l$finishedAt = json['finishedAt'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$latestDoneTreatment$session(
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
    if (!(other is Query$Customer$customer$latestDoneTreatment$session) ||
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

extension UtilityExtension$Query$Customer$customer$latestDoneTreatment$session
    on Query$Customer$customer$latestDoneTreatment$session {
  CopyWith$Query$Customer$customer$latestDoneTreatment$session<
          Query$Customer$customer$latestDoneTreatment$session>
      get copyWith =>
          CopyWith$Query$Customer$customer$latestDoneTreatment$session(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$latestDoneTreatment$session<
    TRes> {
  factory CopyWith$Query$Customer$customer$latestDoneTreatment$session(
    Query$Customer$customer$latestDoneTreatment$session instance,
    TRes Function(Query$Customer$customer$latestDoneTreatment$session) then,
  ) = _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$session;

  factory CopyWith$Query$Customer$customer$latestDoneTreatment$session.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$session;

  TRes call({
    String? id,
    String? startedAt,
    String? finishedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$session<TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$session<TRes> {
  _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$session(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$latestDoneTreatment$session _instance;

  final TRes Function(Query$Customer$customer$latestDoneTreatment$session)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? startedAt = _undefined,
    Object? finishedAt = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$latestDoneTreatment$session(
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

class _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$session<
        TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$session<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$session(
      this._res);

  TRes _res;

  call({
    String? id,
    String? startedAt,
    String? finishedAt,
    String? $__typename,
  }) =>
      _res;
}

class Query$Customer$customer$latestDoneTreatment$feedback {
  Query$Customer$customer$latestDoneTreatment$feedback({
    required this.id,
    required this.question,
    required this.response,
    this.$__typename = 'TreatmentFeedback',
  });

  factory Query$Customer$customer$latestDoneTreatment$feedback.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$question = json['question'];
    final l$response = json['response'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$latestDoneTreatment$feedback(
      id: (l$id as String),
      question: Query$Customer$customer$latestDoneTreatment$feedback$question
          .fromJson((l$question as Map<String, dynamic>)),
      response: (l$response as dynamic),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Query$Customer$customer$latestDoneTreatment$feedback$question question;

  final dynamic response;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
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
    final l$id = id;
    final l$question = question;
    final l$response = response;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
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
    if (!(other is Query$Customer$customer$latestDoneTreatment$feedback) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Query$Customer$customer$latestDoneTreatment$feedback
    on Query$Customer$customer$latestDoneTreatment$feedback {
  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<
          Query$Customer$customer$latestDoneTreatment$feedback>
      get copyWith =>
          CopyWith$Query$Customer$customer$latestDoneTreatment$feedback(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<
    TRes> {
  factory CopyWith$Query$Customer$customer$latestDoneTreatment$feedback(
    Query$Customer$customer$latestDoneTreatment$feedback instance,
    TRes Function(Query$Customer$customer$latestDoneTreatment$feedback) then,
  ) = _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback;

  factory CopyWith$Query$Customer$customer$latestDoneTreatment$feedback.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback;

  TRes call({
    String? id,
    Query$Customer$customer$latestDoneTreatment$feedback$question? question,
    dynamic? response,
    String? $__typename,
  });
  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<TRes>
      get question;
}

class _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback<TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<TRes> {
  _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$latestDoneTreatment$feedback _instance;

  final TRes Function(Query$Customer$customer$latestDoneTreatment$feedback)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? question = _undefined,
    Object? response = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$latestDoneTreatment$feedback(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        question: question == _undefined || question == null
            ? _instance.question
            : (question
                as Query$Customer$customer$latestDoneTreatment$feedback$question),
        response: response == _undefined || response == null
            ? _instance.response
            : (response as dynamic),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<TRes>
      get question {
    final local$question = _instance.question;
    return CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question(
        local$question, (e) => call(question: e));
  }
}

class _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback<
        TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$feedback<TRes> {
  _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback(
      this._res);

  TRes _res;

  call({
    String? id,
    Query$Customer$customer$latestDoneTreatment$feedback$question? question,
    dynamic? response,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<TRes>
      get question =>
          CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question
              .stub(_res);
}

class Query$Customer$customer$latestDoneTreatment$feedback$question {
  Query$Customer$customer$latestDoneTreatment$feedback$question({
    required this.id,
    required this.text,
    required this.expectedType,
    this.$__typename = 'TreatmentFeedbackQuestion',
  });

  factory Query$Customer$customer$latestDoneTreatment$feedback$question.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$text = json['text'];
    final l$expectedType = json['expectedType'];
    final l$$__typename = json['__typename'];
    return Query$Customer$customer$latestDoneTreatment$feedback$question(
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
    if (!(other
            is Query$Customer$customer$latestDoneTreatment$feedback$question) ||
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

extension UtilityExtension$Query$Customer$customer$latestDoneTreatment$feedback$question
    on Query$Customer$customer$latestDoneTreatment$feedback$question {
  CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<
          Query$Customer$customer$latestDoneTreatment$feedback$question>
      get copyWith =>
          CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<
    TRes> {
  factory CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question(
    Query$Customer$customer$latestDoneTreatment$feedback$question instance,
    TRes Function(Query$Customer$customer$latestDoneTreatment$feedback$question)
        then,
  ) = _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback$question;

  factory CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question.stub(
          TRes res) =
      _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback$question;

  TRes call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback$question<
        TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<
            TRes> {
  _CopyWithImpl$Query$Customer$customer$latestDoneTreatment$feedback$question(
    this._instance,
    this._then,
  );

  final Query$Customer$customer$latestDoneTreatment$feedback$question _instance;

  final TRes Function(
      Query$Customer$customer$latestDoneTreatment$feedback$question) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? text = _undefined,
    Object? expectedType = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$Customer$customer$latestDoneTreatment$feedback$question(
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

class _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback$question<
        TRes>
    implements
        CopyWith$Query$Customer$customer$latestDoneTreatment$feedback$question<
            TRes> {
  _CopyWithStubImpl$Query$Customer$customer$latestDoneTreatment$feedback$question(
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
