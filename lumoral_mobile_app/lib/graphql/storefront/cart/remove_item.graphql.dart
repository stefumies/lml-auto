import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$removeItemFromCart {
  factory Variables$Mutation$removeItemFromCart({
    required String cartId,
    required List<String> lineIds,
  }) =>
      Variables$Mutation$removeItemFromCart._({
        r'cartId': cartId,
        r'lineIds': lineIds,
      });

  Variables$Mutation$removeItemFromCart._(this._$data);

  factory Variables$Mutation$removeItemFromCart.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$cartId = data['cartId'];
    result$data['cartId'] = (l$cartId as String);
    final l$lineIds = data['lineIds'];
    result$data['lineIds'] =
        (l$lineIds as List<dynamic>).map((e) => (e as String)).toList();
    return Variables$Mutation$removeItemFromCart._(result$data);
  }

  Map<String, dynamic> _$data;

  String get cartId => (_$data['cartId'] as String);

  List<String> get lineIds => (_$data['lineIds'] as List<String>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$cartId = cartId;
    result$data['cartId'] = l$cartId;
    final l$lineIds = lineIds;
    result$data['lineIds'] = l$lineIds.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Variables$Mutation$removeItemFromCart<
          Variables$Mutation$removeItemFromCart>
      get copyWith => CopyWith$Variables$Mutation$removeItemFromCart(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$removeItemFromCart) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartId = cartId;
    final lOther$cartId = other.cartId;
    if (l$cartId != lOther$cartId) {
      return false;
    }
    final l$lineIds = lineIds;
    final lOther$lineIds = other.lineIds;
    if (l$lineIds.length != lOther$lineIds.length) {
      return false;
    }
    for (int i = 0; i < l$lineIds.length; i++) {
      final l$lineIds$entry = l$lineIds[i];
      final lOther$lineIds$entry = lOther$lineIds[i];
      if (l$lineIds$entry != lOther$lineIds$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$cartId = cartId;
    final l$lineIds = lineIds;
    return Object.hashAll([
      l$cartId,
      Object.hashAll(l$lineIds.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$removeItemFromCart<TRes> {
  factory CopyWith$Variables$Mutation$removeItemFromCart(
    Variables$Mutation$removeItemFromCart instance,
    TRes Function(Variables$Mutation$removeItemFromCart) then,
  ) = _CopyWithImpl$Variables$Mutation$removeItemFromCart;

  factory CopyWith$Variables$Mutation$removeItemFromCart.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$removeItemFromCart;

  TRes call({
    String? cartId,
    List<String>? lineIds,
  });
}

class _CopyWithImpl$Variables$Mutation$removeItemFromCart<TRes>
    implements CopyWith$Variables$Mutation$removeItemFromCart<TRes> {
  _CopyWithImpl$Variables$Mutation$removeItemFromCart(
    this._instance,
    this._then,
  );

  final Variables$Mutation$removeItemFromCart _instance;

  final TRes Function(Variables$Mutation$removeItemFromCart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cartId = _undefined,
    Object? lineIds = _undefined,
  }) =>
      _then(Variables$Mutation$removeItemFromCart._({
        ..._instance._$data,
        if (cartId != _undefined && cartId != null)
          'cartId': (cartId as String),
        if (lineIds != _undefined && lineIds != null)
          'lineIds': (lineIds as List<String>),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$removeItemFromCart<TRes>
    implements CopyWith$Variables$Mutation$removeItemFromCart<TRes> {
  _CopyWithStubImpl$Variables$Mutation$removeItemFromCart(this._res);

  TRes _res;

  call({
    String? cartId,
    List<String>? lineIds,
  }) =>
      _res;
}

class Mutation$removeItemFromCart {
  Mutation$removeItemFromCart({
    this.cartLinesRemove,
    this.$__typename = 'Mutation',
  });

  factory Mutation$removeItemFromCart.fromJson(Map<String, dynamic> json) {
    final l$cartLinesRemove = json['cartLinesRemove'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart(
      cartLinesRemove: l$cartLinesRemove == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove.fromJson(
              (l$cartLinesRemove as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$removeItemFromCart$cartLinesRemove? cartLinesRemove;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cartLinesRemove = cartLinesRemove;
    _resultData['cartLinesRemove'] = l$cartLinesRemove?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cartLinesRemove = cartLinesRemove;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$cartLinesRemove,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$removeItemFromCart) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartLinesRemove = cartLinesRemove;
    final lOther$cartLinesRemove = other.cartLinesRemove;
    if (l$cartLinesRemove != lOther$cartLinesRemove) {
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

extension UtilityExtension$Mutation$removeItemFromCart
    on Mutation$removeItemFromCart {
  CopyWith$Mutation$removeItemFromCart<Mutation$removeItemFromCart>
      get copyWith => CopyWith$Mutation$removeItemFromCart(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart<TRes> {
  factory CopyWith$Mutation$removeItemFromCart(
    Mutation$removeItemFromCart instance,
    TRes Function(Mutation$removeItemFromCart) then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart;

  factory CopyWith$Mutation$removeItemFromCart.stub(TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart;

  TRes call({
    Mutation$removeItemFromCart$cartLinesRemove? cartLinesRemove,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes>
      get cartLinesRemove;
}

class _CopyWithImpl$Mutation$removeItemFromCart<TRes>
    implements CopyWith$Mutation$removeItemFromCart<TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart _instance;

  final TRes Function(Mutation$removeItemFromCart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cartLinesRemove = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart(
        cartLinesRemove: cartLinesRemove == _undefined
            ? _instance.cartLinesRemove
            : (cartLinesRemove as Mutation$removeItemFromCart$cartLinesRemove?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes>
      get cartLinesRemove {
    final local$cartLinesRemove = _instance.cartLinesRemove;
    return local$cartLinesRemove == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove.stub(
            _then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove(
            local$cartLinesRemove, (e) => call(cartLinesRemove: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart<TRes>
    implements CopyWith$Mutation$removeItemFromCart<TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart(this._res);

  TRes _res;

  call({
    Mutation$removeItemFromCart$cartLinesRemove? cartLinesRemove,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes>
      get cartLinesRemove =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove.stub(_res);
}

const documentNodeMutationremoveItemFromCart = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'removeItemFromCart'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'cartId')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'lineIds')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'ID'),
            isNonNull: true,
          ),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'cartLinesRemove'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'cartId'),
            value: VariableNode(name: NameNode(value: 'cartId')),
          ),
          ArgumentNode(
            name: NameNode(value: 'lineIds'),
            value: VariableNode(name: NameNode(value: 'lineIds')),
          ),
        ],
        directives: [],
        selectionSet: SelectionSetNode(selections: [
          FieldNode(
            name: NameNode(value: 'cart'),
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
                name: NameNode(value: 'createdAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'updatedAt'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'lines'),
                alias: null,
                arguments: [
                  ArgumentNode(
                    name: NameNode(value: 'first'),
                    value: IntValueNode(value: '10'),
                  )
                ],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'edges'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'node'),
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
                            name: NameNode(value: 'quantity'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'merchandise'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: SelectionSetNode(selections: [
                              InlineFragmentNode(
                                typeCondition: TypeConditionNode(
                                    on: NamedTypeNode(
                                  name: NameNode(value: 'ProductVariant'),
                                  isNonNull: false,
                                )),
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
                                    name: NameNode(value: 'image'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(selections: [
                                      FieldNode(
                                        name: NameNode(value: 'url'),
                                        alias: null,
                                        arguments: [],
                                        directives: [],
                                        selectionSet: null,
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
                                    name: NameNode(value: 'priceV2'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: SelectionSetNode(selections: [
                                      FieldNode(
                                        name: NameNode(value: 'amount'),
                                        alias: null,
                                        arguments: [],
                                        directives: [],
                                        selectionSet: null,
                                      ),
                                      FieldNode(
                                        name: NameNode(value: 'currencyCode'),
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
                                    name: NameNode(value: 'title'),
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
                            name: NameNode(value: 'attributes'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: SelectionSetNode(selections: [
                              FieldNode(
                                name: NameNode(value: 'key'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              FieldNode(
                                name: NameNode(value: 'value'),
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
              FieldNode(
                name: NameNode(value: 'attributes'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'key'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'value'),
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
                name: NameNode(value: 'cost'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'totalAmount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'currencyCode'),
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
                    name: NameNode(value: 'subtotalAmount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'currencyCode'),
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
                    name: NameNode(value: 'totalTaxAmount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'currencyCode'),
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
                    name: NameNode(value: 'totalDutyAmount'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'currencyCode'),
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
                name: NameNode(value: 'buyerIdentity'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: SelectionSetNode(selections: [
                  FieldNode(
                    name: NameNode(value: 'email'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'phone'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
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
                    name: NameNode(value: 'countryCode'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: null,
                  ),
                  FieldNode(
                    name: NameNode(value: 'deliveryAddressPreferences'),
                    alias: null,
                    arguments: [],
                    directives: [],
                    selectionSet: SelectionSetNode(selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                            on: NamedTypeNode(
                          name: NameNode(value: 'MailingAddress'),
                          isNonNull: false,
                        )),
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          FieldNode(
                            name: NameNode(value: 'address1'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'address2'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'city'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'provinceCode'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'countryCodeV2'),
                            alias: null,
                            arguments: [],
                            directives: [],
                            selectionSet: null,
                          ),
                          FieldNode(
                            name: NameNode(value: 'zip'),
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
                name: NameNode(value: 'checkoutUrl'),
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
Mutation$removeItemFromCart _parserFn$Mutation$removeItemFromCart(
        Map<String, dynamic> data) =>
    Mutation$removeItemFromCart.fromJson(data);
typedef OnMutationCompleted$Mutation$removeItemFromCart = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Mutation$removeItemFromCart?,
);

class Options$Mutation$removeItemFromCart
    extends graphql.MutationOptions<Mutation$removeItemFromCart> {
  Options$Mutation$removeItemFromCart({
    String? operationName,
    required Variables$Mutation$removeItemFromCart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$removeItemFromCart? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$removeItemFromCart? onCompleted,
    graphql.OnMutationUpdate<Mutation$removeItemFromCart>? update,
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
                        : _parserFn$Mutation$removeItemFromCart(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationremoveItemFromCart,
          parserFn: _parserFn$Mutation$removeItemFromCart,
        );

  final OnMutationCompleted$Mutation$removeItemFromCart? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$removeItemFromCart
    extends graphql.WatchQueryOptions<Mutation$removeItemFromCart> {
  WatchOptions$Mutation$removeItemFromCart({
    String? operationName,
    required Variables$Mutation$removeItemFromCart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$removeItemFromCart? typedOptimisticResult,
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
          document: documentNodeMutationremoveItemFromCart,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$removeItemFromCart,
        );
}

extension ClientExtension$Mutation$removeItemFromCart on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$removeItemFromCart>>
      mutate$removeItemFromCart(
              Options$Mutation$removeItemFromCart options) async =>
          await this.mutate(options);

  graphql.ObservableQuery<Mutation$removeItemFromCart>
      watchMutation$removeItemFromCart(
              WatchOptions$Mutation$removeItemFromCart options) =>
          this.watchMutation(options);
}

class Mutation$removeItemFromCart$HookResult {
  Mutation$removeItemFromCart$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$removeItemFromCart runMutation;

  final graphql.QueryResult<Mutation$removeItemFromCart> result;
}

Mutation$removeItemFromCart$HookResult useMutation$removeItemFromCart(
    [WidgetOptions$Mutation$removeItemFromCart? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$removeItemFromCart());
  return Mutation$removeItemFromCart$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$removeItemFromCart>
    useWatchMutation$removeItemFromCart(
            WatchOptions$Mutation$removeItemFromCart options) =>
        graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$removeItemFromCart
    extends graphql.MutationOptions<Mutation$removeItemFromCart> {
  WidgetOptions$Mutation$removeItemFromCart({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$removeItemFromCart? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$removeItemFromCart? onCompleted,
    graphql.OnMutationUpdate<Mutation$removeItemFromCart>? update,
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
                        : _parserFn$Mutation$removeItemFromCart(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationremoveItemFromCart,
          parserFn: _parserFn$Mutation$removeItemFromCart,
        );

  final OnMutationCompleted$Mutation$removeItemFromCart? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$removeItemFromCart
    = graphql.MultiSourceResult<Mutation$removeItemFromCart> Function(
  Variables$Mutation$removeItemFromCart, {
  Object? optimisticResult,
  Mutation$removeItemFromCart? typedOptimisticResult,
});
typedef Builder$Mutation$removeItemFromCart = widgets.Widget Function(
  RunMutation$Mutation$removeItemFromCart,
  graphql.QueryResult<Mutation$removeItemFromCart>?,
);

class Mutation$removeItemFromCart$Widget
    extends graphql_flutter.Mutation<Mutation$removeItemFromCart> {
  Mutation$removeItemFromCart$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$removeItemFromCart? options,
    required Builder$Mutation$removeItemFromCart builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$removeItemFromCart(),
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

class Mutation$removeItemFromCart$cartLinesRemove {
  Mutation$removeItemFromCart$cartLinesRemove({
    this.cart,
    this.$__typename = 'CartLinesRemovePayload',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove.fromJson(
      Map<String, dynamic> json) {
    final l$cart = json['cart'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove(
      cart: l$cart == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart.fromJson(
              (l$cart as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$removeItemFromCart$cartLinesRemove$cart? cart;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cart = cart;
    _resultData['cart'] = l$cart?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cart = cart;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$cart,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$removeItemFromCart$cartLinesRemove) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$cart = cart;
    final lOther$cart = other.cart;
    if (l$cart != lOther$cart) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove
    on Mutation$removeItemFromCart$cartLinesRemove {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove<
          Mutation$removeItemFromCart$cartLinesRemove>
      get copyWith => CopyWith$Mutation$removeItemFromCart$cartLinesRemove(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove(
    Mutation$removeItemFromCart$cartLinesRemove instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove) then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove.stub(TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove;

  TRes call({
    Mutation$removeItemFromCart$cartLinesRemove$cart? cart,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> get cart;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove<TRes>
    implements CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove _instance;

  final TRes Function(Mutation$removeItemFromCart$cartLinesRemove) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cart = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove(
        cart: cart == _undefined
            ? _instance.cart
            : (cart as Mutation$removeItemFromCart$cartLinesRemove$cart?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> get cart {
    final local$cart = _instance.cart;
    return local$cart == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart.stub(
            _then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart(
            local$cart, (e) => call(cart: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove<TRes>
    implements CopyWith$Mutation$removeItemFromCart$cartLinesRemove<TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove(this._res);

  TRes _res;

  call({
    Mutation$removeItemFromCart$cartLinesRemove$cart? cart,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> get cart =>
      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart.stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart {
  Mutation$removeItemFromCart$cartLinesRemove$cart({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.lines,
    required this.attributes,
    required this.cost,
    required this.buyerIdentity,
    required this.checkoutUrl,
    this.$__typename = 'Cart',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$lines = json['lines'];
    final l$attributes = json['attributes'];
    final l$cost = json['cost'];
    final l$buyerIdentity = json['buyerIdentity'];
    final l$checkoutUrl = json['checkoutUrl'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart(
      id: (l$id as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      lines: Mutation$removeItemFromCart$cartLinesRemove$cart$lines.fromJson(
          (l$lines as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Mutation$removeItemFromCart$cartLinesRemove$cart$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      cost: Mutation$removeItemFromCart$cartLinesRemove$cart$cost.fromJson(
          (l$cost as Map<String, dynamic>)),
      buyerIdentity:
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity
              .fromJson((l$buyerIdentity as Map<String, dynamic>)),
      checkoutUrl: (l$checkoutUrl as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String createdAt;

  final String updatedAt;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines lines;

  final List<Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>
      attributes;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost cost;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity
      buyerIdentity;

  final String checkoutUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$lines = lines;
    _resultData['lines'] = l$lines.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$cost = cost;
    _resultData['cost'] = l$cost.toJson();
    final l$buyerIdentity = buyerIdentity;
    _resultData['buyerIdentity'] = l$buyerIdentity.toJson();
    final l$checkoutUrl = checkoutUrl;
    _resultData['checkoutUrl'] = l$checkoutUrl;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$lines = lines;
    final l$attributes = attributes;
    final l$cost = cost;
    final l$buyerIdentity = buyerIdentity;
    final l$checkoutUrl = checkoutUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$createdAt,
      l$updatedAt,
      l$lines,
      Object.hashAll(l$attributes.map((v) => v)),
      l$cost,
      l$buyerIdentity,
      l$checkoutUrl,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$removeItemFromCart$cartLinesRemove$cart) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (l$lines != lOther$lines) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
        return false;
      }
    }
    final l$cost = cost;
    final lOther$cost = other.cost;
    if (l$cost != lOther$cost) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    final l$checkoutUrl = checkoutUrl;
    final lOther$checkoutUrl = other.checkoutUrl;
    if (l$checkoutUrl != lOther$checkoutUrl) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart
    on Mutation$removeItemFromCart$cartLinesRemove$cart {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<
          Mutation$removeItemFromCart$cartLinesRemove$cart>
      get copyWith => CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart(
    Mutation$removeItemFromCart$cartLinesRemove$cart instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart) then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart;

  TRes call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines? lines,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>?
        attributes,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost? cost,
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity?
        buyerIdentity,
    String? checkoutUrl,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes>
      get lines;
  TRes attributes(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$attributes> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>>)
          _fn);
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes> get cost;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<TRes>
      get buyerIdentity;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes>
    implements CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart _instance;

  final TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? lines = _undefined,
    Object? attributes = _undefined,
    Object? cost = _undefined,
    Object? buyerIdentity = _undefined,
    Object? checkoutUrl = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines as Mutation$removeItemFromCart$cartLinesRemove$cart$lines),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>),
        cost: cost == _undefined || cost == null
            ? _instance.cost
            : (cost as Mutation$removeItemFromCart$cartLinesRemove$cart$cost),
        buyerIdentity: buyerIdentity == _undefined || buyerIdentity == null
            ? _instance.buyerIdentity
            : (buyerIdentity
                as Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity),
        checkoutUrl: checkoutUrl == _undefined || checkoutUrl == null
            ? _instance.checkoutUrl
            : (checkoutUrl as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes>
      get lines {
    final local$lines = _instance.lines;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
        local$lines, (e) => call(lines: e));
  }

  TRes attributes(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
                e,
                (i) => i,
              ))).toList());

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes>
      get cost {
    final local$cost = _instance.cost;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
        local$cost, (e) => call(cost: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<TRes>
      get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
        local$buyerIdentity, (e) => call(buyerIdentity: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes>
    implements CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart<TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart(this._res);

  TRes _res;

  call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines? lines,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>?
        attributes,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost? cost,
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity?
        buyerIdentity,
    String? checkoutUrl,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes>
      get lines =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines.stub(
              _res);

  attributes(_fn) => _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes>
      get cost =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost.stub(
              _res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<TRes>
      get buyerIdentity =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines({
    required this.edges,
    this.$__typename = 'BaseCartLineConnection',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines.fromJson(
      Map<String, dynamic> json) {
    final l$edges = json['edges'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
      edges: (l$edges as List<dynamic>)
          .map((e) =>
              Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>
      edges;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$edges = edges;
    _resultData['edges'] = l$edges.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$edges = edges;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$edges.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$removeItemFromCart$cartLinesRemove$cart$lines) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$edges = edges;
    final lOther$edges = other.edges;
    if (l$edges.length != lOther$edges.length) {
      return false;
    }
    for (int i = 0; i < l$edges.length; i++) {
      final l$edges$entry = l$edges[i];
      final lOther$edges$entry = lOther$edges[i];
      if (l$edges$entry != lOther$edges$entry) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$lines) then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines;

  TRes call({
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>? edges,
    String? $__typename,
  });
  TRes edges(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>>)
          _fn);
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines _instance;

  final TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$lines)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? edges = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
        edges: edges == _undefined || edges == null
            ? _instance.edges
            : (edges as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes edges(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>>)
              _fn) =>
      call(
          edges: _fn(_instance.edges.map((e) =>
              CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines<TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines(
      this._res);

  TRes _res;

  call({
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>? edges,
    String? $__typename,
  }) =>
      _res;

  edges(_fn) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges({
    required this.node,
    this.$__typename = 'BaseCartLineEdge',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges.fromJson(
      Map<String, dynamic> json) {
    final l$node = json['node'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
      node: Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node
          .fromJson((l$node as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node node;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$node = node;
    _resultData['node'] = l$node.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$node = node;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$node,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$node = node;
    final lOther$node = other.node;
    if (l$node != lOther$node) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges;

  TRes call({
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node? node,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
      TRes> get node;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges _instance;

  final TRes Function(
      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? node = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
        node: node == _undefined || node == null
            ? _instance.node
            : (node
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
      TRes> get node {
    final local$node = _instance.node;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
        local$node, (e) => call(node: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges(
      this._res);

  TRes _res;

  call({
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node? node,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
          TRes>
      get node =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    required this.$__typename,
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "CartLine":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine
            .fromJson(json);

      case "ComponentizableCartLine":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine
            .fromJson(json);

      default:
        final l$id = json['id'];
        final l$quantity = json['quantity'];
        final l$merchandise = json['merchandise'];
        final l$attributes = json['attributes'];
        final l$$__typename = json['__typename'];
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
          id: (l$id as String),
          quantity: (l$quantity as int),
          merchandise:
              Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
                  .fromJson((l$merchandise as Map<String, dynamic>)),
          attributes: (l$attributes as List<dynamic>)
              .map((e) =>
                  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes
                      .fromJson((e as Map<String, dynamic>)))
              .toList(),
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String id;

  final int quantity;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
      merchandise;

  final List<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>
      attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine)
        cartLine,
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine)
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        return cartLine(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine);

      case "ComponentizableCartLine":
        return componentizableCartLine(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine)?
        cartLine,
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine)?
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        if (cartLine != null) {
          return cartLine(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine);
        } else {
          return orElse();
        }

      case "ComponentizableCartLine":
        if (componentizableCartLine != null) {
          return componentizableCartLine(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node;

  TRes call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node
      _instance;

  final TRes Function(
      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
      {required this.$__typename});

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise) ||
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
      priceV2;

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$priceV2 = priceV2;
    _resultData['priceV2'] = l$priceV2.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$priceV2 = priceV2;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$priceV2,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$priceV2 = priceV2;
    final lOther$priceV2 = other.priceV2;
    if (l$priceV2 != lOther$priceV2) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? priceV2 = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2 {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    this.$__typename = 'CartLine',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
              .fromJson((l$merchandise as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
      merchandise;

  final List<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>
      attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine;

  TRes call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
      {required this.$__typename});

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise) ||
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
      priceV2;

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$priceV2 = priceV2;
    _resultData['priceV2'] = l$priceV2.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$priceV2 = priceV2;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$priceV2,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$priceV2 = priceV2;
    final lOther$priceV2 = other.priceV2;
    if (l$priceV2 != lOther$priceV2) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? priceV2 = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2 {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$CartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    this.$__typename = 'ComponentizableCartLine',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .fromJson((l$merchandise as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      merchandise;

  final List<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>
      attributes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$merchandise = merchandise;
    _resultData['merchandise'] = l$merchandise.toJson();
    final l$attributes = attributes;
    _resultData['attributes'] = l$attributes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandise = merchandise;
    final l$attributes = attributes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$quantity,
      l$merchandise,
      Object.hashAll(l$attributes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandise = merchandise;
    final lOther$merchandise = other.merchandise;
    if (l$merchandise != lOther$merchandise) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (l$attributes.length != lOther$attributes.length) {
      return false;
    }
    for (int i = 0; i < l$attributes.length; i++) {
      final l$attributes$entry = l$attributes[i];
      final lOther$attributes$entry = lOther$attributes[i];
      if (l$attributes$entry != lOther$attributes$entry) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine;

  TRes call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      {required this.$__typename});

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise) ||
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
      priceV2;

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$image = image;
    _resultData['image'] = l$image?.toJson();
    final l$priceV2 = priceV2;
    _resultData['priceV2'] = l$priceV2.toJson();
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$image = image;
    final l$priceV2 = priceV2;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$image,
      l$priceV2,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (l$image != lOther$image) {
      return false;
    }
    final l$priceV2 = priceV2;
    final lOther$priceV2 = other.priceV2;
    if (l$priceV2 != lOther$priceV2) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? image = _undefined,
    Object? priceV2 = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
      url: (l$url as String),
      id: (l$id as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String? id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2 {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$attributes {
  Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes
    on Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$lines$edges$node$$ComponentizableCartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$attributes {
  Mutation$removeItemFromCart$cartLinesRemove$cart$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
      key: (l$key as String),
      value: (l$value as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String key;

  final String? value;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$key = key;
    _resultData['key'] = l$key;
    final l$value = value;
    _resultData['value'] = l$value;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$key,
      l$value,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$attributes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes
    on Mutation$removeItemFromCart$cartLinesRemove$cart$attributes {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
          Mutation$removeItemFromCart$cartLinesRemove$cart$attributes>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
    Mutation$removeItemFromCart$cartLinesRemove$cart$attributes instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$attributes)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$attributes _instance;

  final TRes Function(
      Mutation$removeItemFromCart$cartLinesRemove$cart$attributes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$cost {
  Mutation$removeItemFromCart$cartLinesRemove$cart$cost({
    required this.totalAmount,
    required this.subtotalAmount,
    this.totalTaxAmount,
    this.totalDutyAmount,
    this.$__typename = 'CartCost',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$cost.fromJson(
      Map<String, dynamic> json) {
    final l$totalAmount = json['totalAmount'];
    final l$subtotalAmount = json['subtotalAmount'];
    final l$totalTaxAmount = json['totalTaxAmount'];
    final l$totalDutyAmount = json['totalDutyAmount'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
      totalAmount:
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount
              .fromJson((l$totalAmount as Map<String, dynamic>)),
      subtotalAmount:
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
              .fromJson((l$subtotalAmount as Map<String, dynamic>)),
      totalTaxAmount: l$totalTaxAmount == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
              .fromJson((l$totalTaxAmount as Map<String, dynamic>)),
      totalDutyAmount: l$totalDutyAmount == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
              .fromJson((l$totalDutyAmount as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount
      totalAmount;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
      subtotalAmount;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount?
      totalTaxAmount;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount?
      totalDutyAmount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$totalAmount = totalAmount;
    _resultData['totalAmount'] = l$totalAmount.toJson();
    final l$subtotalAmount = subtotalAmount;
    _resultData['subtotalAmount'] = l$subtotalAmount.toJson();
    final l$totalTaxAmount = totalTaxAmount;
    _resultData['totalTaxAmount'] = l$totalTaxAmount?.toJson();
    final l$totalDutyAmount = totalDutyAmount;
    _resultData['totalDutyAmount'] = l$totalDutyAmount?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$totalAmount = totalAmount;
    final l$subtotalAmount = subtotalAmount;
    final l$totalTaxAmount = totalTaxAmount;
    final l$totalDutyAmount = totalDutyAmount;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$totalAmount,
      l$subtotalAmount,
      l$totalTaxAmount,
      l$totalDutyAmount,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$removeItemFromCart$cartLinesRemove$cart$cost) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$totalAmount = totalAmount;
    final lOther$totalAmount = other.totalAmount;
    if (l$totalAmount != lOther$totalAmount) {
      return false;
    }
    final l$subtotalAmount = subtotalAmount;
    final lOther$subtotalAmount = other.subtotalAmount;
    if (l$subtotalAmount != lOther$subtotalAmount) {
      return false;
    }
    final l$totalTaxAmount = totalTaxAmount;
    final lOther$totalTaxAmount = other.totalTaxAmount;
    if (l$totalTaxAmount != lOther$totalTaxAmount) {
      return false;
    }
    final l$totalDutyAmount = totalDutyAmount;
    final lOther$totalDutyAmount = other.totalDutyAmount;
    if (l$totalDutyAmount != lOther$totalDutyAmount) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$cost
    on Mutation$removeItemFromCart$cartLinesRemove$cart$cost {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost instance,
    TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$cost) then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost;

  TRes call({
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount?
        totalAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount?
        subtotalAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount?
        totalTaxAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount?
        totalDutyAmount,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
      TRes> get totalAmount;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
      TRes> get subtotalAmount;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
      TRes> get totalTaxAmount;
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
      TRes> get totalDutyAmount;
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost _instance;

  final TRes Function(Mutation$removeItemFromCart$cartLinesRemove$cart$cost)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? totalAmount = _undefined,
    Object? subtotalAmount = _undefined,
    Object? totalTaxAmount = _undefined,
    Object? totalDutyAmount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
        totalAmount: totalAmount == _undefined || totalAmount == null
            ? _instance.totalAmount
            : (totalAmount
                as Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount),
        subtotalAmount: subtotalAmount == _undefined || subtotalAmount == null
            ? _instance.subtotalAmount
            : (subtotalAmount
                as Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount),
        totalTaxAmount: totalTaxAmount == _undefined
            ? _instance.totalTaxAmount
            : (totalTaxAmount
                as Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount?),
        totalDutyAmount: totalDutyAmount == _undefined
            ? _instance.totalDutyAmount
            : (totalDutyAmount
                as Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
      TRes> get totalAmount {
    final local$totalAmount = _instance.totalAmount;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
        local$totalAmount, (e) => call(totalAmount: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
      TRes> get subtotalAmount {
    final local$subtotalAmount = _instance.subtotalAmount;
    return CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
        local$subtotalAmount, (e) => call(subtotalAmount: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
      TRes> get totalTaxAmount {
    final local$totalTaxAmount = _instance.totalTaxAmount;
    return local$totalTaxAmount == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
            local$totalTaxAmount, (e) => call(totalTaxAmount: e));
  }

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
      TRes> get totalDutyAmount {
    final local$totalDutyAmount = _instance.totalDutyAmount;
    return local$totalDutyAmount == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
            local$totalDutyAmount, (e) => call(totalDutyAmount: e));
  }
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost<TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost(
      this._res);

  TRes _res;

  call({
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount?
        totalAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount?
        subtotalAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount?
        totalTaxAmount,
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount?
        totalDutyAmount,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
          TRes>
      get totalAmount =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
          TRes>
      get subtotalAmount =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
          TRes>
      get totalTaxAmount =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
              .stub(_res);

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
          TRes>
      get totalDutyAmount =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
              .stub(_res);
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount {
  Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount
    on Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount
      _instance;

  final TRes Function(
      Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount {
  Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
    on Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$subtotalAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount {
  Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
    on Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalTaxAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount {
  Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
      amount: (l$amount as String),
      currencyCode: fromJson$Enum$CurrencyCode((l$currencyCode as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$CurrencyCode currencyCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    _resultData['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
    on Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
    Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
        amount: amount == _undefined || amount == null
            ? _instance.amount
            : (amount as String),
        currencyCode: currencyCode == _undefined || currencyCode == null
            ? _instance.currencyCode
            : (currencyCode as Enum$CurrencyCode),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$cost$totalDutyAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity {
  Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity({
    this.email,
    this.phone,
    this.customer,
    this.countryCode,
    required this.deliveryAddressPreferences,
    this.$__typename = 'CartBuyerIdentity',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$phone = json['phone'];
    final l$customer = json['customer'];
    final l$countryCode = json['countryCode'];
    final l$deliveryAddressPreferences = json['deliveryAddressPreferences'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
      email: (l$email as String?),
      phone: (l$phone as String?),
      customer: l$customer == null
          ? null
          : Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
              .fromJson((l$customer as Map<String, dynamic>)),
      countryCode: l$countryCode == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCode as String)),
      deliveryAddressPreferences: (l$deliveryAddressPreferences
              as List<dynamic>)
          .map((e) =>
              Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? phone;

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer?
      customer;

  final Enum$CountryCode? countryCode;

  final List<
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>
      deliveryAddressPreferences;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phone = phone;
    _resultData['phone'] = l$phone;
    final l$customer = customer;
    _resultData['customer'] = l$customer?.toJson();
    final l$countryCode = countryCode;
    _resultData['countryCode'] =
        l$countryCode == null ? null : toJson$Enum$CountryCode(l$countryCode);
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    _resultData['deliveryAddressPreferences'] =
        l$deliveryAddressPreferences.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$phone = phone;
    final l$customer = customer;
    final l$countryCode = countryCode;
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$phone,
      l$customer,
      l$countryCode,
      Object.hashAll(l$deliveryAddressPreferences.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$customer = customer;
    final lOther$customer = other.customer;
    if (l$customer != lOther$customer) {
      return false;
    }
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (l$countryCode != lOther$countryCode) {
      return false;
    }
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final lOther$deliveryAddressPreferences = other.deliveryAddressPreferences;
    if (l$deliveryAddressPreferences.length !=
        lOther$deliveryAddressPreferences.length) {
      return false;
    }
    for (int i = 0; i < l$deliveryAddressPreferences.length; i++) {
      final l$deliveryAddressPreferences$entry =
          l$deliveryAddressPreferences[i];
      final lOther$deliveryAddressPreferences$entry =
          lOther$deliveryAddressPreferences[i];
      if (l$deliveryAddressPreferences$entry !=
          lOther$deliveryAddressPreferences$entry) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity
    on Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity;

  TRes call({
    String? email,
    String? phone,
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer?
        customer,
    Enum$CountryCode? countryCode,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  });
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
      TRes> get customer;
  TRes deliveryAddressPreferences(
      Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences> Function(
              Iterable<
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
                      Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>>)
          _fn);
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity
      _instance;

  final TRes Function(
      Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? customer = _undefined,
    Object? countryCode = _undefined,
    Object? deliveryAddressPreferences = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
        email: email == _undefined ? _instance.email : (email as String?),
        phone: phone == _undefined ? _instance.phone : (phone as String?),
        customer: customer == _undefined
            ? _instance.customer
            : (customer
                as Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer?),
        countryCode: countryCode == _undefined
            ? _instance.countryCode
            : (countryCode as Enum$CountryCode?),
        deliveryAddressPreferences: deliveryAddressPreferences == _undefined ||
                deliveryAddressPreferences == null
            ? _instance.deliveryAddressPreferences
            : (deliveryAddressPreferences as List<
                Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
      TRes> get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
            .stub(_then(_instance))
        : CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
            local$customer, (e) => call(customer: e));
  }

  TRes deliveryAddressPreferences(
          Iterable<Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences> Function(
                  Iterable<
                      CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
                          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>>)
              _fn) =>
      call(
          deliveryAddressPreferences: _fn(_instance.deliveryAddressPreferences
              .map((e) =>
                  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity(
      this._res);

  TRes _res;

  call({
    String? email,
    String? phone,
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer?
        customer,
    Enum$CountryCode? countryCode,
    List<Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
          TRes>
      get customer =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
              .stub(_res);

  deliveryAddressPreferences(_fn) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer {
  Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer({
    required this.id,
    this.$__typename = 'Customer',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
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
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer) ||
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
    on Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$customer(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences {
  Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
      {required this.$__typename});

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "MailingAddress":
        return Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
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
            is Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences) ||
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences
    on Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        return mailingAddress(this
            as Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)?
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        if (mailingAddress != null) {
          return mailingAddress(this
              as Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    implements
        Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences {
  Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress({
    this.address1,
    this.address2,
    this.city,
    this.provinceCode,
    this.countryCodeV2,
    this.zip,
    this.$__typename = 'MailingAddress',
  });

  factory Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$address2 = json['address2'];
    final l$city = json['city'];
    final l$provinceCode = json['provinceCode'];
    final l$countryCodeV2 = json['countryCodeV2'];
    final l$zip = json['zip'];
    final l$$__typename = json['__typename'];
    return Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
      address1: (l$address1 as String?),
      address2: (l$address2 as String?),
      city: (l$city as String?),
      provinceCode: (l$provinceCode as String?),
      countryCodeV2: l$countryCodeV2 == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCodeV2 as String)),
      zip: (l$zip as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? address1;

  final String? address2;

  final String? city;

  final String? provinceCode;

  final Enum$CountryCode? countryCodeV2;

  final String? zip;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address1 = address1;
    _resultData['address1'] = l$address1;
    final l$address2 = address2;
    _resultData['address2'] = l$address2;
    final l$city = city;
    _resultData['city'] = l$city;
    final l$provinceCode = provinceCode;
    _resultData['provinceCode'] = l$provinceCode;
    final l$countryCodeV2 = countryCodeV2;
    _resultData['countryCodeV2'] = l$countryCodeV2 == null
        ? null
        : toJson$Enum$CountryCode(l$countryCodeV2);
    final l$zip = zip;
    _resultData['zip'] = l$zip;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address1 = address1;
    final l$address2 = address2;
    final l$city = city;
    final l$provinceCode = provinceCode;
    final l$countryCodeV2 = countryCodeV2;
    final l$zip = zip;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address1,
      l$address2,
      l$city,
      l$provinceCode,
      l$countryCodeV2,
      l$zip,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address1 = address1;
    final lOther$address1 = other.address1;
    if (l$address1 != lOther$address1) {
      return false;
    }
    final l$address2 = address2;
    final lOther$address2 = other.address2;
    if (l$address2 != lOther$address2) {
      return false;
    }
    final l$city = city;
    final lOther$city = other.city;
    if (l$city != lOther$city) {
      return false;
    }
    final l$provinceCode = provinceCode;
    final lOther$provinceCode = other.provinceCode;
    if (l$provinceCode != lOther$provinceCode) {
      return false;
    }
    final l$countryCodeV2 = countryCodeV2;
    final lOther$countryCodeV2 = other.countryCodeV2;
    if (l$countryCodeV2 != lOther$countryCodeV2) {
      return false;
    }
    final l$zip = zip;
    final lOther$zip = other.zip;
    if (l$zip != lOther$zip) {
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

extension UtilityExtension$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    on Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress {
  CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress>
      get copyWith =>
          CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
    TRes> {
  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
        instance,
    TRes Function(
            Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        then,
  ) = _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

  factory CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

  TRes call({
    String? address1,
    String? address2,
    String? city,
    String? provinceCode,
    Enum$CountryCode? countryCodeV2,
    String? zip,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    this._instance,
    this._then,
  );

  final Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
      _instance;

  final TRes Function(
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? address2 = _undefined,
    Object? city = _undefined,
    Object? provinceCode = _undefined,
    Object? countryCodeV2 = _undefined,
    Object? zip = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
        address1:
            address1 == _undefined ? _instance.address1 : (address1 as String?),
        address2:
            address2 == _undefined ? _instance.address2 : (address2 as String?),
        city: city == _undefined ? _instance.city : (city as String?),
        provinceCode: provinceCode == _undefined
            ? _instance.provinceCode
            : (provinceCode as String?),
        countryCodeV2: countryCodeV2 == _undefined
            ? _instance.countryCodeV2
            : (countryCodeV2 as Enum$CountryCode?),
        zip: zip == _undefined ? _instance.zip : (zip as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithStubImpl$Mutation$removeItemFromCart$cartLinesRemove$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
      this._res);

  TRes _res;

  call({
    String? address1,
    String? address2,
    String? city,
    String? provinceCode,
    Enum$CountryCode? countryCodeV2,
    String? zip,
    String? $__typename,
  }) =>
      _res;
}
