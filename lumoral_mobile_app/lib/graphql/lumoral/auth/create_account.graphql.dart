import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$customerCreate {
  factory Variables$Mutation$customerCreate(
          {required Input$CustomerCreateInput input}) =>
      Variables$Mutation$customerCreate._({
        r'input': input,
      });

  Variables$Mutation$customerCreate._(this._$data);

  factory Variables$Mutation$customerCreate.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$CustomerCreateInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$customerCreate._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CustomerCreateInput get input =>
      (_$data['input'] as Input$CustomerCreateInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$customerCreate<Variables$Mutation$customerCreate>
      get copyWith => CopyWith$Variables$Mutation$customerCreate(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$customerCreate) ||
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

abstract class CopyWith$Variables$Mutation$customerCreate<TRes> {
  factory CopyWith$Variables$Mutation$customerCreate(
    Variables$Mutation$customerCreate instance,
    TRes Function(Variables$Mutation$customerCreate) then,
  ) = _CopyWithImpl$Variables$Mutation$customerCreate;

  factory CopyWith$Variables$Mutation$customerCreate.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$customerCreate;

  TRes call({Input$CustomerCreateInput? input});
}

class _CopyWithImpl$Variables$Mutation$customerCreate<TRes>
    implements CopyWith$Variables$Mutation$customerCreate<TRes> {
  _CopyWithImpl$Variables$Mutation$customerCreate(
    this._instance,
    this._then,
  );

  final Variables$Mutation$customerCreate _instance;

  final TRes Function(Variables$Mutation$customerCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$customerCreate._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$CustomerCreateInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$customerCreate<TRes>
    implements CopyWith$Variables$Mutation$customerCreate<TRes> {
  _CopyWithStubImpl$Variables$Mutation$customerCreate(this._res);

  TRes _res;

  call({Input$CustomerCreateInput? input}) => _res;
}

class Mutation$customerCreate {
  Mutation$customerCreate({
    required this.customerCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$customerCreate.fromJson(Map<String, dynamic> json) {
    final l$customerCreate = json['customerCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$customerCreate(
      customerCreate: Mutation$customerCreate$customerCreate.fromJson(
          (l$customerCreate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$customerCreate$customerCreate customerCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customerCreate = customerCreate;
    _resultData['customerCreate'] = l$customerCreate.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customerCreate = customerCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customerCreate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$customerCreate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerCreate = customerCreate;
    final lOther$customerCreate = other.customerCreate;
    if (l$customerCreate != lOther$customerCreate) {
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

extension UtilityExtension$Mutation$customerCreate on Mutation$customerCreate {
  CopyWith$Mutation$customerCreate<Mutation$customerCreate> get copyWith =>
      CopyWith$Mutation$customerCreate(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$customerCreate<TRes> {
  factory CopyWith$Mutation$customerCreate(
    Mutation$customerCreate instance,
    TRes Function(Mutation$customerCreate) then,
  ) = _CopyWithImpl$Mutation$customerCreate;

  factory CopyWith$Mutation$customerCreate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$customerCreate;

  TRes call({
    Mutation$customerCreate$customerCreate? customerCreate,
    String? $__typename,
  });
  CopyWith$Mutation$customerCreate$customerCreate<TRes> get customerCreate;
}

class _CopyWithImpl$Mutation$customerCreate<TRes>
    implements CopyWith$Mutation$customerCreate<TRes> {
  _CopyWithImpl$Mutation$customerCreate(
    this._instance,
    this._then,
  );

  final Mutation$customerCreate _instance;

  final TRes Function(Mutation$customerCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerCreate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$customerCreate(
        customerCreate: customerCreate == _undefined || customerCreate == null
            ? _instance.customerCreate
            : (customerCreate as Mutation$customerCreate$customerCreate),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$customerCreate$customerCreate<TRes> get customerCreate {
    final local$customerCreate = _instance.customerCreate;
    return CopyWith$Mutation$customerCreate$customerCreate(
        local$customerCreate, (e) => call(customerCreate: e));
  }
}

class _CopyWithStubImpl$Mutation$customerCreate<TRes>
    implements CopyWith$Mutation$customerCreate<TRes> {
  _CopyWithStubImpl$Mutation$customerCreate(this._res);

  TRes _res;

  call({
    Mutation$customerCreate$customerCreate? customerCreate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$customerCreate$customerCreate<TRes> get customerCreate =>
      CopyWith$Mutation$customerCreate$customerCreate.stub(_res);
}

const documentNodeMutationcustomerCreate = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'customerCreate'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'CustomerCreateInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customerCreate'),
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
Mutation$customerCreate _parserFn$Mutation$customerCreate(
        Map<String, dynamic> data) =>
    Mutation$customerCreate.fromJson(data);
typedef OnMutationCompleted$Mutation$customerCreate = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$customerCreate?,
);

class Options$Mutation$customerCreate
    extends graphql.MutationOptions<Mutation$customerCreate> {
  Options$Mutation$customerCreate({
    String? operationName,
    required Variables$Mutation$customerCreate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$customerCreate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$customerCreate? onCompleted,
    graphql.OnMutationUpdate<Mutation$customerCreate>? update,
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
                        : _parserFn$Mutation$customerCreate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcustomerCreate,
          parserFn: _parserFn$Mutation$customerCreate,
        );

  final OnMutationCompleted$Mutation$customerCreate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$customerCreate
    extends graphql.WatchQueryOptions<Mutation$customerCreate> {
  WatchOptions$Mutation$customerCreate({
    String? operationName,
    required Variables$Mutation$customerCreate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$customerCreate? typedOptimisticResult,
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
          document: documentNodeMutationcustomerCreate,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$customerCreate,
        );
}

extension ClientExtension$Mutation$customerCreate on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$customerCreate>> mutate$customerCreate(
          Options$Mutation$customerCreate options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$customerCreate> watchMutation$customerCreate(
          WatchOptions$Mutation$customerCreate options) =>
      this.watchMutation(options);
}

class Mutation$customerCreate$HookResult {
  Mutation$customerCreate$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$customerCreate runMutation;

  final graphql.QueryResult<Mutation$customerCreate> result;
}

Mutation$customerCreate$HookResult useMutation$customerCreate(
    [WidgetOptions$Mutation$customerCreate? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$customerCreate());
  return Mutation$customerCreate$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$customerCreate>
    useWatchMutation$customerCreate(
            WatchOptions$Mutation$customerCreate options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$customerCreate
    extends graphql.MutationOptions<Mutation$customerCreate> {
  WidgetOptions$Mutation$customerCreate({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$customerCreate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$customerCreate? onCompleted,
    graphql.OnMutationUpdate<Mutation$customerCreate>? update,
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
                        : _parserFn$Mutation$customerCreate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcustomerCreate,
          parserFn: _parserFn$Mutation$customerCreate,
        );

  final OnMutationCompleted$Mutation$customerCreate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$customerCreate
    = graphql.MultiSourceResult<Mutation$customerCreate> Function(
  Variables$Mutation$customerCreate, {
  Object? optimisticResult,
  Mutation$customerCreate? typedOptimisticResult,
});
typedef Builder$Mutation$customerCreate = widgets.Widget Function(
  RunMutation$Mutation$customerCreate,
  graphql.QueryResult<Mutation$customerCreate>?,
);

class Mutation$customerCreate$Widget
    extends graphql_flutter.Mutation<Mutation$customerCreate> {
  Mutation$customerCreate$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$customerCreate? options,
    required Builder$Mutation$customerCreate builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$customerCreate(),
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

class Mutation$customerCreate$customerCreate {
  Mutation$customerCreate$customerCreate({
    required this.customer,
    this.$__typename = 'CustomerCreatePayload',
  });

  factory Mutation$customerCreate$customerCreate.fromJson(
      Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Mutation$customerCreate$customerCreate(
      customer: Mutation$customerCreate$customerCreate$customer.fromJson(
          (l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$customerCreate$customerCreate$customer customer;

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
    if (!(other is Mutation$customerCreate$customerCreate) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$customerCreate$customerCreate
    on Mutation$customerCreate$customerCreate {
  CopyWith$Mutation$customerCreate$customerCreate<
          Mutation$customerCreate$customerCreate>
      get copyWith => CopyWith$Mutation$customerCreate$customerCreate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$customerCreate$customerCreate<TRes> {
  factory CopyWith$Mutation$customerCreate$customerCreate(
    Mutation$customerCreate$customerCreate instance,
    TRes Function(Mutation$customerCreate$customerCreate) then,
  ) = _CopyWithImpl$Mutation$customerCreate$customerCreate;

  factory CopyWith$Mutation$customerCreate$customerCreate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$customerCreate$customerCreate;

  TRes call({
    Mutation$customerCreate$customerCreate$customer? customer,
    String? $__typename,
  });
  CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> get customer;
}

class _CopyWithImpl$Mutation$customerCreate$customerCreate<TRes>
    implements CopyWith$Mutation$customerCreate$customerCreate<TRes> {
  _CopyWithImpl$Mutation$customerCreate$customerCreate(
    this._instance,
    this._then,
  );

  final Mutation$customerCreate$customerCreate _instance;

  final TRes Function(Mutation$customerCreate$customerCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$customerCreate$customerCreate(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Mutation$customerCreate$customerCreate$customer),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Mutation$customerCreate$customerCreate$customer(
        local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Mutation$customerCreate$customerCreate<TRes>
    implements CopyWith$Mutation$customerCreate$customerCreate<TRes> {
  _CopyWithStubImpl$Mutation$customerCreate$customerCreate(this._res);

  TRes _res;

  call({
    Mutation$customerCreate$customerCreate$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> get customer =>
      CopyWith$Mutation$customerCreate$customerCreate$customer.stub(_res);
}

class Mutation$customerCreate$customerCreate$customer {
  Mutation$customerCreate$customerCreate$customer({
    required this.id,
    this.$__typename = 'Customer',
  });

  factory Mutation$customerCreate$customerCreate$customer.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$customerCreate$customerCreate$customer(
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
    if (!(other is Mutation$customerCreate$customerCreate$customer) ||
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

extension UtilityExtension$Mutation$customerCreate$customerCreate$customer
    on Mutation$customerCreate$customerCreate$customer {
  CopyWith$Mutation$customerCreate$customerCreate$customer<
          Mutation$customerCreate$customerCreate$customer>
      get copyWith => CopyWith$Mutation$customerCreate$customerCreate$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> {
  factory CopyWith$Mutation$customerCreate$customerCreate$customer(
    Mutation$customerCreate$customerCreate$customer instance,
    TRes Function(Mutation$customerCreate$customerCreate$customer) then,
  ) = _CopyWithImpl$Mutation$customerCreate$customerCreate$customer;

  factory CopyWith$Mutation$customerCreate$customerCreate$customer.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$customerCreate$customerCreate$customer;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$customerCreate$customerCreate$customer<TRes>
    implements CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> {
  _CopyWithImpl$Mutation$customerCreate$customerCreate$customer(
    this._instance,
    this._then,
  );

  final Mutation$customerCreate$customerCreate$customer _instance;

  final TRes Function(Mutation$customerCreate$customerCreate$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$customerCreate$customerCreate$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$customerCreate$customerCreate$customer<TRes>
    implements CopyWith$Mutation$customerCreate$customerCreate$customer<TRes> {
  _CopyWithStubImpl$Mutation$customerCreate$customerCreate$customer(this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}
