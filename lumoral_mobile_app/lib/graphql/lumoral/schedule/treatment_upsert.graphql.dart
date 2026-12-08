import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$TreatmentUpsert {
  factory Variables$Mutation$TreatmentUpsert(
          {required Input$TreatmentUpsertInput input}) =>
      Variables$Mutation$TreatmentUpsert._({
        r'input': input,
      });

  Variables$Mutation$TreatmentUpsert._(this._$data);

  factory Variables$Mutation$TreatmentUpsert.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$TreatmentUpsertInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$TreatmentUpsert._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$TreatmentUpsertInput get input =>
      (_$data['input'] as Input$TreatmentUpsertInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$TreatmentUpsert<
          Variables$Mutation$TreatmentUpsert>
      get copyWith => CopyWith$Variables$Mutation$TreatmentUpsert(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$TreatmentUpsert) ||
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

abstract class CopyWith$Variables$Mutation$TreatmentUpsert<TRes> {
  factory CopyWith$Variables$Mutation$TreatmentUpsert(
    Variables$Mutation$TreatmentUpsert instance,
    TRes Function(Variables$Mutation$TreatmentUpsert) then,
  ) = _CopyWithImpl$Variables$Mutation$TreatmentUpsert;

  factory CopyWith$Variables$Mutation$TreatmentUpsert.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$TreatmentUpsert;

  TRes call({Input$TreatmentUpsertInput? input});
}

class _CopyWithImpl$Variables$Mutation$TreatmentUpsert<TRes>
    implements CopyWith$Variables$Mutation$TreatmentUpsert<TRes> {
  _CopyWithImpl$Variables$Mutation$TreatmentUpsert(
    this._instance,
    this._then,
  );

  final Variables$Mutation$TreatmentUpsert _instance;

  final TRes Function(Variables$Mutation$TreatmentUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$TreatmentUpsert._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$TreatmentUpsertInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$TreatmentUpsert<TRes>
    implements CopyWith$Variables$Mutation$TreatmentUpsert<TRes> {
  _CopyWithStubImpl$Variables$Mutation$TreatmentUpsert(this._res);

  TRes _res;

  call({Input$TreatmentUpsertInput? input}) => _res;
}

class Mutation$TreatmentUpsert {
  Mutation$TreatmentUpsert({
    required this.treatmentUpsert,
    this.$__typename = 'Mutation',
  });

  factory Mutation$TreatmentUpsert.fromJson(Map<String, dynamic> json) {
    final l$treatmentUpsert = json['treatmentUpsert'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert(
      treatmentUpsert: Mutation$TreatmentUpsert$treatmentUpsert.fromJson(
          (l$treatmentUpsert as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$TreatmentUpsert$treatmentUpsert treatmentUpsert;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$treatmentUpsert = treatmentUpsert;
    _resultData['treatmentUpsert'] = l$treatmentUpsert.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$treatmentUpsert = treatmentUpsert;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$treatmentUpsert,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TreatmentUpsert) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$treatmentUpsert = treatmentUpsert;
    final lOther$treatmentUpsert = other.treatmentUpsert;
    if (l$treatmentUpsert != lOther$treatmentUpsert) {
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

extension UtilityExtension$Mutation$TreatmentUpsert
    on Mutation$TreatmentUpsert {
  CopyWith$Mutation$TreatmentUpsert<Mutation$TreatmentUpsert> get copyWith =>
      CopyWith$Mutation$TreatmentUpsert(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$TreatmentUpsert<TRes> {
  factory CopyWith$Mutation$TreatmentUpsert(
    Mutation$TreatmentUpsert instance,
    TRes Function(Mutation$TreatmentUpsert) then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert;

  factory CopyWith$Mutation$TreatmentUpsert.stub(TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert;

  TRes call({
    Mutation$TreatmentUpsert$treatmentUpsert? treatmentUpsert,
    String? $__typename,
  });
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> get treatmentUpsert;
}

class _CopyWithImpl$Mutation$TreatmentUpsert<TRes>
    implements CopyWith$Mutation$TreatmentUpsert<TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert _instance;

  final TRes Function(Mutation$TreatmentUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? treatmentUpsert = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TreatmentUpsert(
        treatmentUpsert:
            treatmentUpsert == _undefined || treatmentUpsert == null
                ? _instance.treatmentUpsert
                : (treatmentUpsert as Mutation$TreatmentUpsert$treatmentUpsert),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> get treatmentUpsert {
    final local$treatmentUpsert = _instance.treatmentUpsert;
    return CopyWith$Mutation$TreatmentUpsert$treatmentUpsert(
        local$treatmentUpsert, (e) => call(treatmentUpsert: e));
  }
}

class _CopyWithStubImpl$Mutation$TreatmentUpsert<TRes>
    implements CopyWith$Mutation$TreatmentUpsert<TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert(this._res);

  TRes _res;

  call({
    Mutation$TreatmentUpsert$treatmentUpsert? treatmentUpsert,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> get treatmentUpsert =>
      CopyWith$Mutation$TreatmentUpsert$treatmentUpsert.stub(_res);
}

const documentNodeMutationTreatmentUpsert = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'TreatmentUpsert'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'TreatmentUpsertInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'treatmentUpsert'),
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
            name: NameNode(value: 'treatment'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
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
                    name: NameNode(value: 'finishedAt'),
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
                    name: NameNode(value: '__typename'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                ]),
              ),
              FieldNode(
                name: NameNode(value: 'date'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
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
Mutation$TreatmentUpsert _parserFn$Mutation$TreatmentUpsert(
        Map<String, dynamic> data) =>
    Mutation$TreatmentUpsert.fromJson(data);
typedef OnMutationCompleted$Mutation$TreatmentUpsert = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$TreatmentUpsert?,
);

class Options$Mutation$TreatmentUpsert
    extends graphql.MutationOptions<Mutation$TreatmentUpsert> {
  Options$Mutation$TreatmentUpsert({
    String? operationName,
    required Variables$Mutation$TreatmentUpsert variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TreatmentUpsert? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$TreatmentUpsert? onCompleted,
    graphql.OnMutationUpdate<Mutation$TreatmentUpsert>? update,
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
                        : _parserFn$Mutation$TreatmentUpsert(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationTreatmentUpsert,
          parserFn: _parserFn$Mutation$TreatmentUpsert,
        );

  final OnMutationCompleted$Mutation$TreatmentUpsert? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$TreatmentUpsert
    extends graphql.WatchQueryOptions<Mutation$TreatmentUpsert> {
  WatchOptions$Mutation$TreatmentUpsert({
    String? operationName,
    required Variables$Mutation$TreatmentUpsert variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TreatmentUpsert? typedOptimisticResult,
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
          document: documentNodeMutationTreatmentUpsert,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$TreatmentUpsert,
        );
}

extension ClientExtension$Mutation$TreatmentUpsert on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$TreatmentUpsert>> mutate$TreatmentUpsert(
          Options$Mutation$TreatmentUpsert options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$TreatmentUpsert>
      watchMutation$TreatmentUpsert(
              WatchOptions$Mutation$TreatmentUpsert options) =>
          this.watchMutation(options);
}

class Mutation$TreatmentUpsert$HookResult {
  Mutation$TreatmentUpsert$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$TreatmentUpsert runMutation;

  final graphql.QueryResult<Mutation$TreatmentUpsert> result;
}

Mutation$TreatmentUpsert$HookResult useMutation$TreatmentUpsert(
    [WidgetOptions$Mutation$TreatmentUpsert? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$TreatmentUpsert());
  return Mutation$TreatmentUpsert$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$TreatmentUpsert>
    useWatchMutation$TreatmentUpsert(
            WatchOptions$Mutation$TreatmentUpsert options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$TreatmentUpsert
    extends graphql.MutationOptions<Mutation$TreatmentUpsert> {
  WidgetOptions$Mutation$TreatmentUpsert({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$TreatmentUpsert? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$TreatmentUpsert? onCompleted,
    graphql.OnMutationUpdate<Mutation$TreatmentUpsert>? update,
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
                        : _parserFn$Mutation$TreatmentUpsert(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationTreatmentUpsert,
          parserFn: _parserFn$Mutation$TreatmentUpsert,
        );

  final OnMutationCompleted$Mutation$TreatmentUpsert? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$TreatmentUpsert
    = graphql.MultiSourceResult<Mutation$TreatmentUpsert> Function(
  Variables$Mutation$TreatmentUpsert, {
  Object? optimisticResult,
  Mutation$TreatmentUpsert? typedOptimisticResult,
});
typedef Builder$Mutation$TreatmentUpsert = widgets.Widget Function(
  RunMutation$Mutation$TreatmentUpsert,
  graphql.QueryResult<Mutation$TreatmentUpsert>?,
);

class Mutation$TreatmentUpsert$Widget
    extends graphql_flutter.Mutation<Mutation$TreatmentUpsert> {
  Mutation$TreatmentUpsert$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$TreatmentUpsert? options,
    required Builder$Mutation$TreatmentUpsert builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$TreatmentUpsert(),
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

class Mutation$TreatmentUpsert$treatmentUpsert {
  Mutation$TreatmentUpsert$treatmentUpsert({
    required this.treatment,
    this.$__typename = 'TreatmentUpsertPayload',
  });

  factory Mutation$TreatmentUpsert$treatmentUpsert.fromJson(
      Map<String, dynamic> json) {
    final l$treatment = json['treatment'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert$treatmentUpsert(
      treatment: Mutation$TreatmentUpsert$treatmentUpsert$treatment.fromJson(
          (l$treatment as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment treatment;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$treatment = treatment;
    _resultData['treatment'] = l$treatment.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$treatment = treatment;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$treatment,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TreatmentUpsert$treatmentUpsert) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$treatment = treatment;
    final lOther$treatment = other.treatment;
    if (l$treatment != lOther$treatment) {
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

extension UtilityExtension$Mutation$TreatmentUpsert$treatmentUpsert
    on Mutation$TreatmentUpsert$treatmentUpsert {
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<
          Mutation$TreatmentUpsert$treatmentUpsert>
      get copyWith => CopyWith$Mutation$TreatmentUpsert$treatmentUpsert(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> {
  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert(
    Mutation$TreatmentUpsert$treatmentUpsert instance,
    TRes Function(Mutation$TreatmentUpsert$treatmentUpsert) then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert;

  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert.stub(TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert;

  TRes call({
    Mutation$TreatmentUpsert$treatmentUpsert$treatment? treatment,
    String? $__typename,
  });
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes>
      get treatment;
}

class _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert<TRes>
    implements CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert$treatmentUpsert _instance;

  final TRes Function(Mutation$TreatmentUpsert$treatmentUpsert) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? treatment = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TreatmentUpsert$treatmentUpsert(
        treatment: treatment == _undefined || treatment == null
            ? _instance.treatment
            : (treatment as Mutation$TreatmentUpsert$treatmentUpsert$treatment),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes>
      get treatment {
    final local$treatment = _instance.treatment;
    return CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment(
        local$treatment, (e) => call(treatment: e));
  }
}

class _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert<TRes>
    implements CopyWith$Mutation$TreatmentUpsert$treatmentUpsert<TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert(this._res);

  TRes _res;

  call({
    Mutation$TreatmentUpsert$treatmentUpsert$treatment? treatment,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes>
      get treatment =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment.stub(
              _res);
}

class Mutation$TreatmentUpsert$treatmentUpsert$treatment {
  Mutation$TreatmentUpsert$treatmentUpsert$treatment({
    required this.feedback,
    this.session,
    required this.date,
    required this.state,
    this.$__typename = 'Treatment',
  });

  factory Mutation$TreatmentUpsert$treatmentUpsert$treatment.fromJson(
      Map<String, dynamic> json) {
    final l$feedback = json['feedback'];
    final l$session = json['session'];
    final l$date = json['date'];
    final l$state = json['state'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert$treatmentUpsert$treatment(
      feedback: (l$feedback as List<dynamic>)
          .map((e) =>
              Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      session: l$session == null
          ? null
          : Mutation$TreatmentUpsert$treatmentUpsert$treatment$session.fromJson(
              (l$session as Map<String, dynamic>)),
      date: (l$date as String),
      state: fromJson$Enum$TreatmentState((l$state as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>
      feedback;

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment$session? session;

  final String date;

  final Enum$TreatmentState state;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$feedback = feedback;
    _resultData['feedback'] = l$feedback.map((e) => e.toJson()).toList();
    final l$session = session;
    _resultData['session'] = l$session?.toJson();
    final l$date = date;
    _resultData['date'] = l$date;
    final l$state = state;
    _resultData['state'] = toJson$Enum$TreatmentState(l$state);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$feedback = feedback;
    final l$session = session;
    final l$date = date;
    final l$state = state;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$feedback.map((v) => v)),
      l$session,
      l$date,
      l$state,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$TreatmentUpsert$treatmentUpsert$treatment) ||
        runtimeType != other.runtimeType) {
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
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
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

extension UtilityExtension$Mutation$TreatmentUpsert$treatmentUpsert$treatment
    on Mutation$TreatmentUpsert$treatmentUpsert$treatment {
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<
          Mutation$TreatmentUpsert$treatmentUpsert$treatment>
      get copyWith =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<
    TRes> {
  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment(
    Mutation$TreatmentUpsert$treatmentUpsert$treatment instance,
    TRes Function(Mutation$TreatmentUpsert$treatmentUpsert$treatment) then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment;

  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment;

  TRes call({
    List<Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>? feedback,
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$session? session,
    String? date,
    Enum$TreatmentState? state,
    String? $__typename,
  });
  TRes feedback(
      Iterable<Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback> Function(
              Iterable<
                  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
                      Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>>)
          _fn);
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<TRes>
      get session;
}

class _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment _instance;

  final TRes Function(Mutation$TreatmentUpsert$treatmentUpsert$treatment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? feedback = _undefined,
    Object? session = _undefined,
    Object? date = _undefined,
    Object? state = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TreatmentUpsert$treatmentUpsert$treatment(
        feedback: feedback == _undefined || feedback == null
            ? _instance.feedback
            : (feedback as List<
                Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>),
        session: session == _undefined
            ? _instance.session
            : (session
                as Mutation$TreatmentUpsert$treatmentUpsert$treatment$session?),
        date: date == _undefined || date == null
            ? _instance.date
            : (date as String),
        state: state == _undefined || state == null
            ? _instance.state
            : (state as Enum$TreatmentState),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes feedback(
          Iterable<Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback> Function(
                  Iterable<
                      CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
                          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>>)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback.map((e) =>
              CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
                e,
                (i) => i,
              ))).toList());

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<TRes>
      get session {
    final local$session = _instance.session;
    return local$session == null
        ? CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session
            .stub(_then(_instance))
        : CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
            local$session, (e) => call(session: e));
  }
}

class _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment<TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment(
      this._res);

  TRes _res;

  call({
    List<Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>? feedback,
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$session? session,
    String? date,
    Enum$TreatmentState? state,
    String? $__typename,
  }) =>
      _res;

  feedback(_fn) => _res;

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<TRes>
      get session =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session
              .stub(_res);
}

class Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback {
  Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback({
    required this.response,
    required this.question,
    required this.id,
    this.$__typename = 'TreatmentFeedback',
  });

  factory Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback.fromJson(
      Map<String, dynamic> json) {
    final l$response = json['response'];
    final l$question = json['question'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
      response: (l$response as dynamic),
      question:
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
              .fromJson((l$question as Map<String, dynamic>)),
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final dynamic response;

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
      question;

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$response = response;
    _resultData['response'] = l$response;
    final l$question = question;
    _resultData['question'] = l$question.toJson();
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$response = response;
    final l$question = question;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$response,
      l$question,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$response = response;
    final lOther$response = other.response;
    if (l$response != lOther$response) {
      return false;
    }
    final l$question = question;
    final lOther$question = other.question;
    if (l$question != lOther$question) {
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

extension UtilityExtension$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback
    on Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback {
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback>
      get copyWith =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
    TRes> {
  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback instance,
    TRes Function(Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback)
        then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback;

  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback;

  TRes call({
    dynamic? response,
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question?
        question,
    String? id,
    String? $__typename,
  });
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
      TRes> get question;
}

class _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
            TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback _instance;

  final TRes Function(
      Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? response = _undefined,
    Object? question = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
        response: response == _undefined || response == null
            ? _instance.response
            : (response as dynamic),
        question: question == _undefined || question == null
            ? _instance.question
            : (question
                as Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question),
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
      TRes> get question {
    final local$question = _instance.question;
    return CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
        local$question, (e) => call(question: e));
  }
}

class _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback<
            TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback(
      this._res);

  TRes _res;

  call({
    dynamic? response,
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question?
        question,
    String? id,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
          TRes>
      get question =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
              .stub(_res);
}

class Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question {
  Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question({
    required this.id,
    required this.text,
    required this.expectedType,
    this.$__typename = 'TreatmentFeedbackQuestion',
  });

  factory Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$text = json['text'];
    final l$expectedType = json['expectedType'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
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
            is Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question) ||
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

extension UtilityExtension$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
    on Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question {
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question>
      get copyWith =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
    TRes> {
  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
        instance,
    TRes Function(
            Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question)
        then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question;

  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question;

  TRes call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
            TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question
      _instance;

  final TRes Function(
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? text = _undefined,
    Object? expectedType = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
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

class _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question<
            TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$feedback$question(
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

class Mutation$TreatmentUpsert$treatmentUpsert$treatment$session {
  Mutation$TreatmentUpsert$treatmentUpsert$treatment$session({
    required this.id,
    this.finishedAt,
    required this.startedAt,
    this.$__typename = 'TreatmentSession',
  });

  factory Mutation$TreatmentUpsert$treatmentUpsert$treatment$session.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$finishedAt = json['finishedAt'];
    final l$startedAt = json['startedAt'];
    final l$$__typename = json['__typename'];
    return Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
      id: (l$id as String),
      finishedAt: (l$finishedAt as String?),
      startedAt: (l$startedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? finishedAt;

  final String startedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$finishedAt = finishedAt;
    _resultData['finishedAt'] = l$finishedAt;
    final l$startedAt = startedAt;
    _resultData['startedAt'] = l$startedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$finishedAt = finishedAt;
    final l$startedAt = startedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$finishedAt,
      l$startedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$TreatmentUpsert$treatmentUpsert$treatment$session) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$finishedAt = finishedAt;
    final lOther$finishedAt = other.finishedAt;
    if (l$finishedAt != lOther$finishedAt) {
      return false;
    }
    final l$startedAt = startedAt;
    final lOther$startedAt = other.startedAt;
    if (l$startedAt != lOther$startedAt) {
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

extension UtilityExtension$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session
    on Mutation$TreatmentUpsert$treatmentUpsert$treatment$session {
  CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
          Mutation$TreatmentUpsert$treatmentUpsert$treatment$session>
      get copyWith =>
          CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
    TRes> {
  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
    Mutation$TreatmentUpsert$treatmentUpsert$treatment$session instance,
    TRes Function(Mutation$TreatmentUpsert$treatmentUpsert$treatment$session)
        then,
  ) = _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session;

  factory CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session;

  TRes call({
    String? id,
    String? finishedAt,
    String? startedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
            TRes> {
  _CopyWithImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
    this._instance,
    this._then,
  );

  final Mutation$TreatmentUpsert$treatmentUpsert$treatment$session _instance;

  final TRes Function(
      Mutation$TreatmentUpsert$treatmentUpsert$treatment$session) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? finishedAt = _undefined,
    Object? startedAt = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        finishedAt: finishedAt == _undefined
            ? _instance.finishedAt
            : (finishedAt as String?),
        startedAt: startedAt == _undefined || startedAt == null
            ? _instance.startedAt
            : (startedAt as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
        TRes>
    implements
        CopyWith$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session<
            TRes> {
  _CopyWithStubImpl$Mutation$TreatmentUpsert$treatmentUpsert$treatment$session(
      this._res);

  TRes _res;

  call({
    String? id,
    String? finishedAt,
    String? startedAt,
    String? $__typename,
  }) =>
      _res;
}
