import '../../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$createContract {
  factory Variables$Mutation$createContract({
    required String customerId,
    required String nextBillingDate,
    required Enum$CurrencyCode currencyCode,
    required Enum$SellingPlanInterval interval,
    required int intervalCount,
    required String paymentMethodId,
    required Enum$SubscriptionContractSubscriptionStatus status,
    String? note,
    required Enum$SellingPlanInterval deliveryInterval,
    required int deliveryIntervalCount,
  }) =>
      Variables$Mutation$createContract._({
        r'customerId': customerId,
        r'nextBillingDate': nextBillingDate,
        r'currencyCode': currencyCode,
        r'interval': interval,
        r'intervalCount': intervalCount,
        r'paymentMethodId': paymentMethodId,
        r'status': status,
        if (note != null) r'note': note,
        r'deliveryInterval': deliveryInterval,
        r'deliveryIntervalCount': deliveryIntervalCount,
      });

  Variables$Mutation$createContract._(this._$data);

  factory Variables$Mutation$createContract.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$customerId = data['customerId'];
    result$data['customerId'] = (l$customerId as String);
    final l$nextBillingDate = data['nextBillingDate'];
    result$data['nextBillingDate'] = (l$nextBillingDate as String);
    final l$currencyCode = data['currencyCode'];
    result$data['currencyCode'] =
        fromJson$Enum$CurrencyCode((l$currencyCode as String));
    final l$interval = data['interval'];
    result$data['interval'] =
        fromJson$Enum$SellingPlanInterval((l$interval as String));
    final l$intervalCount = data['intervalCount'];
    result$data['intervalCount'] = (l$intervalCount as int);
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = (l$paymentMethodId as String);
    final l$status = data['status'];
    result$data['status'] =
        fromJson$Enum$SubscriptionContractSubscriptionStatus(
            (l$status as String));
    if (data.containsKey('note')) {
      final l$note = data['note'];
      result$data['note'] = (l$note as String?);
    }
    final l$deliveryInterval = data['deliveryInterval'];
    result$data['deliveryInterval'] =
        fromJson$Enum$SellingPlanInterval((l$deliveryInterval as String));
    final l$deliveryIntervalCount = data['deliveryIntervalCount'];
    result$data['deliveryIntervalCount'] = (l$deliveryIntervalCount as int);
    return Variables$Mutation$createContract._(result$data);
  }

  Map<String, dynamic> _$data;

  String get customerId => (_$data['customerId'] as String);

  String get nextBillingDate => (_$data['nextBillingDate'] as String);

  Enum$CurrencyCode get currencyCode =>
      (_$data['currencyCode'] as Enum$CurrencyCode);

  Enum$SellingPlanInterval get interval =>
      (_$data['interval'] as Enum$SellingPlanInterval);

  int get intervalCount => (_$data['intervalCount'] as int);

  String get paymentMethodId => (_$data['paymentMethodId'] as String);

  Enum$SubscriptionContractSubscriptionStatus get status =>
      (_$data['status'] as Enum$SubscriptionContractSubscriptionStatus);

  String? get note => (_$data['note'] as String?);

  Enum$SellingPlanInterval get deliveryInterval =>
      (_$data['deliveryInterval'] as Enum$SellingPlanInterval);

  int get deliveryIntervalCount => (_$data['deliveryIntervalCount'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$customerId = customerId;
    result$data['customerId'] = l$customerId;
    final l$nextBillingDate = nextBillingDate;
    result$data['nextBillingDate'] = l$nextBillingDate;
    final l$currencyCode = currencyCode;
    result$data['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$interval = interval;
    result$data['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$intervalCount = intervalCount;
    result$data['intervalCount'] = l$intervalCount;
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    final l$status = status;
    result$data['status'] =
        toJson$Enum$SubscriptionContractSubscriptionStatus(l$status);
    if (_$data.containsKey('note')) {
      final l$note = note;
      result$data['note'] = l$note;
    }
    final l$deliveryInterval = deliveryInterval;
    result$data['deliveryInterval'] =
        toJson$Enum$SellingPlanInterval(l$deliveryInterval);
    final l$deliveryIntervalCount = deliveryIntervalCount;
    result$data['deliveryIntervalCount'] = l$deliveryIntervalCount;
    return result$data;
  }

  CopyWith$Variables$Mutation$createContract<Variables$Mutation$createContract>
      get copyWith => CopyWith$Variables$Mutation$createContract(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$createContract) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customerId = customerId;
    final lOther$customerId = other.customerId;
    if (l$customerId != lOther$customerId) {
      return false;
    }
    final l$nextBillingDate = nextBillingDate;
    final lOther$nextBillingDate = other.nextBillingDate;
    if (l$nextBillingDate != lOther$nextBillingDate) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
      return false;
    }
    final l$interval = interval;
    final lOther$interval = other.interval;
    if (l$interval != lOther$interval) {
      return false;
    }
    final l$intervalCount = intervalCount;
    final lOther$intervalCount = other.intervalCount;
    if (l$intervalCount != lOther$intervalCount) {
      return false;
    }
    final l$paymentMethodId = paymentMethodId;
    final lOther$paymentMethodId = other.paymentMethodId;
    if (l$paymentMethodId != lOther$paymentMethodId) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$note = note;
    final lOther$note = other.note;
    if (_$data.containsKey('note') != other._$data.containsKey('note')) {
      return false;
    }
    if (l$note != lOther$note) {
      return false;
    }
    final l$deliveryInterval = deliveryInterval;
    final lOther$deliveryInterval = other.deliveryInterval;
    if (l$deliveryInterval != lOther$deliveryInterval) {
      return false;
    }
    final l$deliveryIntervalCount = deliveryIntervalCount;
    final lOther$deliveryIntervalCount = other.deliveryIntervalCount;
    if (l$deliveryIntervalCount != lOther$deliveryIntervalCount) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$customerId = customerId;
    final l$nextBillingDate = nextBillingDate;
    final l$currencyCode = currencyCode;
    final l$interval = interval;
    final l$intervalCount = intervalCount;
    final l$paymentMethodId = paymentMethodId;
    final l$status = status;
    final l$note = note;
    final l$deliveryInterval = deliveryInterval;
    final l$deliveryIntervalCount = deliveryIntervalCount;
    return Object.hashAll([
      l$customerId,
      l$nextBillingDate,
      l$currencyCode,
      l$interval,
      l$intervalCount,
      l$paymentMethodId,
      l$status,
      _$data.containsKey('note') ? l$note : const {},
      l$deliveryInterval,
      l$deliveryIntervalCount,
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$createContract<TRes> {
  factory CopyWith$Variables$Mutation$createContract(
    Variables$Mutation$createContract instance,
    TRes Function(Variables$Mutation$createContract) then,
  ) = _CopyWithImpl$Variables$Mutation$createContract;

  factory CopyWith$Variables$Mutation$createContract.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$createContract;

  TRes call({
    String? customerId,
    String? nextBillingDate,
    Enum$CurrencyCode? currencyCode,
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? paymentMethodId,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? note,
    Enum$SellingPlanInterval? deliveryInterval,
    int? deliveryIntervalCount,
  });
}

class _CopyWithImpl$Variables$Mutation$createContract<TRes>
    implements CopyWith$Variables$Mutation$createContract<TRes> {
  _CopyWithImpl$Variables$Mutation$createContract(
    this._instance,
    this._then,
  );

  final Variables$Mutation$createContract _instance;

  final TRes Function(Variables$Mutation$createContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customerId = _undefined,
    Object? nextBillingDate = _undefined,
    Object? currencyCode = _undefined,
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? paymentMethodId = _undefined,
    Object? status = _undefined,
    Object? note = _undefined,
    Object? deliveryInterval = _undefined,
    Object? deliveryIntervalCount = _undefined,
  }) =>
      _then(Variables$Mutation$createContract._({
        ..._instance._$data,
        if (customerId != _undefined && customerId != null)
          'customerId': (customerId as String),
        if (nextBillingDate != _undefined && nextBillingDate != null)
          'nextBillingDate': (nextBillingDate as String),
        if (currencyCode != _undefined && currencyCode != null)
          'currencyCode': (currencyCode as Enum$CurrencyCode),
        if (interval != _undefined && interval != null)
          'interval': (interval as Enum$SellingPlanInterval),
        if (intervalCount != _undefined && intervalCount != null)
          'intervalCount': (intervalCount as int),
        if (paymentMethodId != _undefined && paymentMethodId != null)
          'paymentMethodId': (paymentMethodId as String),
        if (status != _undefined && status != null)
          'status': (status as Enum$SubscriptionContractSubscriptionStatus),
        if (note != _undefined) 'note': (note as String?),
        if (deliveryInterval != _undefined && deliveryInterval != null)
          'deliveryInterval': (deliveryInterval as Enum$SellingPlanInterval),
        if (deliveryIntervalCount != _undefined &&
            deliveryIntervalCount != null)
          'deliveryIntervalCount': (deliveryIntervalCount as int),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$createContract<TRes>
    implements CopyWith$Variables$Mutation$createContract<TRes> {
  _CopyWithStubImpl$Variables$Mutation$createContract(this._res);

  TRes _res;

  call({
    String? customerId,
    String? nextBillingDate,
    Enum$CurrencyCode? currencyCode,
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? paymentMethodId,
    Enum$SubscriptionContractSubscriptionStatus? status,
    String? note,
    Enum$SellingPlanInterval? deliveryInterval,
    int? deliveryIntervalCount,
  }) =>
      _res;
}

class Mutation$createContract {
  Mutation$createContract({
    this.subscriptionContractCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$createContract.fromJson(Map<String, dynamic> json) {
    final l$subscriptionContractCreate = json['subscriptionContractCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$createContract(
      subscriptionContractCreate: l$subscriptionContractCreate == null
          ? null
          : Mutation$createContract$subscriptionContractCreate.fromJson(
              (l$subscriptionContractCreate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createContract$subscriptionContractCreate?
      subscriptionContractCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptionContractCreate = subscriptionContractCreate;
    _resultData['subscriptionContractCreate'] =
        l$subscriptionContractCreate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptionContractCreate = subscriptionContractCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$subscriptionContractCreate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$createContract) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptionContractCreate = subscriptionContractCreate;
    final lOther$subscriptionContractCreate = other.subscriptionContractCreate;
    if (l$subscriptionContractCreate != lOther$subscriptionContractCreate) {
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

extension UtilityExtension$Mutation$createContract on Mutation$createContract {
  CopyWith$Mutation$createContract<Mutation$createContract> get copyWith =>
      CopyWith$Mutation$createContract(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$createContract<TRes> {
  factory CopyWith$Mutation$createContract(
    Mutation$createContract instance,
    TRes Function(Mutation$createContract) then,
  ) = _CopyWithImpl$Mutation$createContract;

  factory CopyWith$Mutation$createContract.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createContract;

  TRes call({
    Mutation$createContract$subscriptionContractCreate?
        subscriptionContractCreate,
    String? $__typename,
  });
  CopyWith$Mutation$createContract$subscriptionContractCreate<TRes>
      get subscriptionContractCreate;
}

class _CopyWithImpl$Mutation$createContract<TRes>
    implements CopyWith$Mutation$createContract<TRes> {
  _CopyWithImpl$Mutation$createContract(
    this._instance,
    this._then,
  );

  final Mutation$createContract _instance;

  final TRes Function(Mutation$createContract) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptionContractCreate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createContract(
        subscriptionContractCreate: subscriptionContractCreate == _undefined
            ? _instance.subscriptionContractCreate
            : (subscriptionContractCreate
                as Mutation$createContract$subscriptionContractCreate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createContract$subscriptionContractCreate<TRes>
      get subscriptionContractCreate {
    final local$subscriptionContractCreate =
        _instance.subscriptionContractCreate;
    return local$subscriptionContractCreate == null
        ? CopyWith$Mutation$createContract$subscriptionContractCreate.stub(
            _then(_instance))
        : CopyWith$Mutation$createContract$subscriptionContractCreate(
            local$subscriptionContractCreate,
            (e) => call(subscriptionContractCreate: e));
  }
}

class _CopyWithStubImpl$Mutation$createContract<TRes>
    implements CopyWith$Mutation$createContract<TRes> {
  _CopyWithStubImpl$Mutation$createContract(this._res);

  TRes _res;

  call({
    Mutation$createContract$subscriptionContractCreate?
        subscriptionContractCreate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createContract$subscriptionContractCreate<TRes>
      get subscriptionContractCreate =>
          CopyWith$Mutation$createContract$subscriptionContractCreate.stub(
              _res);
}

const documentNodeMutationcreateContract = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'createContract'),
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
        variable: VariableNode(name: NameNode(value: 'nextBillingDate')),
        type: NamedTypeNode(
          name: NameNode(value: 'DateTime'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'currencyCode')),
        type: NamedTypeNode(
          name: NameNode(value: 'CurrencyCode'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'interval')),
        type: NamedTypeNode(
          name: NameNode(value: 'SellingPlanInterval'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'intervalCount')),
        type: NamedTypeNode(
          name: NameNode(value: 'Int'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'paymentMethodId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'status')),
        type: NamedTypeNode(
          name: NameNode(value: 'SubscriptionContractSubscriptionStatus'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'note')),
        type: NamedTypeNode(
          name: NameNode(value: 'String'),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'deliveryInterval')),
        type: NamedTypeNode(
          name: NameNode(value: 'SellingPlanInterval'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'deliveryIntervalCount')),
        type: NamedTypeNode(
          name: NameNode(value: 'Int'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'subscriptionContractCreate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'input'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'customerId'),
                value: VariableNode(name: NameNode(value: 'customerId')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'nextBillingDate'),
                value: VariableNode(name: NameNode(value: 'nextBillingDate')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'currencyCode'),
                value: VariableNode(name: NameNode(value: 'currencyCode')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'contract'),
                value: ObjectValueNode(fields: [
                  ObjectFieldNode(
                    name: NameNode(value: 'billingPolicy'),
                    value: ObjectValueNode(fields: [
                      ObjectFieldNode(
                        name: NameNode(value: 'interval'),
                        value: VariableNode(name: NameNode(value: 'interval')),
                      ),
                      ObjectFieldNode(
                        name: NameNode(value: 'intervalCount'),
                        value: VariableNode(
                            name: NameNode(value: 'intervalCount')),
                      ),
                    ]),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'deliveryPolicy'),
                    value: ObjectValueNode(fields: [
                      ObjectFieldNode(
                        name: NameNode(value: 'interval'),
                        value: VariableNode(
                            name: NameNode(value: 'deliveryInterval')),
                      ),
                      ObjectFieldNode(
                        name: NameNode(value: 'intervalCount'),
                        value: VariableNode(
                            name: NameNode(value: 'deliveryIntervalCount')),
                      ),
                    ]),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'paymentMethodId'),
                    value:
                        VariableNode(name: NameNode(value: 'paymentMethodId')),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'status'),
                    value: VariableNode(name: NameNode(value: 'status')),
                  ),
                  ObjectFieldNode(
                    name: NameNode(value: 'note'),
                    value: VariableNode(name: NameNode(value: 'note')),
                  ),
                ]),
              ),
            ]),
          )
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'draft'),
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
Mutation$createContract _parserFn$Mutation$createContract(
        Map<String, dynamic> data) =>
    Mutation$createContract.fromJson(data);
typedef OnMutationCompleted$Mutation$createContract = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$createContract?,
);

class Options$Mutation$createContract
    extends graphql.MutationOptions<Mutation$createContract> {
  Options$Mutation$createContract({
    String? operationName,
    required Variables$Mutation$createContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$createContract>? update,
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
                        : _parserFn$Mutation$createContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateContract,
          parserFn: _parserFn$Mutation$createContract,
        );

  final OnMutationCompleted$Mutation$createContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$createContract
    extends graphql.WatchQueryOptions<Mutation$createContract> {
  WatchOptions$Mutation$createContract({
    String? operationName,
    required Variables$Mutation$createContract variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createContract? typedOptimisticResult,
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
          document: documentNodeMutationcreateContract,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$createContract,
        );
}

extension ClientExtension$Mutation$createContract on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$createContract>> mutate$createContract(
          Options$Mutation$createContract options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$createContract> watchMutation$createContract(
          WatchOptions$Mutation$createContract options) =>
      this.watchMutation(options);
}

class Mutation$createContract$HookResult {
  Mutation$createContract$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$createContract runMutation;

  final graphql.QueryResult<Mutation$createContract> result;
}

Mutation$createContract$HookResult useMutation$createContract(
    [WidgetOptions$Mutation$createContract? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$createContract());
  return Mutation$createContract$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$createContract>
    useWatchMutation$createContract(
            WatchOptions$Mutation$createContract options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$createContract
    extends graphql.MutationOptions<Mutation$createContract> {
  WidgetOptions$Mutation$createContract({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createContract? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createContract? onCompleted,
    graphql.OnMutationUpdate<Mutation$createContract>? update,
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
                        : _parserFn$Mutation$createContract(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateContract,
          parserFn: _parserFn$Mutation$createContract,
        );

  final OnMutationCompleted$Mutation$createContract? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$createContract
    = graphql.MultiSourceResult<Mutation$createContract> Function(
  Variables$Mutation$createContract, {
  Object? optimisticResult,
  Mutation$createContract? typedOptimisticResult,
});
typedef Builder$Mutation$createContract = widgets.Widget Function(
  RunMutation$Mutation$createContract,
  graphql.QueryResult<Mutation$createContract>?,
);

class Mutation$createContract$Widget
    extends graphql_flutter.Mutation<Mutation$createContract> {
  Mutation$createContract$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$createContract? options,
    required Builder$Mutation$createContract builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$createContract(),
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

class Mutation$createContract$subscriptionContractCreate {
  Mutation$createContract$subscriptionContractCreate({
    this.draft,
    required this.userErrors,
    this.$__typename = 'SubscriptionContractCreatePayload',
  });

  factory Mutation$createContract$subscriptionContractCreate.fromJson(
      Map<String, dynamic> json) {
    final l$draft = json['draft'];
    final l$userErrors = json['userErrors'];
    final l$$__typename = json['__typename'];
    return Mutation$createContract$subscriptionContractCreate(
      draft: l$draft == null
          ? null
          : Mutation$createContract$subscriptionContractCreate$draft.fromJson(
              (l$draft as Map<String, dynamic>)),
      userErrors: (l$userErrors as List<dynamic>)
          .map((e) =>
              Mutation$createContract$subscriptionContractCreate$userErrors
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createContract$subscriptionContractCreate$draft? draft;

  final List<Mutation$createContract$subscriptionContractCreate$userErrors>
      userErrors;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$draft = draft;
    _resultData['draft'] = l$draft?.toJson();
    final l$userErrors = userErrors;
    _resultData['userErrors'] = l$userErrors.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$draft = draft;
    final l$userErrors = userErrors;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$draft,
      Object.hashAll(l$userErrors.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$createContract$subscriptionContractCreate) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$draft = draft;
    final lOther$draft = other.draft;
    if (l$draft != lOther$draft) {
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

extension UtilityExtension$Mutation$createContract$subscriptionContractCreate
    on Mutation$createContract$subscriptionContractCreate {
  CopyWith$Mutation$createContract$subscriptionContractCreate<
          Mutation$createContract$subscriptionContractCreate>
      get copyWith =>
          CopyWith$Mutation$createContract$subscriptionContractCreate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createContract$subscriptionContractCreate<
    TRes> {
  factory CopyWith$Mutation$createContract$subscriptionContractCreate(
    Mutation$createContract$subscriptionContractCreate instance,
    TRes Function(Mutation$createContract$subscriptionContractCreate) then,
  ) = _CopyWithImpl$Mutation$createContract$subscriptionContractCreate;

  factory CopyWith$Mutation$createContract$subscriptionContractCreate.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate;

  TRes call({
    Mutation$createContract$subscriptionContractCreate$draft? draft,
    List<Mutation$createContract$subscriptionContractCreate$userErrors>?
        userErrors,
    String? $__typename,
  });
  CopyWith$Mutation$createContract$subscriptionContractCreate$draft<TRes>
      get draft;
  TRes userErrors(
      Iterable<Mutation$createContract$subscriptionContractCreate$userErrors> Function(
              Iterable<
                  CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
                      Mutation$createContract$subscriptionContractCreate$userErrors>>)
          _fn);
}

class _CopyWithImpl$Mutation$createContract$subscriptionContractCreate<TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate<TRes> {
  _CopyWithImpl$Mutation$createContract$subscriptionContractCreate(
    this._instance,
    this._then,
  );

  final Mutation$createContract$subscriptionContractCreate _instance;

  final TRes Function(Mutation$createContract$subscriptionContractCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? draft = _undefined,
    Object? userErrors = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createContract$subscriptionContractCreate(
        draft: draft == _undefined
            ? _instance.draft
            : (draft
                as Mutation$createContract$subscriptionContractCreate$draft?),
        userErrors: userErrors == _undefined || userErrors == null
            ? _instance.userErrors
            : (userErrors as List<
                Mutation$createContract$subscriptionContractCreate$userErrors>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createContract$subscriptionContractCreate$draft<TRes>
      get draft {
    final local$draft = _instance.draft;
    return local$draft == null
        ? CopyWith$Mutation$createContract$subscriptionContractCreate$draft
            .stub(_then(_instance))
        : CopyWith$Mutation$createContract$subscriptionContractCreate$draft(
            local$draft, (e) => call(draft: e));
  }

  TRes userErrors(
          Iterable<Mutation$createContract$subscriptionContractCreate$userErrors> Function(
                  Iterable<
                      CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
                          Mutation$createContract$subscriptionContractCreate$userErrors>>)
              _fn) =>
      call(
          userErrors: _fn(_instance.userErrors.map((e) =>
              CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate<TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate<TRes> {
  _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate(
      this._res);

  TRes _res;

  call({
    Mutation$createContract$subscriptionContractCreate$draft? draft,
    List<Mutation$createContract$subscriptionContractCreate$userErrors>?
        userErrors,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createContract$subscriptionContractCreate$draft<TRes>
      get draft =>
          CopyWith$Mutation$createContract$subscriptionContractCreate$draft
              .stub(_res);

  userErrors(_fn) => _res;
}

class Mutation$createContract$subscriptionContractCreate$draft {
  Mutation$createContract$subscriptionContractCreate$draft({
    required this.id,
    this.$__typename = 'SubscriptionDraft',
  });

  factory Mutation$createContract$subscriptionContractCreate$draft.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createContract$subscriptionContractCreate$draft(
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
    if (!(other is Mutation$createContract$subscriptionContractCreate$draft) ||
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

extension UtilityExtension$Mutation$createContract$subscriptionContractCreate$draft
    on Mutation$createContract$subscriptionContractCreate$draft {
  CopyWith$Mutation$createContract$subscriptionContractCreate$draft<
          Mutation$createContract$subscriptionContractCreate$draft>
      get copyWith =>
          CopyWith$Mutation$createContract$subscriptionContractCreate$draft(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createContract$subscriptionContractCreate$draft<
    TRes> {
  factory CopyWith$Mutation$createContract$subscriptionContractCreate$draft(
    Mutation$createContract$subscriptionContractCreate$draft instance,
    TRes Function(Mutation$createContract$subscriptionContractCreate$draft)
        then,
  ) = _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$draft;

  factory CopyWith$Mutation$createContract$subscriptionContractCreate$draft.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$draft;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$draft<
        TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate$draft<
            TRes> {
  _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$draft(
    this._instance,
    this._then,
  );

  final Mutation$createContract$subscriptionContractCreate$draft _instance;

  final TRes Function(Mutation$createContract$subscriptionContractCreate$draft)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createContract$subscriptionContractCreate$draft(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$draft<
        TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate$draft<
            TRes> {
  _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$draft(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createContract$subscriptionContractCreate$userErrors {
  Mutation$createContract$subscriptionContractCreate$userErrors({
    this.field,
    required this.message,
    this.$__typename = 'SubscriptionDraftUserError',
  });

  factory Mutation$createContract$subscriptionContractCreate$userErrors.fromJson(
      Map<String, dynamic> json) {
    final l$field = json['field'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$createContract$subscriptionContractCreate$userErrors(
      field: (l$field as List<dynamic>?)?.map((e) => (e as String)).toList(),
      message: (l$message as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String>? field;

  final String message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$field = field;
    _resultData['field'] = l$field?.map((e) => e).toList();
    final l$message = message;
    _resultData['message'] = l$message;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$field = field;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$field == null ? null : Object.hashAll(l$field.map((v) => v)),
      l$message,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$createContract$subscriptionContractCreate$userErrors) ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$createContract$subscriptionContractCreate$userErrors
    on Mutation$createContract$subscriptionContractCreate$userErrors {
  CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
          Mutation$createContract$subscriptionContractCreate$userErrors>
      get copyWith =>
          CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
    TRes> {
  factory CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors(
    Mutation$createContract$subscriptionContractCreate$userErrors instance,
    TRes Function(Mutation$createContract$subscriptionContractCreate$userErrors)
        then,
  ) = _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$userErrors;

  factory CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$userErrors;

  TRes call({
    List<String>? field,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
            TRes> {
  _CopyWithImpl$Mutation$createContract$subscriptionContractCreate$userErrors(
    this._instance,
    this._then,
  );

  final Mutation$createContract$subscriptionContractCreate$userErrors _instance;

  final TRes Function(
      Mutation$createContract$subscriptionContractCreate$userErrors) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? field = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createContract$subscriptionContractCreate$userErrors(
        field: field == _undefined ? _instance.field : (field as List<String>?),
        message: message == _undefined || message == null
            ? _instance.message
            : (message as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$userErrors<
        TRes>
    implements
        CopyWith$Mutation$createContract$subscriptionContractCreate$userErrors<
            TRes> {
  _CopyWithStubImpl$Mutation$createContract$subscriptionContractCreate$userErrors(
      this._res);

  TRes _res;

  call({
    List<String>? field,
    String? message,
    String? $__typename,
  }) =>
      _res;
}
