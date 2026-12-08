import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$Reschedule {
  factory Variables$Mutation$Reschedule(
          {required Input$RescheduleInput input}) =>
      Variables$Mutation$Reschedule._({
        r'input': input,
      });

  Variables$Mutation$Reschedule._(this._$data);

  factory Variables$Mutation$Reschedule.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$RescheduleInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$Reschedule._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$RescheduleInput get input => (_$data['input'] as Input$RescheduleInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$Reschedule<Variables$Mutation$Reschedule>
      get copyWith => CopyWith$Variables$Mutation$Reschedule(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$Reschedule) ||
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

abstract class CopyWith$Variables$Mutation$Reschedule<TRes> {
  factory CopyWith$Variables$Mutation$Reschedule(
    Variables$Mutation$Reschedule instance,
    TRes Function(Variables$Mutation$Reschedule) then,
  ) = _CopyWithImpl$Variables$Mutation$Reschedule;

  factory CopyWith$Variables$Mutation$Reschedule.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$Reschedule;

  TRes call({Input$RescheduleInput? input});
}

class _CopyWithImpl$Variables$Mutation$Reschedule<TRes>
    implements CopyWith$Variables$Mutation$Reschedule<TRes> {
  _CopyWithImpl$Variables$Mutation$Reschedule(
    this._instance,
    this._then,
  );

  final Variables$Mutation$Reschedule _instance;

  final TRes Function(Variables$Mutation$Reschedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$Reschedule._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$RescheduleInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$Reschedule<TRes>
    implements CopyWith$Variables$Mutation$Reschedule<TRes> {
  _CopyWithStubImpl$Variables$Mutation$Reschedule(this._res);

  TRes _res;

  call({Input$RescheduleInput? input}) => _res;
}

class Mutation$Reschedule {
  Mutation$Reschedule({
    required this.reschedule,
    this.$__typename = 'Mutation',
  });

  factory Mutation$Reschedule.fromJson(Map<String, dynamic> json) {
    final l$reschedule = json['reschedule'];
    final l$$__typename = json['__typename'];
    return Mutation$Reschedule(
      reschedule: Mutation$Reschedule$reschedule.fromJson(
          (l$reschedule as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$Reschedule$reschedule reschedule;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$reschedule = reschedule;
    _resultData['reschedule'] = l$reschedule.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$reschedule = reschedule;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$reschedule,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$Reschedule) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$reschedule = reschedule;
    final lOther$reschedule = other.reschedule;
    if (l$reschedule != lOther$reschedule) {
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

extension UtilityExtension$Mutation$Reschedule on Mutation$Reschedule {
  CopyWith$Mutation$Reschedule<Mutation$Reschedule> get copyWith =>
      CopyWith$Mutation$Reschedule(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$Reschedule<TRes> {
  factory CopyWith$Mutation$Reschedule(
    Mutation$Reschedule instance,
    TRes Function(Mutation$Reschedule) then,
  ) = _CopyWithImpl$Mutation$Reschedule;

  factory CopyWith$Mutation$Reschedule.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Reschedule;

  TRes call({
    Mutation$Reschedule$reschedule? reschedule,
    String? $__typename,
  });
  CopyWith$Mutation$Reschedule$reschedule<TRes> get reschedule;
}

class _CopyWithImpl$Mutation$Reschedule<TRes>
    implements CopyWith$Mutation$Reschedule<TRes> {
  _CopyWithImpl$Mutation$Reschedule(
    this._instance,
    this._then,
  );

  final Mutation$Reschedule _instance;

  final TRes Function(Mutation$Reschedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? reschedule = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$Reschedule(
        reschedule: reschedule == _undefined || reschedule == null
            ? _instance.reschedule
            : (reschedule as Mutation$Reschedule$reschedule),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$Reschedule$reschedule<TRes> get reschedule {
    final local$reschedule = _instance.reschedule;
    return CopyWith$Mutation$Reschedule$reschedule(
        local$reschedule, (e) => call(reschedule: e));
  }
}

class _CopyWithStubImpl$Mutation$Reschedule<TRes>
    implements CopyWith$Mutation$Reschedule<TRes> {
  _CopyWithStubImpl$Mutation$Reschedule(this._res);

  TRes _res;

  call({
    Mutation$Reschedule$reschedule? reschedule,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$Reschedule$reschedule<TRes> get reschedule =>
      CopyWith$Mutation$Reschedule$reschedule.stub(_res);
}

const documentNodeMutationReschedule = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'Reschedule'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'RescheduleInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'reschedule'),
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
            name: NameNode(value: 'reschedule'),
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
                name: NameNode(value: 'oldDate'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'currentDate'),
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
Mutation$Reschedule _parserFn$Mutation$Reschedule(Map<String, dynamic> data) =>
    Mutation$Reschedule.fromJson(data);
typedef OnMutationCompleted$Mutation$Reschedule = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$Reschedule?,
);

class Options$Mutation$Reschedule
    extends graphql.MutationOptions<Mutation$Reschedule> {
  Options$Mutation$Reschedule({
    String? operationName,
    required Variables$Mutation$Reschedule variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Reschedule? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Reschedule? onCompleted,
    graphql.OnMutationUpdate<Mutation$Reschedule>? update,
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
                    data == null ? null : _parserFn$Mutation$Reschedule(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationReschedule,
          parserFn: _parserFn$Mutation$Reschedule,
        );

  final OnMutationCompleted$Mutation$Reschedule? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$Reschedule
    extends graphql.WatchQueryOptions<Mutation$Reschedule> {
  WatchOptions$Mutation$Reschedule({
    String? operationName,
    required Variables$Mutation$Reschedule variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Reschedule? typedOptimisticResult,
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
          document: documentNodeMutationReschedule,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$Reschedule,
        );
}

extension ClientExtension$Mutation$Reschedule on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$Reschedule>> mutate$Reschedule(
          Options$Mutation$Reschedule options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$Reschedule> watchMutation$Reschedule(
          WatchOptions$Mutation$Reschedule options) =>
      this.watchMutation(options);
}

class Mutation$Reschedule$HookResult {
  Mutation$Reschedule$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$Reschedule runMutation;

  final graphql.QueryResult<Mutation$Reschedule> result;
}

Mutation$Reschedule$HookResult useMutation$Reschedule(
    [WidgetOptions$Mutation$Reschedule? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$Reschedule());
  return Mutation$Reschedule$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$Reschedule> useWatchMutation$Reschedule(
        WatchOptions$Mutation$Reschedule options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$Reschedule
    extends graphql.MutationOptions<Mutation$Reschedule> {
  WidgetOptions$Mutation$Reschedule({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Reschedule? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Reschedule? onCompleted,
    graphql.OnMutationUpdate<Mutation$Reschedule>? update,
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
                    data == null ? null : _parserFn$Mutation$Reschedule(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationReschedule,
          parserFn: _parserFn$Mutation$Reschedule,
        );

  final OnMutationCompleted$Mutation$Reschedule? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$Reschedule
    = graphql.MultiSourceResult<Mutation$Reschedule> Function(
  Variables$Mutation$Reschedule, {
  Object? optimisticResult,
  Mutation$Reschedule? typedOptimisticResult,
});
typedef Builder$Mutation$Reschedule = widgets.Widget Function(
  RunMutation$Mutation$Reschedule,
  graphql.QueryResult<Mutation$Reschedule>?,
);

class Mutation$Reschedule$Widget
    extends graphql_flutter.Mutation<Mutation$Reschedule> {
  Mutation$Reschedule$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$Reschedule? options,
    required Builder$Mutation$Reschedule builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$Reschedule(),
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

class Mutation$Reschedule$reschedule {
  Mutation$Reschedule$reschedule({
    required this.reschedule,
    this.$__typename = 'ReschedulePayload',
  });

  factory Mutation$Reschedule$reschedule.fromJson(Map<String, dynamic> json) {
    final l$reschedule = json['reschedule'];
    final l$$__typename = json['__typename'];
    return Mutation$Reschedule$reschedule(
      reschedule: Mutation$Reschedule$reschedule$reschedule.fromJson(
          (l$reschedule as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$Reschedule$reschedule$reschedule reschedule;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$reschedule = reschedule;
    _resultData['reschedule'] = l$reschedule.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$reschedule = reschedule;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$reschedule,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$Reschedule$reschedule) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$reschedule = reschedule;
    final lOther$reschedule = other.reschedule;
    if (l$reschedule != lOther$reschedule) {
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

extension UtilityExtension$Mutation$Reschedule$reschedule
    on Mutation$Reschedule$reschedule {
  CopyWith$Mutation$Reschedule$reschedule<Mutation$Reschedule$reschedule>
      get copyWith => CopyWith$Mutation$Reschedule$reschedule(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$Reschedule$reschedule<TRes> {
  factory CopyWith$Mutation$Reschedule$reschedule(
    Mutation$Reschedule$reschedule instance,
    TRes Function(Mutation$Reschedule$reschedule) then,
  ) = _CopyWithImpl$Mutation$Reschedule$reschedule;

  factory CopyWith$Mutation$Reschedule$reschedule.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Reschedule$reschedule;

  TRes call({
    Mutation$Reschedule$reschedule$reschedule? reschedule,
    String? $__typename,
  });
  CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> get reschedule;
}

class _CopyWithImpl$Mutation$Reschedule$reschedule<TRes>
    implements CopyWith$Mutation$Reschedule$reschedule<TRes> {
  _CopyWithImpl$Mutation$Reschedule$reschedule(
    this._instance,
    this._then,
  );

  final Mutation$Reschedule$reschedule _instance;

  final TRes Function(Mutation$Reschedule$reschedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? reschedule = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$Reschedule$reschedule(
        reschedule: reschedule == _undefined || reschedule == null
            ? _instance.reschedule
            : (reschedule as Mutation$Reschedule$reschedule$reschedule),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> get reschedule {
    final local$reschedule = _instance.reschedule;
    return CopyWith$Mutation$Reschedule$reschedule$reschedule(
        local$reschedule, (e) => call(reschedule: e));
  }
}

class _CopyWithStubImpl$Mutation$Reschedule$reschedule<TRes>
    implements CopyWith$Mutation$Reschedule$reschedule<TRes> {
  _CopyWithStubImpl$Mutation$Reschedule$reschedule(this._res);

  TRes _res;

  call({
    Mutation$Reschedule$reschedule$reschedule? reschedule,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> get reschedule =>
      CopyWith$Mutation$Reschedule$reschedule$reschedule.stub(_res);
}

class Mutation$Reschedule$reschedule$reschedule {
  Mutation$Reschedule$reschedule$reschedule({
    required this.id,
    required this.oldDate,
    required this.currentDate,
    this.$__typename = 'Reschedule',
  });

  factory Mutation$Reschedule$reschedule$reschedule.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$oldDate = json['oldDate'];
    final l$currentDate = json['currentDate'];
    final l$$__typename = json['__typename'];
    return Mutation$Reschedule$reschedule$reschedule(
      id: (l$id as String),
      oldDate: (l$oldDate as String),
      currentDate: (l$currentDate as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String oldDate;

  final String currentDate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$oldDate = oldDate;
    _resultData['oldDate'] = l$oldDate;
    final l$currentDate = currentDate;
    _resultData['currentDate'] = l$currentDate;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$oldDate = oldDate;
    final l$currentDate = currentDate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$oldDate,
      l$currentDate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$Reschedule$reschedule$reschedule) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$oldDate = oldDate;
    final lOther$oldDate = other.oldDate;
    if (l$oldDate != lOther$oldDate) {
      return false;
    }
    final l$currentDate = currentDate;
    final lOther$currentDate = other.currentDate;
    if (l$currentDate != lOther$currentDate) {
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

extension UtilityExtension$Mutation$Reschedule$reschedule$reschedule
    on Mutation$Reschedule$reschedule$reschedule {
  CopyWith$Mutation$Reschedule$reschedule$reschedule<
          Mutation$Reschedule$reschedule$reschedule>
      get copyWith => CopyWith$Mutation$Reschedule$reschedule$reschedule(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> {
  factory CopyWith$Mutation$Reschedule$reschedule$reschedule(
    Mutation$Reschedule$reschedule$reschedule instance,
    TRes Function(Mutation$Reschedule$reschedule$reschedule) then,
  ) = _CopyWithImpl$Mutation$Reschedule$reschedule$reschedule;

  factory CopyWith$Mutation$Reschedule$reschedule$reschedule.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Reschedule$reschedule$reschedule;

  TRes call({
    String? id,
    String? oldDate,
    String? currentDate,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$Reschedule$reschedule$reschedule<TRes>
    implements CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> {
  _CopyWithImpl$Mutation$Reschedule$reschedule$reschedule(
    this._instance,
    this._then,
  );

  final Mutation$Reschedule$reschedule$reschedule _instance;

  final TRes Function(Mutation$Reschedule$reschedule$reschedule) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? oldDate = _undefined,
    Object? currentDate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$Reschedule$reschedule$reschedule(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        oldDate: oldDate == _undefined || oldDate == null
            ? _instance.oldDate
            : (oldDate as String),
        currentDate: currentDate == _undefined || currentDate == null
            ? _instance.currentDate
            : (currentDate as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$Reschedule$reschedule$reschedule<TRes>
    implements CopyWith$Mutation$Reschedule$reschedule$reschedule<TRes> {
  _CopyWithStubImpl$Mutation$Reschedule$reschedule$reschedule(this._res);

  TRes _res;

  call({
    String? id,
    String? oldDate,
    String? currentDate,
    String? $__typename,
  }) =>
      _res;
}
