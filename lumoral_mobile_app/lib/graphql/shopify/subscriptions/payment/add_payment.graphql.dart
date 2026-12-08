import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$addPayment {
  factory Variables$Mutation$addPayment({
    required String customerId,
    required String stripeId,
    required String paymentMethodId,
  }) =>
      Variables$Mutation$addPayment._({
        r'customerId': customerId,
        r'stripeId': stripeId,
        r'paymentMethodId': paymentMethodId,
      });

  Variables$Mutation$addPayment._(this._$data);

  factory Variables$Mutation$addPayment.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$customerId = data['customerId'];
    result$data['customerId'] = (l$customerId as String);
    final l$stripeId = data['stripeId'];
    result$data['stripeId'] = (l$stripeId as String);
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = (l$paymentMethodId as String);
    return Variables$Mutation$addPayment._(result$data);
  }

  Map<String, dynamic> _$data;

  String get customerId => (_$data['customerId'] as String);

  String get stripeId => (_$data['stripeId'] as String);

  String get paymentMethodId => (_$data['paymentMethodId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$customerId = customerId;
    result$data['customerId'] = l$customerId;
    final l$stripeId = stripeId;
    result$data['stripeId'] = l$stripeId;
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Variables$Mutation$addPayment<Variables$Mutation$addPayment>
      get copyWith => CopyWith$Variables$Mutation$addPayment(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$addPayment) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerId = customerId;
    final lOther$customerId = other.customerId;
    if (l$customerId != lOther$customerId) {
      return false;
    }
    final l$stripeId = stripeId;
    final lOther$stripeId = other.stripeId;
    if (l$stripeId != lOther$stripeId) {
      return false;
    }
    final l$paymentMethodId = paymentMethodId;
    final lOther$paymentMethodId = other.paymentMethodId;
    if (l$paymentMethodId != lOther$paymentMethodId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$customerId = customerId;
    final l$stripeId = stripeId;
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([
      l$customerId,
      l$stripeId,
      l$paymentMethodId,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$addPayment<TRes> {
  factory CopyWith$Variables$Mutation$addPayment(
    Variables$Mutation$addPayment instance,
    TRes Function(Variables$Mutation$addPayment) then,
  ) = _CopyWithImpl$Variables$Mutation$addPayment;

  factory CopyWith$Variables$Mutation$addPayment.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$addPayment;

  TRes call({
    String? customerId,
    String? stripeId,
    String? paymentMethodId,
  });
}

class _CopyWithImpl$Variables$Mutation$addPayment<TRes>
    implements CopyWith$Variables$Mutation$addPayment<TRes> {
  _CopyWithImpl$Variables$Mutation$addPayment(
    this._instance,
    this._then,
  );

  final Variables$Mutation$addPayment _instance;

  final TRes Function(Variables$Mutation$addPayment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerId = _undefined,
    Object? stripeId = _undefined,
    Object? paymentMethodId = _undefined,
  }) =>
      _then(Variables$Mutation$addPayment._({
        ..._instance._$data,
        if (customerId != _undefined && customerId != null)
          'customerId': (customerId as String),
        if (stripeId != _undefined && stripeId != null)
          'stripeId': (stripeId as String),
        if (paymentMethodId != _undefined && paymentMethodId != null)
          'paymentMethodId': (paymentMethodId as String),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$addPayment<TRes>
    implements CopyWith$Variables$Mutation$addPayment<TRes> {
  _CopyWithStubImpl$Variables$Mutation$addPayment(this._res);

  TRes _res;

  call({
    String? customerId,
    String? stripeId,
    String? paymentMethodId,
  }) =>
      _res;
}

class Mutation$addPayment {
  Mutation$addPayment({
    this.customerPaymentMethodRemoteCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$addPayment.fromJson(Map<String, dynamic> json) {
    final l$customerPaymentMethodRemoteCreate =
        json['customerPaymentMethodRemoteCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$addPayment(
      customerPaymentMethodRemoteCreate: l$customerPaymentMethodRemoteCreate ==
              null
          ? null
          : Mutation$addPayment$customerPaymentMethodRemoteCreate.fromJson(
              (l$customerPaymentMethodRemoteCreate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$addPayment$customerPaymentMethodRemoteCreate?
      customerPaymentMethodRemoteCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customerPaymentMethodRemoteCreate =
        customerPaymentMethodRemoteCreate;
    _resultData['customerPaymentMethodRemoteCreate'] =
        l$customerPaymentMethodRemoteCreate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customerPaymentMethodRemoteCreate =
        customerPaymentMethodRemoteCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customerPaymentMethodRemoteCreate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addPayment) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerPaymentMethodRemoteCreate =
        customerPaymentMethodRemoteCreate;
    final lOther$customerPaymentMethodRemoteCreate =
        other.customerPaymentMethodRemoteCreate;
    if (l$customerPaymentMethodRemoteCreate !=
        lOther$customerPaymentMethodRemoteCreate) {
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

extension UtilityExtension$Mutation$addPayment on Mutation$addPayment {
  CopyWith$Mutation$addPayment<Mutation$addPayment> get copyWith =>
      CopyWith$Mutation$addPayment(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$addPayment<TRes> {
  factory CopyWith$Mutation$addPayment(
    Mutation$addPayment instance,
    TRes Function(Mutation$addPayment) then,
  ) = _CopyWithImpl$Mutation$addPayment;

  factory CopyWith$Mutation$addPayment.stub(TRes res) =
      _CopyWithStubImpl$Mutation$addPayment;

  TRes call({
    Mutation$addPayment$customerPaymentMethodRemoteCreate?
        customerPaymentMethodRemoteCreate,
    String? $__typename,
  });
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes>
      get customerPaymentMethodRemoteCreate;
}

class _CopyWithImpl$Mutation$addPayment<TRes>
    implements CopyWith$Mutation$addPayment<TRes> {
  _CopyWithImpl$Mutation$addPayment(
    this._instance,
    this._then,
  );

  final Mutation$addPayment _instance;

  final TRes Function(Mutation$addPayment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerPaymentMethodRemoteCreate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addPayment(
        customerPaymentMethodRemoteCreate:
            customerPaymentMethodRemoteCreate == _undefined
                ? _instance.customerPaymentMethodRemoteCreate
                : (customerPaymentMethodRemoteCreate
                    as Mutation$addPayment$customerPaymentMethodRemoteCreate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes>
      get customerPaymentMethodRemoteCreate {
    final local$customerPaymentMethodRemoteCreate =
        _instance.customerPaymentMethodRemoteCreate;
    return local$customerPaymentMethodRemoteCreate == null
        ? CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate.stub(
            _then(_instance))
        : CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate(
            local$customerPaymentMethodRemoteCreate,
            (e) => call(customerPaymentMethodRemoteCreate: e));
  }
}

class _CopyWithStubImpl$Mutation$addPayment<TRes>
    implements CopyWith$Mutation$addPayment<TRes> {
  _CopyWithStubImpl$Mutation$addPayment(this._res);

  TRes _res;

  call({
    Mutation$addPayment$customerPaymentMethodRemoteCreate?
        customerPaymentMethodRemoteCreate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes>
      get customerPaymentMethodRemoteCreate =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate.stub(
              _res);
}

const documentNodeMutationaddPayment = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'addPayment'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'customerId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'stripeId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'paymentMethodId')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customerPaymentMethodRemoteCreate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'customerId'),
            value: VariableNode(name: NameNode(value: 'customerId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'remoteReference'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'stripePaymentMethod'),
                value: ObjectValueNode(fields: [
                  ObjectFieldNode(
                    name: NameNode(value: 'customerId'),
                    value: VariableNode(name: NameNode(value: 'stripeId')),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'paymentMethodId'),
                    value:
                        VariableNode(name: NameNode(value: 'paymentMethodId')),
                  ),
                ]),
              )
            ]),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'customerPaymentMethod'),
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
                name: NameNode(value: 'instrument'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  InlineFragmentNode(
                    typeCondition: TypeConditionNode(
                        on: NamedTypeNode(
                      name: NameNode(value: 'CustomerCreditCard'),
                      isNonNull: false,
                    )),
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'source'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'maskedNumber'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'brand'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastDigits'),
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
            name: NameNode(value: 'userErrors'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'field'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'message'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'code'),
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
Mutation$addPayment _parserFn$Mutation$addPayment(Map<String, dynamic> data) =>
    Mutation$addPayment.fromJson(data);
typedef OnMutationCompleted$Mutation$addPayment = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$addPayment?,
);

class Options$Mutation$addPayment
    extends graphql.MutationOptions<Mutation$addPayment> {
  Options$Mutation$addPayment({
    String? operationName,
    required Variables$Mutation$addPayment variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addPayment? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$addPayment? onCompleted,
    graphql.OnMutationUpdate<Mutation$addPayment>? update,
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
                    data == null ? null : _parserFn$Mutation$addPayment(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationaddPayment,
          parserFn: _parserFn$Mutation$addPayment,
        );

  final OnMutationCompleted$Mutation$addPayment? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$addPayment
    extends graphql.WatchQueryOptions<Mutation$addPayment> {
  WatchOptions$Mutation$addPayment({
    String? operationName,
    required Variables$Mutation$addPayment variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addPayment? typedOptimisticResult,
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
          document: documentNodeMutationaddPayment,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$addPayment,
        );
}

extension ClientExtension$Mutation$addPayment on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$addPayment>> mutate$addPayment(
          Options$Mutation$addPayment options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$addPayment> watchMutation$addPayment(
          WatchOptions$Mutation$addPayment options) =>
      this.watchMutation(options);
}

class Mutation$addPayment$HookResult {
  Mutation$addPayment$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$addPayment runMutation;

  final graphql.QueryResult<Mutation$addPayment> result;
}

Mutation$addPayment$HookResult useMutation$addPayment(
    [WidgetOptions$Mutation$addPayment? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$addPayment());
  return Mutation$addPayment$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$addPayment> useWatchMutation$addPayment(
        WatchOptions$Mutation$addPayment options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$addPayment
    extends graphql.MutationOptions<Mutation$addPayment> {
  WidgetOptions$Mutation$addPayment({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$addPayment? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$addPayment? onCompleted,
    graphql.OnMutationUpdate<Mutation$addPayment>? update,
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
                    data == null ? null : _parserFn$Mutation$addPayment(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationaddPayment,
          parserFn: _parserFn$Mutation$addPayment,
        );

  final OnMutationCompleted$Mutation$addPayment? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$addPayment
    = graphql.MultiSourceResult<Mutation$addPayment> Function(
  Variables$Mutation$addPayment, {
  Object? optimisticResult,
  Mutation$addPayment? typedOptimisticResult,
});
typedef Builder$Mutation$addPayment = widgets.Widget Function(
  RunMutation$Mutation$addPayment,
  graphql.QueryResult<Mutation$addPayment>?,
);

class Mutation$addPayment$Widget
    extends graphql_flutter.Mutation<Mutation$addPayment> {
  Mutation$addPayment$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$addPayment? options,
    required Builder$Mutation$addPayment builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$addPayment(),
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

class Mutation$addPayment$customerPaymentMethodRemoteCreate {
  Mutation$addPayment$customerPaymentMethodRemoteCreate({
    this.customerPaymentMethod,
    required this.userErrors,
    this.$__typename = 'CustomerPaymentMethodRemoteCreatePayload',
  });

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate.fromJson(
      Map<String, dynamic> json) {
    final l$customerPaymentMethod = json['customerPaymentMethod'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate(
      customerPaymentMethod: l$customerPaymentMethod == null
          ? null
          : Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
              .fromJson((l$customerPaymentMethod as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod?
      customerPaymentMethod;

  final List<Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customerPaymentMethod = customerPaymentMethod;
    _resultData['customerPaymentMethod'] = l$customerPaymentMethod?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customerPaymentMethod = customerPaymentMethod;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customerPaymentMethod,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$addPayment$customerPaymentMethodRemoteCreate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerPaymentMethod = customerPaymentMethod;
    final lOther$customerPaymentMethod = other.customerPaymentMethod;
    if (l$customerPaymentMethod != lOther$customerPaymentMethod) {
      return false;
    }
    final l$userErrors = userErrors;
    final lOther$userErrors = other.userErrors;
    if (l$userErrors.length != lOther$userErrors.length) {
      return false;
    }
    for (int i = 0; i < l$userErrors.length; i++) {
      final l$userErrors$entry = l$userErrors[i];
      final lOther$userErrors$entry = lOther$userErrors[i];
      if (l$userErrors$entry != lOther$userErrors$entry) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate
    on Mutation$addPayment$customerPaymentMethodRemoteCreate {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<
          Mutation$addPayment$customerPaymentMethodRemoteCreate>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate(
    Mutation$addPayment$customerPaymentMethodRemoteCreate instance,
    TRes Function(Mutation$addPayment$customerPaymentMethodRemoteCreate) then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate;

  TRes call({
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod?
        customerPaymentMethod,
    List<Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
      TRes> get customerPaymentMethod;
  TRes userErrors(
      Iterable<Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
                      Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate _instance;

  final TRes Function(Mutation$addPayment$customerPaymentMethodRemoteCreate)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerPaymentMethod = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addPayment$customerPaymentMethodRemoteCreate(
        customerPaymentMethod: customerPaymentMethod == _undefined
            ? _instance.customerPaymentMethod
            : (customerPaymentMethod
                as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
      TRes> get customerPaymentMethod {
    final local$customerPaymentMethod = _instance.customerPaymentMethod;
    return local$customerPaymentMethod == null
        ? CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
            .stub(_then(_instance))
        : CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
            local$customerPaymentMethod, (e) => call(customerPaymentMethod: e));
  }

  TRes userErrors(
          Iterable<Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
                          Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate<TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate(
      this._res);

  TRes _res;

  call({
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod?
        customerPaymentMethod,
    List<Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
          TRes>
      get customerPaymentMethod =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod({
    required this.id,
    this.instrument,
    this.$__typename = 'CustomerPaymentMethod',
  });

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$instrument = json['instrument'];
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
      id: (l$id as String),
      instrument: l$instrument == null
          ? null
          : Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
              .fromJson((l$instrument as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument?
      instrument;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$instrument = instrument;
    _resultData['instrument'] = l$instrument?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$instrument = instrument;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$instrument,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$instrument = instrument;
    final lOther$instrument = other.instrument;
    if (l$instrument != lOther$instrument) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
        instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod;

  TRes call({
    String? id,
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument?
        instrument,
    String? $__typename,
  });
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
      TRes> get instrument;
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod
      _instance;

  final TRes Function(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? instrument = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        instrument: instrument == _undefined
            ? _instance.instrument
            : (instrument
                as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
      TRes> get instrument {
    final local$instrument = _instance.instrument;
    return local$instrument == null
        ? CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
            .stub(_then(_instance))
        : CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
            local$instrument, (e) => call(instrument: e));
  }
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument?
        instrument,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
          TRes>
      get instrument =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
              .stub(_res);
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
      {required this.$__typename});

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "CustomerCreditCard":
        return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard
            .fromJson(json);

      case "CustomerPaypalBillingAgreement":
        return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement
            .fromJson(json);

      case "CustomerShopPayAgreement":
        return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
            $__typename: (l$$__typename as String));
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard)
        customerCreditCard,
    required _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement)
        customerPaypalBillingAgreement,
    required _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement)
        customerShopPayAgreement,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CustomerCreditCard":
        return customerCreditCard(this
            as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard);

      case "CustomerPaypalBillingAgreement":
        return customerPaypalBillingAgreement(this
            as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement);

      case "CustomerShopPayAgreement":
        return customerShopPayAgreement(this
            as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard)?
        customerCreditCard,
    _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement)?
        customerPaypalBillingAgreement,
    _T Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement)?
        customerShopPayAgreement,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CustomerCreditCard":
        if (customerCreditCard != null) {
          return customerCreditCard(this
              as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard);
        } else {
          return orElse();
        }

      case "CustomerPaypalBillingAgreement":
        if (customerPaypalBillingAgreement != null) {
          return customerPaypalBillingAgreement(this
              as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement);
        } else {
          return orElse();
        }

      case "CustomerShopPayAgreement":
        if (customerShopPayAgreement != null) {
          return customerShopPayAgreement(this
              as Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
        instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument
      _instance;

  final TRes Function(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard
    implements
        Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard({
    this.source,
    required this.maskedNumber,
    required this.brand,
    required this.lastDigits,
    this.$__typename = 'CustomerCreditCard',
  });

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard.fromJson(
      Map<String, dynamic> json) {
    final l$source = json['source'];
    final l$maskedNumber = json['maskedNumber'];
    final l$brand = json['brand'];
    final l$lastDigits = json['lastDigits'];
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
      source: (l$source as String?),
      maskedNumber: (l$maskedNumber as String),
      brand: (l$brand as String),
      lastDigits: (l$lastDigits as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String? source;

  final String maskedNumber;

  final String brand;

  final String lastDigits;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$source = source;
    _resultData['source'] = l$source;
    final l$maskedNumber = maskedNumber;
    _resultData['maskedNumber'] = l$maskedNumber;
    final l$brand = brand;
    _resultData['brand'] = l$brand;
    final l$lastDigits = lastDigits;
    _resultData['lastDigits'] = l$lastDigits;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$source = source;
    final l$maskedNumber = maskedNumber;
    final l$brand = brand;
    final l$lastDigits = lastDigits;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$source,
      l$maskedNumber,
      l$brand,
      l$lastDigits,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$source = source;
    final lOther$source = other.source;
    if (l$source != lOther$source) {
      return false;
    }
    final l$maskedNumber = maskedNumber;
    final lOther$maskedNumber = other.maskedNumber;
    if (l$maskedNumber != lOther$maskedNumber) {
      return false;
    }
    final l$brand = brand;
    final lOther$brand = other.brand;
    if (l$brand != lOther$brand) {
      return false;
    }
    final l$lastDigits = lastDigits;
    final lOther$lastDigits = other.lastDigits;
    if (l$lastDigits != lOther$lastDigits) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard
        instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard;

  TRes call({
    String? source,
    String? maskedNumber,
    String? brand,
    String? lastDigits,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard
      _instance;

  final TRes Function(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? source = _undefined,
    Object? maskedNumber = _undefined,
    Object? brand = _undefined,
    Object? lastDigits = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
        source: source == _undefined ? _instance.source : (source as String?),
        maskedNumber: maskedNumber == _undefined || maskedNumber == null
            ? _instance.maskedNumber
            : (maskedNumber as String),
        brand: brand == _undefined || brand == null
            ? _instance.brand
            : (brand as String),
        lastDigits: lastDigits == _undefined || lastDigits == null
            ? _instance.lastDigits
            : (lastDigits as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerCreditCard(
      this._res);

  TRes _res;

  call({
    String? source,
    String? maskedNumber,
    String? brand,
    String? lastDigits,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement
    implements
        Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
      {this.$__typename = 'CustomerPaypalBillingAgreement'});

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
        $__typename: (l$$__typename as String));
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement
        instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement
      _instance;

  final TRes Function(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerPaypalBillingAgreement(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement
    implements
        Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
      {this.$__typename = 'CustomerShopPayAgreement'});

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
        $__typename: (l$$__typename as String));
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement
        instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement
      _instance;

  final TRes Function(
          Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$customerPaymentMethod$instrument$$CustomerShopPayAgreement(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors {
  Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors({
    this.field,
    required this.message,
    this.code,
    this.$__typename = 'CustomerPaymentMethodRemoteUserError',
  });

  factory Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$code = json['code'];
    final l$$__typename = json['__typename'];
    return Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      message: (l$message as String),
      code: l$code == null
          ? null
          : fromJson$Enum$CustomerPaymentMethodRemoteUserErrorCode(
              (l$code as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String>? field;

  final String message;

  final Enum$CustomerPaymentMethodRemoteUserErrorCode? code;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$field = field;
    _resultData['field'] = l$field?.map((e) => e).toList();
    final l$message = message;
    _resultData['message'] = l$message;
    final l$code = code;
    _resultData['code'] = l$code == null
        ? null
        : toJson$Enum$CustomerPaymentMethodRemoteUserErrorCode(l$code);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$field = field;
    final l$message = message;
    final l$code = code;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$field == null ? null : Object.hashAll(l$field.map((v) => v)),
      l$message,
      l$code,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$field = field;
    final lOther$field = other.field;
    if (l$field != null && lOther$field != null) {
      if (l$field.length != lOther$field.length) {
        return false;
      }
      for (int i = 0; i < l$field.length; i++) {
        final l$field$entry = l$field[i];
        final lOther$field$entry = lOther$field[i];
        if (l$field$entry != lOther$field$entry) {
          return false;
        }
      }
    } else if (l$field != lOther$field) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$code = code;
    final lOther$code = other.code;
    if (l$code != lOther$code) {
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

extension UtilityExtension$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors
    on Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors {
  CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
          Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors>
      get copyWith =>
          CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
    TRes> {
  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
    Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors instance,
    TRes Function(
            Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors;

  factory CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    Enum$CustomerPaymentMethodRemoteUserErrorCode? code,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors
      _instance;

  final TRes Function(
      Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? code = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        code: code == _undefined
            ? _instance.code
            : (code as Enum$CustomerPaymentMethodRemoteUserErrorCode?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$addPayment$customerPaymentMethodRemoteCreate$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    Enum$CustomerPaymentMethodRemoteUserErrorCode? code,
    String? $__typename,
  }) =>
      _res;
}
