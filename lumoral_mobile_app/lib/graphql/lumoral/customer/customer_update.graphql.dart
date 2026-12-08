import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CustomerUpdate {
  factory Variables$Mutation$CustomerUpdate(
          {required Input$CustomerUpdateInput input}) =>
      Variables$Mutation$CustomerUpdate._({
        r'input': input,
      });

  Variables$Mutation$CustomerUpdate._(this._$data);

  factory Variables$Mutation$CustomerUpdate.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] =
        Input$CustomerUpdateInput.fromJson((l$input as Map<String, dynamic>));
    return Variables$Mutation$CustomerUpdate._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CustomerUpdateInput get input =>
      (_$data['input'] as Input$CustomerUpdateInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CustomerUpdate<Variables$Mutation$CustomerUpdate>
      get copyWith => CopyWith$Variables$Mutation$CustomerUpdate(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$CustomerUpdate) ||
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

abstract class CopyWith$Variables$Mutation$CustomerUpdate<TRes> {
  factory CopyWith$Variables$Mutation$CustomerUpdate(
    Variables$Mutation$CustomerUpdate instance,
    TRes Function(Variables$Mutation$CustomerUpdate) then,
  ) = _CopyWithImpl$Variables$Mutation$CustomerUpdate;

  factory CopyWith$Variables$Mutation$CustomerUpdate.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CustomerUpdate;

  TRes call({Input$CustomerUpdateInput? input});
}

class _CopyWithImpl$Variables$Mutation$CustomerUpdate<TRes>
    implements CopyWith$Variables$Mutation$CustomerUpdate<TRes> {
  _CopyWithImpl$Variables$Mutation$CustomerUpdate(
    this._instance,
    this._then,
  );

  final Variables$Mutation$CustomerUpdate _instance;

  final TRes Function(Variables$Mutation$CustomerUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) =>
      _then(Variables$Mutation$CustomerUpdate._({
        ..._instance._$data,
        if (input != _undefined && input != null)
          'input': (input as Input$CustomerUpdateInput),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$CustomerUpdate<TRes>
    implements CopyWith$Variables$Mutation$CustomerUpdate<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CustomerUpdate(this._res);

  TRes _res;

  call({Input$CustomerUpdateInput? input}) => _res;
}

class Mutation$CustomerUpdate {
  Mutation$CustomerUpdate({
    required this.customerUpdate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CustomerUpdate.fromJson(Map<String, dynamic> json) {
    final l$customerUpdate = json['customerUpdate'];
    final l$$__typename = json['__typename'];
    return Mutation$CustomerUpdate(
      customerUpdate: Mutation$CustomerUpdate$customerUpdate.fromJson(
          (l$customerUpdate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CustomerUpdate$customerUpdate customerUpdate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$customerUpdate = customerUpdate;
    _resultData['customerUpdate'] = l$customerUpdate.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$customerUpdate = customerUpdate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$customerUpdate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$CustomerUpdate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerUpdate = customerUpdate;
    final lOther$customerUpdate = other.customerUpdate;
    if (l$customerUpdate != lOther$customerUpdate) {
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

extension UtilityExtension$Mutation$CustomerUpdate on Mutation$CustomerUpdate {
  CopyWith$Mutation$CustomerUpdate<Mutation$CustomerUpdate> get copyWith =>
      CopyWith$Mutation$CustomerUpdate(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$CustomerUpdate<TRes> {
  factory CopyWith$Mutation$CustomerUpdate(
    Mutation$CustomerUpdate instance,
    TRes Function(Mutation$CustomerUpdate) then,
  ) = _CopyWithImpl$Mutation$CustomerUpdate;

  factory CopyWith$Mutation$CustomerUpdate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CustomerUpdate;

  TRes call({
    Mutation$CustomerUpdate$customerUpdate? customerUpdate,
    String? $__typename,
  });
  CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> get customerUpdate;
}

class _CopyWithImpl$Mutation$CustomerUpdate<TRes>
    implements CopyWith$Mutation$CustomerUpdate<TRes> {
  _CopyWithImpl$Mutation$CustomerUpdate(
    this._instance,
    this._then,
  );

  final Mutation$CustomerUpdate _instance;

  final TRes Function(Mutation$CustomerUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerUpdate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CustomerUpdate(
        customerUpdate: customerUpdate == _undefined || customerUpdate == null
            ? _instance.customerUpdate
            : (customerUpdate as Mutation$CustomerUpdate$customerUpdate),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> get customerUpdate {
    final local$customerUpdate = _instance.customerUpdate;
    return CopyWith$Mutation$CustomerUpdate$customerUpdate(
        local$customerUpdate, (e) => call(customerUpdate: e));
  }
}

class _CopyWithStubImpl$Mutation$CustomerUpdate<TRes>
    implements CopyWith$Mutation$CustomerUpdate<TRes> {
  _CopyWithStubImpl$Mutation$CustomerUpdate(this._res);

  TRes _res;

  call({
    Mutation$CustomerUpdate$customerUpdate? customerUpdate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> get customerUpdate =>
      CopyWith$Mutation$CustomerUpdate$customerUpdate.stub(_res);
}

const documentNodeMutationCustomerUpdate = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'CustomerUpdate'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'input')),
        type: NamedTypeNode(
          name: NameNode(value: 'CustomerUpdateInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'customerUpdate'),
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
                name: NameNode(value: 'fullName'),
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
                name: NameNode(value: 'deviceSerialNumber'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'timeZone'),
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
Mutation$CustomerUpdate _parserFn$Mutation$CustomerUpdate(
        Map<String, dynamic> data) =>
    Mutation$CustomerUpdate.fromJson(data);
typedef OnMutationCompleted$Mutation$CustomerUpdate = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$CustomerUpdate?,
);

class Options$Mutation$CustomerUpdate
    extends graphql.MutationOptions<Mutation$CustomerUpdate> {
  Options$Mutation$CustomerUpdate({
    String? operationName,
    required Variables$Mutation$CustomerUpdate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerUpdate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CustomerUpdate? onCompleted,
    graphql.OnMutationUpdate<Mutation$CustomerUpdate>? update,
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
                        : _parserFn$Mutation$CustomerUpdate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCustomerUpdate,
          parserFn: _parserFn$Mutation$CustomerUpdate,
        );

  final OnMutationCompleted$Mutation$CustomerUpdate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$CustomerUpdate
    extends graphql.WatchQueryOptions<Mutation$CustomerUpdate> {
  WatchOptions$Mutation$CustomerUpdate({
    String? operationName,
    required Variables$Mutation$CustomerUpdate variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerUpdate? typedOptimisticResult,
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
          document: documentNodeMutationCustomerUpdate,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$CustomerUpdate,
        );
}

extension ClientExtension$Mutation$CustomerUpdate on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CustomerUpdate>> mutate$CustomerUpdate(
          Options$Mutation$CustomerUpdate options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$CustomerUpdate> watchMutation$CustomerUpdate(
          WatchOptions$Mutation$CustomerUpdate options) =>
      this.watchMutation(options);
}

class Mutation$CustomerUpdate$HookResult {
  Mutation$CustomerUpdate$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$CustomerUpdate runMutation;

  final graphql.QueryResult<Mutation$CustomerUpdate> result;
}

Mutation$CustomerUpdate$HookResult useMutation$CustomerUpdate(
    [WidgetOptions$Mutation$CustomerUpdate? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$CustomerUpdate());
  return Mutation$CustomerUpdate$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CustomerUpdate>
    useWatchMutation$CustomerUpdate(
            WatchOptions$Mutation$CustomerUpdate options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CustomerUpdate
    extends graphql.MutationOptions<Mutation$CustomerUpdate> {
  WidgetOptions$Mutation$CustomerUpdate({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CustomerUpdate? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CustomerUpdate? onCompleted,
    graphql.OnMutationUpdate<Mutation$CustomerUpdate>? update,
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
                        : _parserFn$Mutation$CustomerUpdate(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationCustomerUpdate,
          parserFn: _parserFn$Mutation$CustomerUpdate,
        );

  final OnMutationCompleted$Mutation$CustomerUpdate? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$CustomerUpdate
    = graphql.MultiSourceResult<Mutation$CustomerUpdate> Function(
  Variables$Mutation$CustomerUpdate, {
  Object? optimisticResult,
  Mutation$CustomerUpdate? typedOptimisticResult,
});
typedef Builder$Mutation$CustomerUpdate = widgets.Widget Function(
  RunMutation$Mutation$CustomerUpdate,
  graphql.QueryResult<Mutation$CustomerUpdate>?,
);

class Mutation$CustomerUpdate$Widget
    extends graphql_flutter.Mutation<Mutation$CustomerUpdate> {
  Mutation$CustomerUpdate$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CustomerUpdate? options,
    required Builder$Mutation$CustomerUpdate builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$CustomerUpdate(),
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

class Mutation$CustomerUpdate$customerUpdate {
  Mutation$CustomerUpdate$customerUpdate({
    required this.customer,
    this.$__typename = 'CustomerUpdatePayload',
  });

  factory Mutation$CustomerUpdate$customerUpdate.fromJson(
      Map<String, dynamic> json) {
    final l$customer = json['customer'];
    final l$$__typename = json['__typename'];
    return Mutation$CustomerUpdate$customerUpdate(
      customer: Mutation$CustomerUpdate$customerUpdate$customer.fromJson(
          (l$customer as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CustomerUpdate$customerUpdate$customer customer;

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
    if (!(other is Mutation$CustomerUpdate$customerUpdate) ||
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

extension UtilityExtension$Mutation$CustomerUpdate$customerUpdate
    on Mutation$CustomerUpdate$customerUpdate {
  CopyWith$Mutation$CustomerUpdate$customerUpdate<
          Mutation$CustomerUpdate$customerUpdate>
      get copyWith => CopyWith$Mutation$CustomerUpdate$customerUpdate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> {
  factory CopyWith$Mutation$CustomerUpdate$customerUpdate(
    Mutation$CustomerUpdate$customerUpdate instance,
    TRes Function(Mutation$CustomerUpdate$customerUpdate) then,
  ) = _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate;

  factory CopyWith$Mutation$CustomerUpdate$customerUpdate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate;

  TRes call({
    Mutation$CustomerUpdate$customerUpdate$customer? customer,
    String? $__typename,
  });
  CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> get customer;
}

class _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate<TRes>
    implements CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> {
  _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate(
    this._instance,
    this._then,
  );

  final Mutation$CustomerUpdate$customerUpdate _instance;

  final TRes Function(Mutation$CustomerUpdate$customerUpdate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customer = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CustomerUpdate$customerUpdate(
        customer: customer == _undefined || customer == null
            ? _instance.customer
            : (customer as Mutation$CustomerUpdate$customerUpdate$customer),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> get customer {
    final local$customer = _instance.customer;
    return CopyWith$Mutation$CustomerUpdate$customerUpdate$customer(
        local$customer, (e) => call(customer: e));
  }
}

class _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate<TRes>
    implements CopyWith$Mutation$CustomerUpdate$customerUpdate<TRes> {
  _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate(this._res);

  TRes _res;

  call({
    Mutation$CustomerUpdate$customerUpdate$customer? customer,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> get customer =>
      CopyWith$Mutation$CustomerUpdate$customerUpdate$customer.stub(_res);
}

class Mutation$CustomerUpdate$customerUpdate$customer {
  Mutation$CustomerUpdate$customerUpdate$customer({
    required this.id,
    required this.fullName,
    required this.email,
    this.deviceSerialNumber,
    required this.timeZone,
    required this.languageCode,
    this.$__typename = 'Customer',
  });

  factory Mutation$CustomerUpdate$customerUpdate$customer.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$fullName = json['fullName'];
    final l$email = json['email'];
    final l$deviceSerialNumber = json['deviceSerialNumber'];
    final l$timeZone = json['timeZone'];
    final l$languageCode = json['languageCode'];
    final l$$__typename = json['__typename'];
    return Mutation$CustomerUpdate$customerUpdate$customer(
      id: (l$id as String),
      fullName: (l$fullName as String),
      email: (l$email as String),
      deviceSerialNumber: (l$deviceSerialNumber as String?),
      timeZone: (l$timeZone as String),
      languageCode: fromJson$Enum$LanguageCode((l$languageCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String fullName;

  final String email;

  final String? deviceSerialNumber;

  final String timeZone;

  final Enum$LanguageCode languageCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$fullName = fullName;
    _resultData['fullName'] = l$fullName;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$deviceSerialNumber = deviceSerialNumber;
    _resultData['deviceSerialNumber'] = l$deviceSerialNumber;
    final l$timeZone = timeZone;
    _resultData['timeZone'] = l$timeZone;
    final l$languageCode = languageCode;
    _resultData['languageCode'] = toJson$Enum$LanguageCode(l$languageCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$fullName = fullName;
    final l$email = email;
    final l$deviceSerialNumber = deviceSerialNumber;
    final l$timeZone = timeZone;
    final l$languageCode = languageCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$fullName,
      l$email,
      l$deviceSerialNumber,
      l$timeZone,
      l$languageCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$CustomerUpdate$customerUpdate$customer) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$deviceSerialNumber = deviceSerialNumber;
    final lOther$deviceSerialNumber = other.deviceSerialNumber;
    if (l$deviceSerialNumber != lOther$deviceSerialNumber) {
      return false;
    }
    final l$timeZone = timeZone;
    final lOther$timeZone = other.timeZone;
    if (l$timeZone != lOther$timeZone) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (l$languageCode != lOther$languageCode) {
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

extension UtilityExtension$Mutation$CustomerUpdate$customerUpdate$customer
    on Mutation$CustomerUpdate$customerUpdate$customer {
  CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<
          Mutation$CustomerUpdate$customerUpdate$customer>
      get copyWith => CopyWith$Mutation$CustomerUpdate$customerUpdate$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> {
  factory CopyWith$Mutation$CustomerUpdate$customerUpdate$customer(
    Mutation$CustomerUpdate$customerUpdate$customer instance,
    TRes Function(Mutation$CustomerUpdate$customerUpdate$customer) then,
  ) = _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate$customer;

  factory CopyWith$Mutation$CustomerUpdate$customerUpdate$customer.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate$customer;

  TRes call({
    String? id,
    String? fullName,
    String? email,
    String? deviceSerialNumber,
    String? timeZone,
    Enum$LanguageCode? languageCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate$customer<TRes>
    implements CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> {
  _CopyWithImpl$Mutation$CustomerUpdate$customerUpdate$customer(
    this._instance,
    this._then,
  );

  final Mutation$CustomerUpdate$customerUpdate$customer _instance;

  final TRes Function(Mutation$CustomerUpdate$customerUpdate$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? fullName = _undefined,
    Object? email = _undefined,
    Object? deviceSerialNumber = _undefined,
    Object? timeZone = _undefined,
    Object? languageCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$CustomerUpdate$customerUpdate$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        fullName: fullName == _undefined || fullName == null
            ? _instance.fullName
            : (fullName as String),
        email: email == _undefined || email == null
            ? _instance.email
            : (email as String),
        deviceSerialNumber: deviceSerialNumber == _undefined
            ? _instance.deviceSerialNumber
            : (deviceSerialNumber as String?),
        timeZone: timeZone == _undefined || timeZone == null
            ? _instance.timeZone
            : (timeZone as String),
        languageCode: languageCode == _undefined || languageCode == null
            ? _instance.languageCode
            : (languageCode as Enum$LanguageCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate$customer<TRes>
    implements CopyWith$Mutation$CustomerUpdate$customerUpdate$customer<TRes> {
  _CopyWithStubImpl$Mutation$CustomerUpdate$customerUpdate$customer(this._res);

  TRes _res;

  call({
    String? id,
    String? fullName,
    String? email,
    String? deviceSerialNumber,
    String? timeZone,
    Enum$LanguageCode? languageCode,
    String? $__typename,
  }) =>
      _res;
}
