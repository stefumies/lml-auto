import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$createCart {
  factory Variables$Mutation$createCart({
    required Input$CartBuyerIdentityInput buyerIdentity,
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    List<Input$CartInputMetafieldInput>? metafields,
  }) =>
      Variables$Mutation$createCart._({
        r'buyerIdentity': buyerIdentity,
        if (attributes != null) r'attributes': attributes,
        if (lines != null) r'lines': lines,
        if (discountCodes != null) r'discountCodes': discountCodes,
        if (metafields != null) r'metafields': metafields,
      });

  Variables$Mutation$createCart._(this._$data);

  factory Variables$Mutation$createCart.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$buyerIdentity = data['buyerIdentity'];
    result$data['buyerIdentity'] = Input$CartBuyerIdentityInput.fromJson(
        (l$buyerIdentity as Map<String, dynamic>));
    if (data.containsKey('attributes')) {
      final l$attributes = data['attributes'];
      result$data['attributes'] = (l$attributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('lines')) {
      final l$lines = data['lines'];
      result$data['lines'] = (l$lines as List<dynamic>?)
          ?.map(
              (e) => Input$CartLineInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('discountCodes')) {
      final l$discountCodes = data['discountCodes'];
      result$data['discountCodes'] = (l$discountCodes as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    if (data.containsKey('metafields')) {
      final l$metafields = data['metafields'];
      result$data['metafields'] = (l$metafields as List<dynamic>?)
          ?.map((e) => Input$CartInputMetafieldInput.fromJson(
              (e as Map<String, dynamic>)))
          .toList();
    }
    return Variables$Mutation$createCart._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CartBuyerIdentityInput get buyerIdentity =>
      (_$data['buyerIdentity'] as Input$CartBuyerIdentityInput);

  List<Input$AttributeInput>? get attributes =>
      (_$data['attributes'] as List<Input$AttributeInput>?);

  List<Input$CartLineInput>? get lines =>
      (_$data['lines'] as List<Input$CartLineInput>?);

  List<String>? get discountCodes => (_$data['discountCodes'] as List<String>?);

  List<Input$CartInputMetafieldInput>? get metafields =>
      (_$data['metafields'] as List<Input$CartInputMetafieldInput>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$buyerIdentity = buyerIdentity;
    result$data['buyerIdentity'] = l$buyerIdentity.toJson();
    if (_$data.containsKey('attributes')) {
      final l$attributes = attributes;
      result$data['attributes'] = l$attributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('lines')) {
      final l$lines = lines;
      result$data['lines'] = l$lines?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('discountCodes')) {
      final l$discountCodes = discountCodes;
      result$data['discountCodes'] = l$discountCodes?.map((e) => e).toList();
    }
    if (_$data.containsKey('metafields')) {
      final l$metafields = metafields;
      result$data['metafields'] = l$metafields?.map((e) => e.toJson()).toList();
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$createCart<Variables$Mutation$createCart>
      get copyWith => CopyWith$Variables$Mutation$createCart(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Mutation$createCart) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (_$data.containsKey('attributes') !=
        other._$data.containsKey('attributes')) {
      return false;
    }
    if (l$attributes != null && lOther$attributes != null) {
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
    } else if (l$attributes != lOther$attributes) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (_$data.containsKey('lines') != other._$data.containsKey('lines')) {
      return false;
    }
    if (l$lines != null && lOther$lines != null) {
      if (l$lines.length != lOther$lines.length) {
        return false;
      }
      for (int i = 0; i < l$lines.length; i++) {
        final l$lines$entry = l$lines[i];
        final lOther$lines$entry = lOther$lines[i];
        if (l$lines$entry != lOther$lines$entry) {
          return false;
        }
      }
    } else if (l$lines != lOther$lines) {
      return false;
    }
    final l$discountCodes = discountCodes;
    final lOther$discountCodes = other.discountCodes;
    if (_$data.containsKey('discountCodes') !=
        other._$data.containsKey('discountCodes')) {
      return false;
    }
    if (l$discountCodes != null && lOther$discountCodes != null) {
      if (l$discountCodes.length != lOther$discountCodes.length) {
        return false;
      }
      for (int i = 0; i < l$discountCodes.length; i++) {
        final l$discountCodes$entry = l$discountCodes[i];
        final lOther$discountCodes$entry = lOther$discountCodes[i];
        if (l$discountCodes$entry != lOther$discountCodes$entry) {
          return false;
        }
      }
    } else if (l$discountCodes != lOther$discountCodes) {
      return false;
    }
    final l$metafields = metafields;
    final lOther$metafields = other.metafields;
    if (_$data.containsKey('metafields') !=
        other._$data.containsKey('metafields')) {
      return false;
    }
    if (l$metafields != null && lOther$metafields != null) {
      if (l$metafields.length != lOther$metafields.length) {
        return false;
      }
      for (int i = 0; i < l$metafields.length; i++) {
        final l$metafields$entry = l$metafields[i];
        final lOther$metafields$entry = lOther$metafields[i];
        if (l$metafields$entry != lOther$metafields$entry) {
          return false;
        }
      }
    } else if (l$metafields != lOther$metafields) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$buyerIdentity = buyerIdentity;
    final l$attributes = attributes;
    final l$lines = lines;
    final l$discountCodes = discountCodes;
    final l$metafields = metafields;
    return Object.hashAll([
      l$buyerIdentity,
      _$data.containsKey('attributes')
          ? l$attributes == null
              ? null
              : Object.hashAll(l$attributes.map((v) => v))
          : const {},
      _$data.containsKey('lines')
          ? l$lines == null
              ? null
              : Object.hashAll(l$lines.map((v) => v))
          : const {},
      _$data.containsKey('discountCodes')
          ? l$discountCodes == null
              ? null
              : Object.hashAll(l$discountCodes.map((v) => v))
          : const {},
      _$data.containsKey('metafields')
          ? l$metafields == null
              ? null
              : Object.hashAll(l$metafields.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$createCart<TRes> {
  factory CopyWith$Variables$Mutation$createCart(
    Variables$Mutation$createCart instance,
    TRes Function(Variables$Mutation$createCart) then,
  ) = _CopyWithImpl$Variables$Mutation$createCart;

  factory CopyWith$Variables$Mutation$createCart.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$createCart;

  TRes call({
    Input$CartBuyerIdentityInput? buyerIdentity,
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    List<Input$CartInputMetafieldInput>? metafields,
  });
}

class _CopyWithImpl$Variables$Mutation$createCart<TRes>
    implements CopyWith$Variables$Mutation$createCart<TRes> {
  _CopyWithImpl$Variables$Mutation$createCart(
    this._instance,
    this._then,
  );

  final Variables$Mutation$createCart _instance;

  final TRes Function(Variables$Mutation$createCart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? buyerIdentity = _undefined,
    Object? attributes = _undefined,
    Object? lines = _undefined,
    Object? discountCodes = _undefined,
    Object? metafields = _undefined,
  }) =>
      _then(Variables$Mutation$createCart._({
        ..._instance._$data,
        if (buyerIdentity != _undefined && buyerIdentity != null)
          'buyerIdentity': (buyerIdentity as Input$CartBuyerIdentityInput),
        if (attributes != _undefined)
          'attributes': (attributes as List<Input$AttributeInput>?),
        if (lines != _undefined) 'lines': (lines as List<Input$CartLineInput>?),
        if (discountCodes != _undefined)
          'discountCodes': (discountCodes as List<String>?),
        if (metafields != _undefined)
          'metafields': (metafields as List<Input$CartInputMetafieldInput>?),
      }));
}

class _CopyWithStubImpl$Variables$Mutation$createCart<TRes>
    implements CopyWith$Variables$Mutation$createCart<TRes> {
  _CopyWithStubImpl$Variables$Mutation$createCart(this._res);

  TRes _res;

  call({
    Input$CartBuyerIdentityInput? buyerIdentity,
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    List<Input$CartInputMetafieldInput>? metafields,
  }) =>
      _res;
}

class Mutation$createCart {
  Mutation$createCart({
    this.cartCreate,
    this.$__typename = 'Mutation',
  });

  factory Mutation$createCart.fromJson(Map<String, dynamic> json) {
    final l$cartCreate = json['cartCreate'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart(
      cartCreate: l$cartCreate == null
          ? null
          : Mutation$createCart$cartCreate.fromJson(
              (l$cartCreate as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createCart$cartCreate? cartCreate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cartCreate = cartCreate;
    _resultData['cartCreate'] = l$cartCreate?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cartCreate = cartCreate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$cartCreate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Mutation$createCart) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$cartCreate = cartCreate;
    final lOther$cartCreate = other.cartCreate;
    if (l$cartCreate != lOther$cartCreate) {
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

extension UtilityExtension$Mutation$createCart on Mutation$createCart {
  CopyWith$Mutation$createCart<Mutation$createCart> get copyWith =>
      CopyWith$Mutation$createCart(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$createCart<TRes> {
  factory CopyWith$Mutation$createCart(
    Mutation$createCart instance,
    TRes Function(Mutation$createCart) then,
  ) = _CopyWithImpl$Mutation$createCart;

  factory CopyWith$Mutation$createCart.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createCart;

  TRes call({
    Mutation$createCart$cartCreate? cartCreate,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate<TRes> get cartCreate;
}

class _CopyWithImpl$Mutation$createCart<TRes>
    implements CopyWith$Mutation$createCart<TRes> {
  _CopyWithImpl$Mutation$createCart(
    this._instance,
    this._then,
  );

  final Mutation$createCart _instance;

  final TRes Function(Mutation$createCart) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cartCreate = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart(
        cartCreate: cartCreate == _undefined
            ? _instance.cartCreate
            : (cartCreate as Mutation$createCart$cartCreate?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate<TRes> get cartCreate {
    final local$cartCreate = _instance.cartCreate;
    return local$cartCreate == null
        ? CopyWith$Mutation$createCart$cartCreate.stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate(
            local$cartCreate, (e) => call(cartCreate: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart<TRes>
    implements CopyWith$Mutation$createCart<TRes> {
  _CopyWithStubImpl$Mutation$createCart(this._res);

  TRes _res;

  call({
    Mutation$createCart$cartCreate? cartCreate,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate<TRes> get cartCreate =>
      CopyWith$Mutation$createCart$cartCreate.stub(_res);
}

const documentNodeMutationcreateCart = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.mutation,
    name: NameNode(value: 'createCart'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'buyerIdentity')),
        type: NamedTypeNode(
          name: NameNode(value: 'CartBuyerIdentityInput'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'attributes')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'AttributeInput'),
            isNonNull: true,
          ),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'lines')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'CartLineInput'),
            isNonNull: true,
          ),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'discountCodes')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: true,
          ),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'metafields')),
        type: ListTypeNode(
          type: NamedTypeNode(
            name: NameNode(value: 'CartInputMetafieldInput'),
            isNonNull: true,
          ),
          isNonNull: false,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      ),
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'cartCreate'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'input'),
            value: ObjectValueNode(fields: [
              ObjectFieldNode(
                name: NameNode(value: 'lines'),
                value: VariableNode(name: NameNode(value: 'lines')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'buyerIdentity'),
                value: VariableNode(name: NameNode(value: 'buyerIdentity')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'attributes'),
                value: VariableNode(name: NameNode(value: 'attributes')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'discountCodes'),
                value: VariableNode(name: NameNode(value: 'discountCodes')),
              ),
              ObjectFieldNode(
                name: NameNode(value: 'metafields'),
                value: VariableNode(name: NameNode(value: 'metafields')),
              ),
            ]),
          )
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
Mutation$createCart _parserFn$Mutation$createCart(Map<String, dynamic> data) =>
    Mutation$createCart.fromJson(data);
typedef OnMutationCompleted$Mutation$createCart = FutureOr<void> Function(
  Map<String, dynamic>?,
  Mutation$createCart?,
);

class Options$Mutation$createCart
    extends graphql.MutationOptions<Mutation$createCart> {
  Options$Mutation$createCart({
    String? operationName,
    required Variables$Mutation$createCart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createCart? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createCart? onCompleted,
    graphql.OnMutationUpdate<Mutation$createCart>? update,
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
                    data == null ? null : _parserFn$Mutation$createCart(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateCart,
          parserFn: _parserFn$Mutation$createCart,
        );

  final OnMutationCompleted$Mutation$createCart? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

class WatchOptions$Mutation$createCart
    extends graphql.WatchQueryOptions<Mutation$createCart> {
  WatchOptions$Mutation$createCart({
    String? operationName,
    required Variables$Mutation$createCart variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createCart? typedOptimisticResult,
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
          document: documentNodeMutationcreateCart,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Mutation$createCart,
        );
}

extension ClientExtension$Mutation$createCart on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$createCart>> mutate$createCart(
          Options$Mutation$createCart options) async =>
      await this.mutate(options);

  graphql.ObservableQuery<Mutation$createCart> watchMutation$createCart(
          WatchOptions$Mutation$createCart options) =>
      this.watchMutation(options);
}

class Mutation$createCart$HookResult {
  Mutation$createCart$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$createCart runMutation;

  final graphql.QueryResult<Mutation$createCart> result;
}

Mutation$createCart$HookResult useMutation$createCart(
    [WidgetOptions$Mutation$createCart? options]) {
  final result = graphql_flutter
      .useMutation(options ?? WidgetOptions$Mutation$createCart());
  return Mutation$createCart$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
      variables.toJson(),
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$createCart> useWatchMutation$createCart(
        WatchOptions$Mutation$createCart options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$createCart
    extends graphql.MutationOptions<Mutation$createCart> {
  WidgetOptions$Mutation$createCart({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$createCart? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$createCart? onCompleted,
    graphql.OnMutationUpdate<Mutation$createCart>? update,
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
                    data == null ? null : _parserFn$Mutation$createCart(data),
                  ),
          update: update,
          onError: onError,
          document: documentNodeMutationcreateCart,
          parserFn: _parserFn$Mutation$createCart,
        );

  final OnMutationCompleted$Mutation$createCart? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onCompleted == null
            ? super.properties
            : super.properties.where((property) => property != onCompleted),
        onCompletedWithParsed,
      ];
}

typedef RunMutation$Mutation$createCart
    = graphql.MultiSourceResult<Mutation$createCart> Function(
  Variables$Mutation$createCart, {
  Object? optimisticResult,
  Mutation$createCart? typedOptimisticResult,
});
typedef Builder$Mutation$createCart = widgets.Widget Function(
  RunMutation$Mutation$createCart,
  graphql.QueryResult<Mutation$createCart>?,
);

class Mutation$createCart$Widget
    extends graphql_flutter.Mutation<Mutation$createCart> {
  Mutation$createCart$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$createCart? options,
    required Builder$Mutation$createCart builder,
  }) : super(
          key: key,
          options: options ?? WidgetOptions$Mutation$createCart(),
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

class Mutation$createCart$cartCreate {
  Mutation$createCart$cartCreate({
    this.cart,
    this.$__typename = 'CartCreatePayload',
  });

  factory Mutation$createCart$cartCreate.fromJson(Map<String, dynamic> json) {
    final l$cart = json['cart'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate(
      cart: l$cart == null
          ? null
          : Mutation$createCart$cartCreate$cart.fromJson(
              (l$cart as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createCart$cartCreate$cart? cart;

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
    if (!(other is Mutation$createCart$cartCreate) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate
    on Mutation$createCart$cartCreate {
  CopyWith$Mutation$createCart$cartCreate<Mutation$createCart$cartCreate>
      get copyWith => CopyWith$Mutation$createCart$cartCreate(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate(
    Mutation$createCart$cartCreate instance,
    TRes Function(Mutation$createCart$cartCreate) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate;

  factory CopyWith$Mutation$createCart$cartCreate.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate;

  TRes call({
    Mutation$createCart$cartCreate$cart? cart,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart<TRes> get cart;
}

class _CopyWithImpl$Mutation$createCart$cartCreate<TRes>
    implements CopyWith$Mutation$createCart$cartCreate<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate _instance;

  final TRes Function(Mutation$createCart$cartCreate) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cart = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate(
        cart: cart == _undefined
            ? _instance.cart
            : (cart as Mutation$createCart$cartCreate$cart?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart<TRes> get cart {
    final local$cart = _instance.cart;
    return local$cart == null
        ? CopyWith$Mutation$createCart$cartCreate$cart.stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart(
            local$cart, (e) => call(cart: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate<TRes>
    implements CopyWith$Mutation$createCart$cartCreate<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate(this._res);

  TRes _res;

  call({
    Mutation$createCart$cartCreate$cart? cart,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart<TRes> get cart =>
      CopyWith$Mutation$createCart$cartCreate$cart.stub(_res);
}

class Mutation$createCart$cartCreate$cart {
  Mutation$createCart$cartCreate$cart({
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

  factory Mutation$createCart$cartCreate$cart.fromJson(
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
    return Mutation$createCart$cartCreate$cart(
      id: (l$id as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      lines: Mutation$createCart$cartCreate$cart$lines.fromJson(
          (l$lines as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) => Mutation$createCart$cartCreate$cart$attributes.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      cost: Mutation$createCart$cartCreate$cart$cost.fromJson(
          (l$cost as Map<String, dynamic>)),
      buyerIdentity: Mutation$createCart$cartCreate$cart$buyerIdentity.fromJson(
          (l$buyerIdentity as Map<String, dynamic>)),
      checkoutUrl: (l$checkoutUrl as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String createdAt;

  final String updatedAt;

  final Mutation$createCart$cartCreate$cart$lines lines;

  final List<Mutation$createCart$cartCreate$cart$attributes> attributes;

  final Mutation$createCart$cartCreate$cart$cost cost;

  final Mutation$createCart$cartCreate$cart$buyerIdentity buyerIdentity;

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
    if (!(other is Mutation$createCart$cartCreate$cart) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart
    on Mutation$createCart$cartCreate$cart {
  CopyWith$Mutation$createCart$cartCreate$cart<
          Mutation$createCart$cartCreate$cart>
      get copyWith => CopyWith$Mutation$createCart$cartCreate$cart(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart(
    Mutation$createCart$cartCreate$cart instance,
    TRes Function(Mutation$createCart$cartCreate$cart) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart;

  factory CopyWith$Mutation$createCart$cartCreate$cart.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart;

  TRes call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Mutation$createCart$cartCreate$cart$lines? lines,
    List<Mutation$createCart$cartCreate$cart$attributes>? attributes,
    Mutation$createCart$cartCreate$cart$cost? cost,
    Mutation$createCart$cartCreate$cart$buyerIdentity? buyerIdentity,
    String? checkoutUrl,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> get lines;
  TRes attributes(
      Iterable<Mutation$createCart$cartCreate$cart$attributes> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$attributes<
                      Mutation$createCart$cartCreate$cart$attributes>>)
          _fn);
  CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> get cost;
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes>
      get buyerIdentity;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart) _then;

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
      _then(Mutation$createCart$cartCreate$cart(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        createdAt: createdAt == _undefined || createdAt == null
            ? _instance.createdAt
            : (createdAt as String),
        updatedAt: updatedAt == _undefined || updatedAt == null
            ? _instance.updatedAt
            : (updatedAt as String),
        lines: lines == _undefined || lines == null
            ? _instance.lines
            : (lines as Mutation$createCart$cartCreate$cart$lines),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes
                as List<Mutation$createCart$cartCreate$cart$attributes>),
        cost: cost == _undefined || cost == null
            ? _instance.cost
            : (cost as Mutation$createCart$cartCreate$cart$cost),
        buyerIdentity: buyerIdentity == _undefined || buyerIdentity == null
            ? _instance.buyerIdentity
            : (buyerIdentity
                as Mutation$createCart$cartCreate$cart$buyerIdentity),
        checkoutUrl: checkoutUrl == _undefined || checkoutUrl == null
            ? _instance.checkoutUrl
            : (checkoutUrl as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> get lines {
    final local$lines = _instance.lines;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines(
        local$lines, (e) => call(lines: e));
  }

  TRes attributes(
          Iterable<Mutation$createCart$cartCreate$cart$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$attributes<
                          Mutation$createCart$cartCreate$cart$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map(
              (e) => CopyWith$Mutation$createCart$cartCreate$cart$attributes(
                    e,
                    (i) => i,
                  ))).toList());

  CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> get cost {
    final local$cost = _instance.cost;
    return CopyWith$Mutation$createCart$cartCreate$cart$cost(
        local$cost, (e) => call(cost: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes>
      get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity(
        local$buyerIdentity, (e) => call(buyerIdentity: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart(this._res);

  TRes _res;

  call({
    String? id,
    String? createdAt,
    String? updatedAt,
    Mutation$createCart$cartCreate$cart$lines? lines,
    List<Mutation$createCart$cartCreate$cart$attributes>? attributes,
    Mutation$createCart$cartCreate$cart$cost? cost,
    Mutation$createCart$cartCreate$cart$buyerIdentity? buyerIdentity,
    String? checkoutUrl,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> get lines =>
      CopyWith$Mutation$createCart$cartCreate$cart$lines.stub(_res);

  attributes(_fn) => _res;

  CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> get cost =>
      CopyWith$Mutation$createCart$cartCreate$cart$cost.stub(_res);

  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes>
      get buyerIdentity =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity.stub(_res);
}

class Mutation$createCart$cartCreate$cart$lines {
  Mutation$createCart$cartCreate$cart$lines({
    required this.edges,
    this.$__typename = 'BaseCartLineConnection',
  });

  factory Mutation$createCart$cartCreate$cart$lines.fromJson(
      Map<String, dynamic> json) {
    final l$edges = json['edges'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines(
      edges: (l$edges as List<dynamic>)
          .map((e) => Mutation$createCart$cartCreate$cart$lines$edges.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Mutation$createCart$cartCreate$cart$lines$edges> edges;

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
    if (!(other is Mutation$createCart$cartCreate$cart$lines) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines
    on Mutation$createCart$cartCreate$cart$lines {
  CopyWith$Mutation$createCart$cartCreate$cart$lines<
          Mutation$createCart$cartCreate$cart$lines>
      get copyWith => CopyWith$Mutation$createCart$cartCreate$cart$lines(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines(
    Mutation$createCart$cartCreate$cart$lines instance,
    TRes Function(Mutation$createCart$cartCreate$cart$lines) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines;

  TRes call({
    List<Mutation$createCart$cartCreate$cart$lines$edges>? edges,
    String? $__typename,
  });
  TRes edges(
      Iterable<Mutation$createCart$cartCreate$cart$lines$edges> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<
                      Mutation$createCart$cartCreate$cart$lines$edges>>)
          _fn);
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$lines) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? edges = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$lines(
        edges: edges == _undefined || edges == null
            ? _instance.edges
            : (edges as List<Mutation$createCart$cartCreate$cart$lines$edges>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes edges(
          Iterable<Mutation$createCart$cartCreate$cart$lines$edges> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<
                          Mutation$createCart$cartCreate$cart$lines$edges>>)
              _fn) =>
      call(
          edges: _fn(_instance.edges.map(
              (e) => CopyWith$Mutation$createCart$cartCreate$cart$lines$edges(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$lines<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines(this._res);

  TRes _res;

  call({
    List<Mutation$createCart$cartCreate$cart$lines$edges>? edges,
    String? $__typename,
  }) =>
      _res;

  edges(_fn) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges {
  Mutation$createCart$cartCreate$cart$lines$edges({
    required this.node,
    this.$__typename = 'BaseCartLineEdge',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges.fromJson(
      Map<String, dynamic> json) {
    final l$node = json['node'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges(
      node: Mutation$createCart$cartCreate$cart$lines$edges$node.fromJson(
          (l$node as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createCart$cartCreate$cart$lines$edges$node node;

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
    if (!(other is Mutation$createCart$cartCreate$cart$lines$edges) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges
    on Mutation$createCart$cartCreate$cart$lines$edges {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<
          Mutation$createCart$cartCreate$cart$lines$edges>
      get copyWith => CopyWith$Mutation$createCart$cartCreate$cart$lines$edges(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges(
    Mutation$createCart$cartCreate$cart$lines$edges instance,
    TRes Function(Mutation$createCart$cartCreate$cart$lines$edges) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges;

  TRes call({
    Mutation$createCart$cartCreate$cart$lines$edges$node? node,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes> get node;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$lines$edges) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? node = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$lines$edges(
        node: node == _undefined || node == null
            ? _instance.node
            : (node as Mutation$createCart$cartCreate$cart$lines$edges$node),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes> get node {
    final local$node = _instance.node;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node(
        local$node, (e) => call(node: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$lines$edges<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges(this._res);

  TRes _res;

  call({
    Mutation$createCart$cartCreate$cart$lines$edges$node? node,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes>
      get node =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node.stub(
              _res);
}

class Mutation$createCart$cartCreate$cart$lines$edges$node {
  Mutation$createCart$cartCreate$cart$lines$edges$node({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    required this.$__typename,
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "CartLine":
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine
            .fromJson(json);

      case "ComponentizableCartLine":
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine
            .fromJson(json);

      default:
        final l$id = json['id'];
        final l$quantity = json['quantity'];
        final l$merchandise = json['merchandise'];
        final l$attributes = json['attributes'];
        final l$$__typename = json['__typename'];
        return Mutation$createCart$cartCreate$cart$lines$edges$node(
          id: (l$id as String),
          quantity: (l$quantity as int),
          merchandise:
              Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise
                  .fromJson((l$merchandise as Map<String, dynamic>)),
          attributes: (l$attributes as List<dynamic>)
              .map((e) =>
                  Mutation$createCart$cartCreate$cart$lines$edges$node$attributes
                      .fromJson((e as Map<String, dynamic>)))
              .toList(),
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String id;

  final int quantity;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise
      merchandise;

  final List<Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>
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
    if (!(other is Mutation$createCart$cartCreate$cart$lines$edges$node) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node
    on Mutation$createCart$cartCreate$cart$lines$edges$node {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<
          Mutation$createCart$cartCreate$cart$lines$edges$node>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine)
        cartLine,
    required _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine)
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        return cartLine(this
            as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine);

      case "ComponentizableCartLine":
        return componentizableCartLine(this
            as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine)?
        cartLine,
    _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine)?
        componentizableCartLine,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "CartLine":
        if (cartLine != null) {
          return cartLine(this
              as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine);
        } else {
          return orElse();
        }

      case "ComponentizableCartLine":
        if (componentizableCartLine != null) {
          return componentizableCartLine(this
              as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node(
    Mutation$createCart$cartCreate$cart$lines$edges$node instance,
    TRes Function(Mutation$createCart$cartCreate$cart$lines$edges$node) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node;

  TRes call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$attributes> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
                      Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$lines$edges$node)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$lines$edges$node(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
                          Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
      {required this.$__typename});

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise
    on Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise
      _instance;

  final TRes Function(
      Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) =>
      _then(Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant
    implements
        Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant
    on Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant)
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
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image {
  Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
    on Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2 {
  Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
    on Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
    Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$attributes {
  Mutation$createCart$cartCreate$cart$lines$edges$node$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$attributes) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes
    on Mutation$createCart$cartCreate$cart$lines$edges$node$attributes {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
          Mutation$createCart$cartCreate$cart$lines$edges$node$attributes>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
    Mutation$createCart$cartCreate$cart$lines$edges$node$attributes instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$attributes)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$attributes
      _instance;

  final TRes Function(
      Mutation$createCart$cartCreate$cart$lines$edges$node$attributes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine
    implements Mutation$createCart$cartCreate$cart$lines$edges$node {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    this.$__typename = 'CartLine',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
              .fromJson((l$merchandise as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
      merchandise;

  final List<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine;

  TRes call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
                      Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine
      _instance;

  final TRes Function(
      Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandise = _undefined,
    Object? attributes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
                          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
    implements
        Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
      {required this.$__typename});

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    implements
        Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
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
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2 {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes
    implements Mutation$createCart$cartCreate$cart$lines$edges$node$attributes {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$CartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine
    implements Mutation$createCart$cartCreate$cart$lines$edges$node {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine({
    required this.id,
    required this.quantity,
    required this.merchandise,
    required this.attributes,
    this.$__typename = 'ComponentizableCartLine',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$quantity = json['quantity'];
    final l$merchandise = json['merchandise'];
    final l$attributes = json['attributes'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
      id: (l$id as String),
      quantity: (l$quantity as int),
      merchandise:
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .fromJson((l$merchandise as Map<String, dynamic>)),
      attributes: (l$attributes as List<dynamic>)
          .map((e) =>
              Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final int quantity;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      merchandise;

  final List<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine;

  TRes call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise;
  TRes attributes(
      Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                      Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
          _fn);
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine)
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
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        quantity: quantity == _undefined || quantity == null
            ? _instance.quantity
            : (quantity as int),
        merchandise: merchandise == _undefined || merchandise == null
            ? _instance.merchandise
            : (merchandise
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise),
        attributes: attributes == _undefined || attributes == null
            ? _instance.attributes
            : (attributes as List<
                Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
      TRes> get merchandise {
    final local$merchandise = _instance.merchandise;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
        local$merchandise, (e) => call(merchandise: e));
  }

  TRes attributes(
          Iterable<Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
                          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>>)
              _fn) =>
      call(
          attributes: _fn(_instance.attributes.map((e) =>
              CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine(
      this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise?
        merchandise,
    List<Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>?
        attributes,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          TRes>
      get merchandise =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
              .stub(_res);

  attributes(_fn) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    implements
        Mutation$createCart$cartCreate$cart$lines$edges$node$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      {required this.$__typename});

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "ProductVariant":
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        return productVariant(this
            as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)?
        productVariant,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "ProductVariant":
        if (productVariant != null) {
          return productVariant(this
              as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    implements
        Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant({
    required this.id,
    this.image,
    required this.priceV2,
    required this.title,
    this.$__typename = 'ProductVariant',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$image = json['image'];
    final l$priceV2 = json['priceV2'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      id: (l$id as String),
      image: l$image == null
          ? null
          : Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .fromJson((l$image as Map<String, dynamic>)),
      priceV2:
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
              .fromJson((l$priceV2 as Map<String, dynamic>)),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
      image;

  @Deprecated('Use `price` instead.')
  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant;

  TRes call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image;
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant)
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
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        image: image == _undefined
            ? _instance.image
            : (image
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?),
        priceV2: priceV2 == _undefined || priceV2 == null
            ? _instance.priceV2
            : (priceV2
                as Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
      TRes> get image {
    final local$image = _instance.image;
    return local$image == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
            .stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            local$image, (e) => call(image: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
      TRes> get priceV2 {
    final local$priceV2 = _instance.priceV2;
    return CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
        local$priceV2, (e) => call(priceV2: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant(
      this._res);

  TRes _res;

  call({
    String? id,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image?
        image,
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2?
        priceV2,
    String? title,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          TRes>
      get image =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
              .stub(_res);

  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
          TRes>
      get priceV2 =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
              .stub(_res);
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image({
    required this.url,
    this.id,
    this.$__typename = 'Image',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image;

  TRes call({
    String? url,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        id: id == _undefined ? _instance.id : (id as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$image(
      this._res);

  TRes _res;

  call({
    String? url,
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2 {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2 {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$merchandise$$ProductVariant$priceV2(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes
    implements Mutation$createCart$cartCreate$cart$lines$edges$node$attributes {
  Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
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
            is Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes
    on Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes {
  CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  factory CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$lines$edges$node$$ComponentizableCartLine$attributes(
      this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$attributes {
  Mutation$createCart$cartCreate$cart$attributes({
    required this.key,
    this.value,
    this.$__typename = 'Attribute',
  });

  factory Mutation$createCart$cartCreate$cart$attributes.fromJson(
      Map<String, dynamic> json) {
    final l$key = json['key'];
    final l$value = json['value'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$attributes(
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
    if (!(other is Mutation$createCart$cartCreate$cart$attributes) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$attributes
    on Mutation$createCart$cartCreate$cart$attributes {
  CopyWith$Mutation$createCart$cartCreate$cart$attributes<
          Mutation$createCart$cartCreate$cart$attributes>
      get copyWith => CopyWith$Mutation$createCart$cartCreate$cart$attributes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$attributes<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$attributes(
    Mutation$createCart$cartCreate$cart$attributes instance,
    TRes Function(Mutation$createCart$cartCreate$cart$attributes) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$attributes;

  factory CopyWith$Mutation$createCart$cartCreate$cart$attributes.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$attributes;

  TRes call({
    String? key,
    String? value,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$attributes<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$attributes<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$attributes(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$attributes _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$attributes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$attributes(
        key: key == _undefined || key == null ? _instance.key : (key as String),
        value: value == _undefined ? _instance.value : (value as String?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$attributes<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$attributes<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$attributes(this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$cost {
  Mutation$createCart$cartCreate$cart$cost({
    required this.totalAmount,
    required this.subtotalAmount,
    this.totalTaxAmount,
    this.totalDutyAmount,
    this.$__typename = 'CartCost',
  });

  factory Mutation$createCart$cartCreate$cart$cost.fromJson(
      Map<String, dynamic> json) {
    final l$totalAmount = json['totalAmount'];
    final l$subtotalAmount = json['subtotalAmount'];
    final l$totalTaxAmount = json['totalTaxAmount'];
    final l$totalDutyAmount = json['totalDutyAmount'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$cost(
      totalAmount:
          Mutation$createCart$cartCreate$cart$cost$totalAmount.fromJson(
              (l$totalAmount as Map<String, dynamic>)),
      subtotalAmount:
          Mutation$createCart$cartCreate$cart$cost$subtotalAmount.fromJson(
              (l$subtotalAmount as Map<String, dynamic>)),
      totalTaxAmount: l$totalTaxAmount == null
          ? null
          : Mutation$createCart$cartCreate$cart$cost$totalTaxAmount.fromJson(
              (l$totalTaxAmount as Map<String, dynamic>)),
      totalDutyAmount: l$totalDutyAmount == null
          ? null
          : Mutation$createCart$cartCreate$cart$cost$totalDutyAmount.fromJson(
              (l$totalDutyAmount as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$createCart$cartCreate$cart$cost$totalAmount totalAmount;

  final Mutation$createCart$cartCreate$cart$cost$subtotalAmount subtotalAmount;

  final Mutation$createCart$cartCreate$cart$cost$totalTaxAmount? totalTaxAmount;

  final Mutation$createCart$cartCreate$cart$cost$totalDutyAmount?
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
    if (!(other is Mutation$createCart$cartCreate$cart$cost) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$cost
    on Mutation$createCart$cartCreate$cart$cost {
  CopyWith$Mutation$createCart$cartCreate$cart$cost<
          Mutation$createCart$cartCreate$cart$cost>
      get copyWith => CopyWith$Mutation$createCart$cartCreate$cart$cost(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$cost(
    Mutation$createCart$cartCreate$cart$cost instance,
    TRes Function(Mutation$createCart$cartCreate$cart$cost) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost;

  factory CopyWith$Mutation$createCart$cartCreate$cart$cost.stub(TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost;

  TRes call({
    Mutation$createCart$cartCreate$cart$cost$totalAmount? totalAmount,
    Mutation$createCart$cartCreate$cart$cost$subtotalAmount? subtotalAmount,
    Mutation$createCart$cartCreate$cart$cost$totalTaxAmount? totalTaxAmount,
    Mutation$createCart$cartCreate$cart$cost$totalDutyAmount? totalDutyAmount,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes>
      get totalAmount;
  CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<TRes>
      get subtotalAmount;
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<TRes>
      get totalTaxAmount;
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<TRes>
      get totalDutyAmount;
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$cost _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$cost) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? totalAmount = _undefined,
    Object? subtotalAmount = _undefined,
    Object? totalTaxAmount = _undefined,
    Object? totalDutyAmount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$cost(
        totalAmount: totalAmount == _undefined || totalAmount == null
            ? _instance.totalAmount
            : (totalAmount
                as Mutation$createCart$cartCreate$cart$cost$totalAmount),
        subtotalAmount: subtotalAmount == _undefined || subtotalAmount == null
            ? _instance.subtotalAmount
            : (subtotalAmount
                as Mutation$createCart$cartCreate$cart$cost$subtotalAmount),
        totalTaxAmount: totalTaxAmount == _undefined
            ? _instance.totalTaxAmount
            : (totalTaxAmount
                as Mutation$createCart$cartCreate$cart$cost$totalTaxAmount?),
        totalDutyAmount: totalDutyAmount == _undefined
            ? _instance.totalDutyAmount
            : (totalDutyAmount
                as Mutation$createCart$cartCreate$cart$cost$totalDutyAmount?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes>
      get totalAmount {
    final local$totalAmount = _instance.totalAmount;
    return CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount(
        local$totalAmount, (e) => call(totalAmount: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<TRes>
      get subtotalAmount {
    final local$subtotalAmount = _instance.subtotalAmount;
    return CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
        local$subtotalAmount, (e) => call(subtotalAmount: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<TRes>
      get totalTaxAmount {
    final local$totalTaxAmount = _instance.totalTaxAmount;
    return local$totalTaxAmount == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount.stub(
            _then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
            local$totalTaxAmount, (e) => call(totalTaxAmount: e));
  }

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<TRes>
      get totalDutyAmount {
    final local$totalDutyAmount = _instance.totalDutyAmount;
    return local$totalDutyAmount == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount
            .stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
            local$totalDutyAmount, (e) => call(totalDutyAmount: e));
  }
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost<TRes>
    implements CopyWith$Mutation$createCart$cartCreate$cart$cost<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost(this._res);

  TRes _res;

  call({
    Mutation$createCart$cartCreate$cart$cost$totalAmount? totalAmount,
    Mutation$createCart$cartCreate$cart$cost$subtotalAmount? subtotalAmount,
    Mutation$createCart$cartCreate$cart$cost$totalTaxAmount? totalTaxAmount,
    Mutation$createCart$cartCreate$cart$cost$totalDutyAmount? totalDutyAmount,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes>
      get totalAmount =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount.stub(
              _res);

  CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<TRes>
      get subtotalAmount =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount.stub(
              _res);

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<TRes>
      get totalTaxAmount =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount.stub(
              _res);

  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<TRes>
      get totalDutyAmount =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount
              .stub(_res);
}

class Mutation$createCart$cartCreate$cart$cost$totalAmount {
  Mutation$createCart$cartCreate$cart$cost$totalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$cost$totalAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$cost$totalAmount(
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
    if (!(other is Mutation$createCart$cartCreate$cart$cost$totalAmount) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$cost$totalAmount
    on Mutation$createCart$cartCreate$cart$cost$totalAmount {
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<
          Mutation$createCart$cartCreate$cart$cost$totalAmount>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount(
    Mutation$createCart$cartCreate$cart$cost$totalAmount instance,
    TRes Function(Mutation$createCart$cartCreate$cart$cost$totalAmount) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount;

  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$cost$totalAmount _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$cost$totalAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$cost$totalAmount(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalAmount<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$cost$subtotalAmount {
  Mutation$createCart$cartCreate$cart$cost$subtotalAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$cost$subtotalAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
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
    if (!(other is Mutation$createCart$cartCreate$cart$cost$subtotalAmount) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$cost$subtotalAmount
    on Mutation$createCart$cartCreate$cart$cost$subtotalAmount {
  CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<
          Mutation$createCart$cartCreate$cart$cost$subtotalAmount>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
    Mutation$createCart$cartCreate$cart$cost$subtotalAmount instance,
    TRes Function(Mutation$createCart$cartCreate$cart$cost$subtotalAmount) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount;

  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$cost$subtotalAmount _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$cost$subtotalAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$subtotalAmount<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$subtotalAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$cost$totalTaxAmount {
  Mutation$createCart$cartCreate$cart$cost$totalTaxAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$cost$totalTaxAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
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
    if (!(other is Mutation$createCart$cartCreate$cart$cost$totalTaxAmount) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount
    on Mutation$createCart$cartCreate$cart$cost$totalTaxAmount {
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<
          Mutation$createCart$cartCreate$cart$cost$totalTaxAmount>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
    Mutation$createCart$cartCreate$cart$cost$totalTaxAmount instance,
    TRes Function(Mutation$createCart$cartCreate$cart$cost$totalTaxAmount) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount;

  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$cost$totalTaxAmount _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$cost$totalTaxAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalTaxAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$cost$totalDutyAmount {
  Mutation$createCart$cartCreate$cart$cost$totalDutyAmount({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Mutation$createCart$cartCreate$cart$cost$totalDutyAmount.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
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
    if (!(other is Mutation$createCart$cartCreate$cart$cost$totalDutyAmount) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount
    on Mutation$createCart$cartCreate$cart$cost$totalDutyAmount {
  CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
          Mutation$createCart$cartCreate$cart$cost$totalDutyAmount>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
    Mutation$createCart$cartCreate$cart$cost$totalDutyAmount instance,
    TRes Function(Mutation$createCart$cartCreate$cart$cost$totalDutyAmount)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount;

  factory CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$cost$totalDutyAmount _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$cost$totalDutyAmount)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$cost$totalDutyAmount(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$buyerIdentity {
  Mutation$createCart$cartCreate$cart$buyerIdentity({
    this.email,
    this.phone,
    this.customer,
    this.countryCode,
    required this.deliveryAddressPreferences,
    this.$__typename = 'CartBuyerIdentity',
  });

  factory Mutation$createCart$cartCreate$cart$buyerIdentity.fromJson(
      Map<String, dynamic> json) {
    final l$email = json['email'];
    final l$phone = json['phone'];
    final l$customer = json['customer'];
    final l$countryCode = json['countryCode'];
    final l$deliveryAddressPreferences = json['deliveryAddressPreferences'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$buyerIdentity(
      email: (l$email as String?),
      phone: (l$phone as String?),
      customer: l$customer == null
          ? null
          : Mutation$createCart$cartCreate$cart$buyerIdentity$customer.fromJson(
              (l$customer as Map<String, dynamic>)),
      countryCode: l$countryCode == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCode as String)),
      deliveryAddressPreferences: (l$deliveryAddressPreferences
              as List<dynamic>)
          .map((e) =>
              Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? email;

  final String? phone;

  final Mutation$createCart$cartCreate$cart$buyerIdentity$customer? customer;

  final Enum$CountryCode? countryCode;

  final List<
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>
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
    if (!(other is Mutation$createCart$cartCreate$cart$buyerIdentity) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$buyerIdentity
    on Mutation$createCart$cartCreate$cart$buyerIdentity {
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<
          Mutation$createCart$cartCreate$cart$buyerIdentity>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity(
    Mutation$createCart$cartCreate$cart$buyerIdentity instance,
    TRes Function(Mutation$createCart$cartCreate$cart$buyerIdentity) then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity;

  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity;

  TRes call({
    String? email,
    String? phone,
    Mutation$createCart$cartCreate$cart$buyerIdentity$customer? customer,
    Enum$CountryCode? countryCode,
    List<Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  });
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<TRes>
      get customer;
  TRes deliveryAddressPreferences(
      Iterable<Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences> Function(
              Iterable<
                  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
                      Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>>)
          _fn);
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$buyerIdentity _instance;

  final TRes Function(Mutation$createCart$cartCreate$cart$buyerIdentity) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? customer = _undefined,
    Object? countryCode = _undefined,
    Object? deliveryAddressPreferences = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$buyerIdentity(
        email: email == _undefined ? _instance.email : (email as String?),
        phone: phone == _undefined ? _instance.phone : (phone as String?),
        customer: customer == _undefined
            ? _instance.customer
            : (customer
                as Mutation$createCart$cartCreate$cart$buyerIdentity$customer?),
        countryCode: countryCode == _undefined
            ? _instance.countryCode
            : (countryCode as Enum$CountryCode?),
        deliveryAddressPreferences: deliveryAddressPreferences == _undefined ||
                deliveryAddressPreferences == null
            ? _instance.deliveryAddressPreferences
            : (deliveryAddressPreferences as List<
                Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<TRes>
      get customer {
    final local$customer = _instance.customer;
    return local$customer == null
        ? CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer
            .stub(_then(_instance))
        : CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
            local$customer, (e) => call(customer: e));
  }

  TRes deliveryAddressPreferences(
          Iterable<Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences> Function(
                  Iterable<
                      CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
                          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>>)
              _fn) =>
      call(
          deliveryAddressPreferences: _fn(_instance.deliveryAddressPreferences
              .map((e) =>
                  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity<TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity(
      this._res);

  TRes _res;

  call({
    String? email,
    String? phone,
    Mutation$createCart$cartCreate$cart$buyerIdentity$customer? customer,
    Enum$CountryCode? countryCode,
    List<Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>?
        deliveryAddressPreferences,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<TRes>
      get customer =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer
              .stub(_res);

  deliveryAddressPreferences(_fn) => _res;
}

class Mutation$createCart$cartCreate$cart$buyerIdentity$customer {
  Mutation$createCart$cartCreate$cart$buyerIdentity$customer({
    required this.id,
    this.$__typename = 'Customer',
  });

  factory Mutation$createCart$cartCreate$cart$buyerIdentity$customer.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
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
            is Mutation$createCart$cartCreate$cart$buyerIdentity$customer) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$buyerIdentity$customer
    on Mutation$createCart$cartCreate$cart$buyerIdentity$customer {
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
          Mutation$createCart$cartCreate$cart$buyerIdentity$customer>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
    Mutation$createCart$cartCreate$cart$buyerIdentity$customer instance,
    TRes Function(Mutation$createCart$cartCreate$cart$buyerIdentity$customer)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer;

  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer;

  TRes call({
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$buyerIdentity$customer _instance;

  final TRes Function(
      Mutation$createCart$cartCreate$cart$buyerIdentity$customer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$customer<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$customer(
      this._res);

  TRes _res;

  call({
    String? id,
    String? $__typename,
  }) =>
      _res;
}

class Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences {
  Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
      {required this.$__typename});

  factory Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "MailingAddress":
        return Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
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
            is Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences
    on Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences {
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        return mailingAddress(this
            as Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)?
        mailingAddress,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MailingAddress":
        if (mailingAddress != null) {
          return mailingAddress(this
              as Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
    Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences;

  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    implements
        Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences {
  Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress({
    this.address1,
    this.address2,
    this.city,
    this.provinceCode,
    this.countryCodeV2,
    this.zip,
    this.$__typename = 'MailingAddress',
  });

  factory Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.fromJson(
      Map<String, dynamic> json) {
    final l$address1 = json['address1'];
    final l$address2 = json['address2'];
    final l$city = json['city'];
    final l$provinceCode = json['provinceCode'];
    final l$countryCodeV2 = json['countryCodeV2'];
    final l$zip = json['zip'];
    final l$$__typename = json['__typename'];
    return Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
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
            is Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress) ||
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

extension UtilityExtension$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
    on Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress {
  CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress>
      get copyWith =>
          CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
    TRes> {
  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
        instance,
    TRes Function(
            Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
        then,
  ) = _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

  factory CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress.stub(
          TRes res) =
      _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress;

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

class _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
    this._instance,
    this._then,
  );

  final Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
      _instance;

  final TRes Function(
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress)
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
          Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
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

class _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
        TRes>
    implements
        CopyWith$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress<
            TRes> {
  _CopyWithStubImpl$Mutation$createCart$cartCreate$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress(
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
