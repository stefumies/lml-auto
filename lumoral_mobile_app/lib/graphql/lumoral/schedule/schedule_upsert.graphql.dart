import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$ScheduleUpsert {
  factory Variables$Mutation$ScheduleUpsert(
          {required Input$ScheduleUpsertInput input}) =>
      Variables$Mutation$ScheduleUpsert._({
        r'input': input,
      });

  Variables$Mutation$ScheduleUpsert._(this._$data);

  factory Variables$Mutation$ScheduleUpsert.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$ScheduleUpsertInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$ScheduleUpsert._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$ScheduleUpsertInput get input =>
      (_$data['input'] as Input$ScheduleUpsertInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$ScheduleUpsert<Variables$Mutation$ScheduleUpsert>
      get copyWith => CopyWith$Variables$Mutation$ScheduleUpsert(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$ScheduleUpsert) ||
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

abstract class CopyWith$Variables$Mutation$ScheduleUpsert<TRes> {
  factory CopyWith$Variables$Mutation$ScheduleUpsert(
    Variables$Mutation$ScheduleUpsert instance,
    TRes Function(Variables$Mutation$ScheduleUpsert) then,
  ) = _CopyWithImpl$Variables$Mutation$ScheduleUpsert;

  factory CopyWith$Variables$Mutation$ScheduleUpsert.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ScheduleUpsert;

  TRes call({Input$ScheduleUpsertInput? input});
}

class _CopyWithImpl$Variables$Mutation$ScheduleUpsert<TRes>
    implements CopyWith$Variables$Mutation$ScheduleUpsert<TRes> {
  _CopyWithImpl$Variables$Mutation$ScheduleUpsert(
    this._instance,
    this._then,
  );

  final Variables$Mutation$ScheduleUpsert _instance;

  final TRes Function(Variables$Mutation$ScheduleUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$ScheduleUpsert._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$ScheduleUpsertInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$ScheduleUpsert<TRes>
    implements CopyWith$Variables$Mutation$ScheduleUpsert<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ScheduleUpsert(this._res);

  TRes _res;

  call({Input$ScheduleUpsertInput? input}) => _res;
}

class Mutation$ScheduleUpsert {
  Mutation$ScheduleUpsert({
    required this.scheduleUpsert,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ScheduleUpsert.fromJson(Map<String, dynamic> json) {
    final l$scheduleUpsert = json['scheduleUpsert'];
    final l$$__typename = json['__typename'];
    return Mutation$ScheduleUpsert(
      scheduleUpsert: Mutation$ScheduleUpsert$scheduleUpsert.fromJson(
          (l$scheduleUpsert as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ScheduleUpsert$scheduleUpsert scheduleUpsert;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$scheduleUpsert = scheduleUpsert;
    _resultData['scheduleUpsert'] = l$scheduleUpsert.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$scheduleUpsert = scheduleUpsert;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$scheduleUpsert,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$ScheduleUpsert) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$scheduleUpsert = scheduleUpsert;
    final lOther$scheduleUpsert = other.scheduleUpsert;
    if (l$scheduleUpsert != lOther$scheduleUpsert) {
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

extension UtilityExtension$Mutation$ScheduleUpsert on Mutation$ScheduleUpsert {
  CopyWith$Mutation$ScheduleUpsert<Mutation$ScheduleUpsert> get copyWith =>
      CopyWith$Mutation$ScheduleUpsert(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$ScheduleUpsert<TRes> {
  factory CopyWith$Mutation$ScheduleUpsert(
    Mutation$ScheduleUpsert instance,
    TRes Function(Mutation$ScheduleUpsert) then,
  ) = _CopyWithImpl$Mutation$ScheduleUpsert;

  factory CopyWith$Mutation$ScheduleUpsert.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ScheduleUpsert;

  TRes call({
    Mutation$ScheduleUpsert$scheduleUpsert? scheduleUpsert,
    String? $__typename,
  });
  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> get scheduleUpsert;
}

class _CopyWithImpl$Mutation$ScheduleUpsert<TRes>
    implements CopyWith$Mutation$ScheduleUpsert<TRes> {
  _CopyWithImpl$Mutation$ScheduleUpsert(
    this._instance,
    this._then,
  );

  final Mutation$ScheduleUpsert _instance;

  final TRes Function(Mutation$ScheduleUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? scheduleUpsert = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$ScheduleUpsert(
        scheduleUpsert: scheduleUpsert == _undefined || scheduleUpsert == null
            ? _instance.scheduleUpsert
            : (scheduleUpsert as Mutation$ScheduleUpsert$scheduleUpsert),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> get scheduleUpsert {
    final local$scheduleUpsert = _instance.scheduleUpsert;
    return CopyWith$Mutation$ScheduleUpsert$scheduleUpsert(
        local$scheduleUpsert, (e) => call(scheduleUpsert: e));
  }
}

class _CopyWithStubImpl$Mutation$ScheduleUpsert<TRes>
    implements CopyWith$Mutation$ScheduleUpsert<TRes> {
  _CopyWithStubImpl$Mutation$ScheduleUpsert(this._res);

  TRes _res;

  call({
    Mutation$ScheduleUpsert$scheduleUpsert? scheduleUpsert,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> get scheduleUpsert =>
      CopyWith$Mutation$ScheduleUpsert$scheduleUpsert.stub(_res);
}

const documentNodeMutationScheduleUpsert = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'ScheduleUpsert'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'ScheduleUpsertInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'scheduleUpsert'),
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
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Mutation$ScheduleUpsert _parserFn$Mutation$ScheduleUpsert(
        Map<String, dynamic> data) =>
    Mutation$ScheduleUpsert.fromJson(data);
typedef OnMutationCompleted$Mutation$ScheduleUpsert = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$ScheduleUpsert?,
);

class Options$Mutation$ScheduleUpsert
    extends graphql.MutationOptions<Mutation$ScheduleUpsert> {
  Options$Mutation$ScheduleUpsert({
    String? operationName,
    required Variables$Mutation$ScheduleUpsert variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ScheduleUpsert? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ScheduleUpsert? onCompleted,
    graphql.OnMutationUpdate<Mutation$ScheduleUpsert>? update,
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
                        : _parserFn$Mutation$ScheduleUpsert(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationScheduleUpsert,
          parserFn: _parserFn$Mutation$ScheduleUpsert,
        );

  final OnMutationCompleted$Mutation$ScheduleUpsert? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$ScheduleUpsert
    extends graphql.WatchQueryOptions<Mutation$ScheduleUpsert> {
  WatchOptions$Mutation$ScheduleUpsert({
    String? operationName,
    required Variables$Mutation$ScheduleUpsert variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ScheduleUpsert? typedOptimisticResult,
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
          document: documentNodeMutationScheduleUpsert,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$ScheduleUpsert,
        );
}

extension ClientExtension$Mutation$ScheduleUpsert on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ScheduleUpsert>> mutate$ScheduleUpsert(
          Options$Mutation$ScheduleUpsert options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$ScheduleUpsert> watchMutation$ScheduleUpsert(
          WatchOptions$Mutation$ScheduleUpsert options) =>
      this.watchMutation(options);
}

class Mutation$ScheduleUpsert$HookResult {
  Mutation$ScheduleUpsert$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$ScheduleUpsert runMutation;

  final graphql.QueryResult<Mutation$ScheduleUpsert> result;
}

Mutation$ScheduleUpsert$HookResult useMutation$ScheduleUpsert(
    [WidgetOptions$Mutation$ScheduleUpsert? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$ScheduleUpsert());
  return Mutation$ScheduleUpsert$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$ScheduleUpsert>
    useWatchMutation$ScheduleUpsert(
            WatchOptions$Mutation$ScheduleUpsert options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$ScheduleUpsert
    extends graphql.MutationOptions<Mutation$ScheduleUpsert> {
  WidgetOptions$Mutation$ScheduleUpsert({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ScheduleUpsert? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ScheduleUpsert? onCompleted,
    graphql.OnMutationUpdate<Mutation$ScheduleUpsert>? update,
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
                        : _parserFn$Mutation$ScheduleUpsert(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationScheduleUpsert,
          parserFn: _parserFn$Mutation$ScheduleUpsert,
        );

  final OnMutationCompleted$Mutation$ScheduleUpsert? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$ScheduleUpsert
    = graphql.MultiSourceResult<Mutation$ScheduleUpsert> Function(
  Variables$Mutation$ScheduleUpsert, {
  Object? optimisticResult,
  Mutation$ScheduleUpsert? typedOptimisticResult,
});
typedef Builder$Mutation$ScheduleUpsert = widgets.Widget Function(
  RunMutation$Mutation$ScheduleUpsert,
  graphql.QueryResult<Mutation$ScheduleUpsert>?,
);

class Mutation$ScheduleUpsert$Widget
    extends graphql_flutter.Mutation<Mutation$ScheduleUpsert> {
  Mutation$ScheduleUpsert$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$ScheduleUpsert? options,
    required Builder$Mutation$ScheduleUpsert builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$ScheduleUpsert(),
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

class Mutation$ScheduleUpsert$scheduleUpsert {
  Mutation$ScheduleUpsert$scheduleUpsert({
    required this.schedule,
    this.$__typename = 'ScheduleUpsertPayload',
  });

  factory Mutation$ScheduleUpsert$scheduleUpsert.fromJson(
      Map<String, dynamic> json) {
    final l$schedule = json['schedule'];
    final l$$__typename = json['__typename'];
    return Mutation$ScheduleUpsert$scheduleUpsert(
      schedule: Mutation$ScheduleUpsert$scheduleUpsert$schedule.fromJson(
          (l$schedule as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ScheduleUpsert$scheduleUpsert$schedule schedule;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$schedule = schedule;
    _resultData['schedule'] = l$schedule.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$schedule = schedule;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$schedule,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$ScheduleUpsert$scheduleUpsert) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$ScheduleUpsert$scheduleUpsert
    on Mutation$ScheduleUpsert$scheduleUpsert {
  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<
          Mutation$ScheduleUpsert$scheduleUpsert>
      get copyWith => CopyWith$Mutation$ScheduleUpsert$scheduleUpsert(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> {
  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert(
    Mutation$ScheduleUpsert$scheduleUpsert instance,
    TRes Function(Mutation$ScheduleUpsert$scheduleUpsert) then,
  ) = _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert;

  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert;

  TRes call({
    Mutation$ScheduleUpsert$scheduleUpsert$schedule? schedule,
    String? $__typename,
  });
  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> get schedule;
}

class _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert<TRes>
    implements CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> {
  _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert(
    this._instance,
    this._then,
  );

  final Mutation$ScheduleUpsert$scheduleUpsert _instance;

  final TRes Function(Mutation$ScheduleUpsert$scheduleUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? schedule = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$ScheduleUpsert$scheduleUpsert(
        schedule: schedule == _undefined || schedule == null
            ? _instance.schedule
            : (schedule as Mutation$ScheduleUpsert$scheduleUpsert$schedule),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> get schedule {
    final local$schedule = _instance.schedule;
    return CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule(
        local$schedule, (e) => call(schedule: e));
  }
}

class _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert<TRes>
    implements CopyWith$Mutation$ScheduleUpsert$scheduleUpsert<TRes> {
  _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert(this._res);

  TRes _res;

  call({
    Mutation$ScheduleUpsert$scheduleUpsert$schedule? schedule,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> get schedule =>
      CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule.stub(_res);
}

class Mutation$ScheduleUpsert$scheduleUpsert$schedule {
  Mutation$ScheduleUpsert$scheduleUpsert$schedule({
    required this.daysWithTime,
    this.$__typename = 'Schedule',
  });

  factory Mutation$ScheduleUpsert$scheduleUpsert$schedule.fromJson(
      Map<String, dynamic> json) {
    final l$daysWithTime = json['daysWithTime'];
    final l$$__typename = json['__typename'];
    return Mutation$ScheduleUpsert$scheduleUpsert$schedule(
      daysWithTime: (l$daysWithTime as List<dynamic>)
          .map((e) =>
              Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>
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
    if (!(other is Mutation$ScheduleUpsert$scheduleUpsert$schedule) ||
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

extension UtilityExtension$Mutation$ScheduleUpsert$scheduleUpsert$schedule
    on Mutation$ScheduleUpsert$scheduleUpsert$schedule {
  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<
          Mutation$ScheduleUpsert$scheduleUpsert$schedule>
      get copyWith => CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> {
  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule(
    Mutation$ScheduleUpsert$scheduleUpsert$schedule instance,
    TRes Function(Mutation$ScheduleUpsert$scheduleUpsert$schedule) then,
  ) = _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule;

  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule;

  TRes call({
    List<Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>?
        daysWithTime,
    String? $__typename,
  });
  TRes daysWithTime(
      Iterable<Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime> Function(
              Iterable<
                  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
                      Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>>)
          _fn);
}

class _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes>
    implements CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> {
  _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule(
    this._instance,
    this._then,
  );

  final Mutation$ScheduleUpsert$scheduleUpsert$schedule _instance;

  final TRes Function(Mutation$ScheduleUpsert$scheduleUpsert$schedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? daysWithTime = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$ScheduleUpsert$scheduleUpsert$schedule(
        daysWithTime: daysWithTime == _undefined || daysWithTime == null
            ? _instance.daysWithTime
            : (daysWithTime as List<
                Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes daysWithTime(
          Iterable<Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime> Function(
                  Iterable<
                      CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
                          Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>>)
              _fn) =>
      call(
          daysWithTime: _fn(_instance.daysWithTime.map((e) =>
              CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes>
    implements CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule<TRes> {
  _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule(this._res);

  TRes _res;

  call({
    List<Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>?
        daysWithTime,
    String? $__typename,
  }) =>
      _res;

  daysWithTime(_fn) => _res;
}

class Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime {
  Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime({
    required this.dayOfWeek,
    required this.hour,
    required this.minute,
    this.$__typename = 'ScheduleDayWithTime',
  });

  factory Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime.fromJson(
      Map<String, dynamic> json) {
    final l$dayOfWeek = json['dayOfWeek'];
    final l$hour = json['hour'];
    final l$minute = json['minute'];
    final l$$__typename = json['__typename'];
    return Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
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
    if (!(other
            is Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime) ||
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

extension UtilityExtension$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime
    on Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime {
  CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
          Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime>
      get copyWith =>
          CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
    TRes> {
  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
    Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime instance,
    TRes Function(Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime)
        then,
  ) = _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime;

  factory CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime;

  TRes call({
    int? dayOfWeek,
    int? hour,
    int? minute,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
        TRes>
    implements
        CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
            TRes> {
  _CopyWithImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
    this._instance,
    this._then,
  );

  final Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime _instance;

  final TRes Function(
      Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dayOfWeek = _undefined,
    Object? hour = _undefined,
    Object? minute = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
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

class _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
        TRes>
    implements
        CopyWith$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime<
            TRes> {
  _CopyWithStubImpl$Mutation$ScheduleUpsert$scheduleUpsert$schedule$daysWithTime(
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
