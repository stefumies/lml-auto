import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CustomerDelete {
  factory Variables$Mutation$CustomerDelete(
          {required Input$CustomerDeleteInput input}) =>
      Variables$Mutation$CustomerDelete._({
        r'input': input,
      });

  Variables$Mutation$CustomerDelete._(this._$data);

  factory Variables$Mutation$CustomerDelete.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$CustomerDeleteInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$CustomerDelete._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CustomerDeleteInput get input =>
      (_$data['input'] as Input$CustomerDeleteInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CustomerDelete<Variables$Mutation$CustomerDelete>
      get copyWith => CopyWith$Variables$Mutation$CustomerDelete(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$CustomerDelete) ||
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

abstract class CopyWith$Variables$Mutation$CustomerDelete<TRes> {
  factory CopyWith$Variables$Mutation$CustomerDelete(
    Variables$Mutation$CustomerDelete instance,
    TRes Function(Variables$Mutation$CustomerDelete) then,
  ) = _CopyWithImpl$Variables$Mutation$CustomerDelete;

  factory CopyWith$Variables$Mutation$CustomerDelete.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CustomerDelete;

  TRes call({Input$CustomerDeleteInput? input});
}

class _CopyWithImpl$Variables$Mutation$CustomerDelete<TRes>
    implements CopyWith$Variables$Mutation$CustomerDelete<TRes> {
  _CopyWithImpl$Variables$Mutation$CustomerDelete(
    this._instance,
    this._then,
  );

  final Variables$Mutation$CustomerDelete _instance;

  final TRes Function(Variables$Mutation$CustomerDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$CustomerDelete._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$CustomerDeleteInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$CustomerDelete<TRes>
    implements CopyWith$Variables$Mutation$CustomerDelete<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CustomerDelete(this._res);

  TRes _res;

  call({Input$CustomerDeleteInput? input}) => _res;
}

class Mutation$CustomerDelete {
  Mutation$CustomerDelete({
    required this.customerDelete,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CustomerDelete.fromJson(Map<String, dynamic> json) {
    final l$customerDelete = json['customerDelete'];
    final l$$__typename = json['__typename'];
    return Mutation$CustomerDelete(
      customerDelete: Mutation$CustomerDelete$customerDelete.fromJson(
          (l$customerDelete as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CustomerDelete$customerDelete customerDelete;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customerDelete = customerDelete;
    _resultData['customerDelete'] = l$customerDelete.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customerDelete = customerDelete;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customerDelete,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$CustomerDelete) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerDelete = customerDelete;
    final lOther$customerDelete = other.customerDelete;
    if (l$customerDelete != lOther$customerDelete) {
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

extension UtilityExtension$Mutation$CustomerDelete on Mutation$CustomerDelete {
  CopyWith$Mutation$CustomerDelete<Mutation$CustomerDelete> get copyWith =>
      CopyWith$Mutation$CustomerDelete(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CustomerDelete<TRes> {
  factory CopyWith$Mutation$CustomerDelete(
    Mutation$CustomerDelete instance,
    TRes Function(Mutation$CustomerDelete) then,
  ) = _CopyWithImpl$Mutation$CustomerDelete;

  factory CopyWith$Mutation$CustomerDelete.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CustomerDelete;

  TRes call({
    Mutation$CustomerDelete$customerDelete? customerDelete,
    String? $__typename,
  });
  CopyWith$Mutation$CustomerDelete$customerDelete<TRes> get customerDelete;
}

class _CopyWithImpl$Mutation$CustomerDelete<TRes>
    implements CopyWith$Mutation$CustomerDelete<TRes> {
  _CopyWithImpl$Mutation$CustomerDelete(
    this._instance,
    this._then,
  );

  final Mutation$CustomerDelete _instance;

  final TRes Function(Mutation$CustomerDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerDelete = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CustomerDelete(
        customerDelete: customerDelete == _undefined || customerDelete == null
            ? _instance.customerDelete
            : (customerDelete as Mutation$CustomerDelete$customerDelete),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$CustomerDelete$customerDelete<TRes> get customerDelete {
    final local$customerDelete = _instance.customerDelete;
    return CopyWith$Mutation$CustomerDelete$customerDelete(
        local$customerDelete, (e) => call(customerDelete: e));
  }
}

class _CopyWithStubImpl$Mutation$CustomerDelete<TRes>
    implements CopyWith$Mutation$CustomerDelete<TRes> {
  _CopyWithStubImpl$Mutation$CustomerDelete(this._res);

  TRes _res;

  call({
    Mutation$CustomerDelete$customerDelete? customerDelete,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$CustomerDelete$customerDelete<TRes> get customerDelete =>
      CopyWith$Mutation$CustomerDelete$customerDelete.stub(_res);
}

const documentNodeMutationCustomerDelete = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'CustomerDelete'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'CustomerDeleteInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customerDelete'),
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
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Mutation$CustomerDelete _parserFn$Mutation$CustomerDelete(
        Map<String, dynamic> data) =>
    Mutation$CustomerDelete.fromJson(data);
typedef OnMutationCompleted$Mutation$CustomerDelete = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$CustomerDelete?,
);

class Options$Mutation$CustomerDelete
    extends graphql.MutationOptions<Mutation$CustomerDelete> {
  Options$Mutation$CustomerDelete({
    String? operationName,
    required Variables$Mutation$CustomerDelete variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerDelete? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CustomerDelete? onCompleted,
    graphql.OnMutationUpdate<Mutation$CustomerDelete>? update,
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
                        : _parserFn$Mutation$CustomerDelete(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCustomerDelete,
          parserFn: _parserFn$Mutation$CustomerDelete,
        );

  final OnMutationCompleted$Mutation$CustomerDelete? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$CustomerDelete
    extends graphql.WatchQueryOptions<Mutation$CustomerDelete> {
  WatchOptions$Mutation$CustomerDelete({
    String? operationName,
    required Variables$Mutation$CustomerDelete variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerDelete? typedOptimisticResult,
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
          document: documentNodeMutationCustomerDelete,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$CustomerDelete,
        );
}

extension ClientExtension$Mutation$CustomerDelete on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CustomerDelete>> mutate$CustomerDelete(
          Options$Mutation$CustomerDelete options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$CustomerDelete> watchMutation$CustomerDelete(
          WatchOptions$Mutation$CustomerDelete options) =>
      this.watchMutation(options);
}

class Mutation$CustomerDelete$HookResult {
  Mutation$CustomerDelete$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$CustomerDelete runMutation;

  final graphql.QueryResult<Mutation$CustomerDelete> result;
}

Mutation$CustomerDelete$HookResult useMutation$CustomerDelete(
    [WidgetOptions$Mutation$CustomerDelete? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$CustomerDelete());
  return Mutation$CustomerDelete$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CustomerDelete>
    useWatchMutation$CustomerDelete(
            WatchOptions$Mutation$CustomerDelete options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CustomerDelete
    extends graphql.MutationOptions<Mutation$CustomerDelete> {
  WidgetOptions$Mutation$CustomerDelete({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerDelete? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CustomerDelete? onCompleted,
    graphql.OnMutationUpdate<Mutation$CustomerDelete>? update,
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
                        : _parserFn$Mutation$CustomerDelete(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCustomerDelete,
          parserFn: _parserFn$Mutation$CustomerDelete,
        );

  final OnMutationCompleted$Mutation$CustomerDelete? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$CustomerDelete
    = graphql.MultiSourceResult<Mutation$CustomerDelete> Function(
  Variables$Mutation$CustomerDelete, {
  Object? optimisticResult,
  Mutation$CustomerDelete? typedOptimisticResult,
});
typedef Builder$Mutation$CustomerDelete = widgets.Widget Function(
  RunMutation$Mutation$CustomerDelete,
  graphql.QueryResult<Mutation$CustomerDelete>?,
);

class Mutation$CustomerDelete$Widget
    extends graphql_flutter.Mutation<Mutation$CustomerDelete> {
  Mutation$CustomerDelete$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CustomerDelete? options,
    required Builder$Mutation$CustomerDelete builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$CustomerDelete(),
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

class Mutation$CustomerDelete$customerDelete {
  Mutation$CustomerDelete$customerDelete({
    required this.id,
    this.$__typename = 'CustomerDeletePayload',
  });

  factory Mutation$CustomerDelete$customerDelete.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$CustomerDelete$customerDelete(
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
    if (!(other is Mutation$CustomerDelete$customerDelete) ||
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

extension UtilityExtension$Mutation$CustomerDelete$customerDelete
    on Mutation$CustomerDelete$customerDelete {
  CopyWith$Mutation$CustomerDelete$customerDelete<
          Mutation$CustomerDelete$customerDelete>
      get copyWith => CopyWith$Mutation$CustomerDelete$customerDelete(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$CustomerDelete$customerDelete<TRes> {
  factory CopyWith$Mutation$CustomerDelete$customerDelete(
    Mutation$CustomerDelete$customerDelete instance,
    TRes Function(Mutation$CustomerDelete$customerDelete) then,
  ) = _CopyWithImpl$Mutation$CustomerDelete$customerDelete;

  factory CopyWith$Mutation$CustomerDelete$customerDelete.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CustomerDelete$customerDelete;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CustomerDelete$customerDelete<TRes>
    implements CopyWith$Mutation$CustomerDelete$customerDelete<TRes> {
  _CopyWithImpl$Mutation$CustomerDelete$customerDelete(
    this._instance,
    this._then,
  );

  final Mutation$CustomerDelete$customerDelete _instance;

  final TRes Function(Mutation$CustomerDelete$customerDelete) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CustomerDelete$customerDelete(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$CustomerDelete$customerDelete<TRes>
    implements CopyWith$Mutation$CustomerDelete$customerDelete<TRes> {
  _CopyWithStubImpl$Mutation$CustomerDelete$customerDelete(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
