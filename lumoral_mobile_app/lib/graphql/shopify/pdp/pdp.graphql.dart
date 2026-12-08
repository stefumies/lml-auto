import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$product {
  factory Variables$Query$product({required String id}) =>
      Variables$Query$product._({
        r'id': id,
      });

  Variables$Query$product._(this._$data);

  factory Variables$Query$product.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$product._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$product<Variables$Query$product> get copyWith =>
      CopyWith$Variables$Query$product(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$product) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    return Object.hashAll([l$id]);
  }
}

abstract class CopyWith$Variables$Query$product<TRes> {
  factory CopyWith$Variables$Query$product(
    Variables$Query$product instance,
    TRes Function(Variables$Query$product) then,
  ) = _CopyWithImpl$Variables$Query$product;

  factory CopyWith$Variables$Query$product.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$product;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$product<TRes>
    implements CopyWith$Variables$Query$product<TRes> {
  _CopyWithImpl$Variables$Query$product(
    this._instance,
    this._then,
  );

  final Variables$Query$product _instance;

  final TRes Function(Variables$Query$product) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(Variables$Query$product._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$product<TRes>
    implements CopyWith$Variables$Query$product<TRes> {
  _CopyWithStubImpl$Variables$Query$product(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$product {
  Query$product({
    this.product,
    this.$__typename = 'QueryRoot',
  });

  factory Query$product.fromJson(Map<String, dynamic> json) {
    final l$product = json['product'];
    final l$$__typename = json['__typename'];
    return Query$product(
      product: l$product == null
          ? null
          : Query$product$product.fromJson((l$product as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$product$product? product;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$product = product;
    _resultData['product'] = l$product?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$product = product;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$product,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$product = product;
    final lOther$product = other.product;
    if (l$product != lOther$product) {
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

extension UtilityExtension$Query$product on Query$product {
  CopyWith$Query$product<Query$product> get copyWith => CopyWith$Query$product(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$product<TRes> {
  factory CopyWith$Query$product(
    Query$product instance,
    TRes Function(Query$product) then,
  ) = _CopyWithImpl$Query$product;

  factory CopyWith$Query$product.stub(TRes res) =
      _CopyWithStubImpl$Query$product;

  TRes call({
    Query$product$product? product,
    String? $__typename,
  });
  CopyWith$Query$product$product<TRes> get product;
}

class _CopyWithImpl$Query$product<TRes>
    implements CopyWith$Query$product<TRes> {
  _CopyWithImpl$Query$product(
    this._instance,
    this._then,
  );

  final Query$product _instance;

  final TRes Function(Query$product) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? product = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product(
        product: product == _undefined
            ? _instance.product
            : (product as Query$product$product?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$product$product<TRes> get product {
    final local$product = _instance.product;
    return local$product == null
        ? CopyWith$Query$product$product.stub(_then(_instance))
        : CopyWith$Query$product$product(
            local$product, (e) => call(product: e));
  }
}

class _CopyWithStubImpl$Query$product<TRes>
    implements CopyWith$Query$product<TRes> {
  _CopyWithStubImpl$Query$product(this._res);

  TRes _res;

  call({
    Query$product$product? product,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$product$product<TRes> get product =>
      CopyWith$Query$product$product.stub(_res);
}

const documentNodeQueryproduct = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'product'),
    variableDefinitions: [
      VariableDefinitionNode(
        variable: VariableNode(name: NameNode(value: 'id')),
        type: NamedTypeNode(
          name: NameNode(value: 'ID'),
          isNonNull: true,
        ),
        defaultValue: DefaultValueNode(value: null),
        directives: [],
      )
    ],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'product'),
        alias: null,
        arguments: [
          ArgumentNode(
            name: NameNode(value: 'id'),
            value: VariableNode(name: NameNode(value: 'id')),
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
            name: NameNode(value: 'title'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'images'),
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
                name: NameNode(value: 'nodes'),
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
                    name: NameNode(value: 'url'),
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
            name: NameNode(value: 'variants'),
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
                name: NameNode(value: 'nodes'),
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
                    name: NameNode(value: 'price'),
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
            name: NameNode(value: 'descriptionHtml'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'priceRangeV2'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(selections: [
              FieldNode(
                name: NameNode(value: 'maxVariantPrice'),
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
                name: NameNode(value: 'minVariantPrice'),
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
Query$product _parserFn$Query$product(Map<String, dynamic> data) =>
    Query$product.fromJson(data);
typedef OnQueryComplete$Query$product = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$product?,
);

class Options$Query$product extends graphql.QueryOptions<Query$product> {
  Options$Query$product({
    String? operationName,
    required Variables$Query$product variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$product? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$product? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
          variables: variables.toJson(),
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          pollInterval: pollInterval,
          context: context,
          onComplete: onComplete == null
              ? null
              : (data) => onComplete(
                    data,
                    data == null ? null : _parserFn$Query$product(data),
                  ),
          onError: onError,
          document: documentNodeQueryproduct,
          parserFn: _parserFn$Query$product,
        );

  final OnQueryComplete$Query$product? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$product
    extends graphql.WatchQueryOptions<Query$product> {
  WatchOptions$Query$product({
    String? operationName,
    required Variables$Query$product variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$product? typedOptimisticResult,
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
          document: documentNodeQueryproduct,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$product,
        );
}

class FetchMoreOptions$Query$product extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$product({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$product variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQueryproduct,
        );
}

extension ClientExtension$Query$product on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$product>> query$product(
          Options$Query$product options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$product> watchQuery$product(
          WatchOptions$Query$product options) =>
      this.watchQuery(options);

  void writeQuery$product({
    required Query$product data,
    required Variables$Query$product variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryproduct),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$product? readQuery$product({
    required Variables$Query$product variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryproduct),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$product.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$product> useQuery$product(
        Options$Query$product options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$product> useWatchQuery$product(
        WatchOptions$Query$product options) =>
    graphql_flutter.useWatchQuery(options);

class Query$product$Widget extends graphql_flutter.Query<Query$product> {
  Query$product$Widget({
    widgets.Key? key,
    required Options$Query$product options,
    required graphql_flutter.QueryBuilder<Query$product> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$product$product {
  Query$product$product({
    required this.id,
    required this.title,
    required this.images,
    required this.variants,
    required this.descriptionHtml,
    required this.priceRangeV2,
    this.$__typename = 'Product',
  });

  factory Query$product$product.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$images = json['images'];
    final l$variants = json['variants'];
    final l$descriptionHtml = json['descriptionHtml'];
    final l$priceRangeV2 = json['priceRangeV2'];
    final l$$__typename = json['__typename'];
    return Query$product$product(
      id: (l$id as String),
      title: (l$title as String),
      images: Query$product$product$images.fromJson(
          (l$images as Map<String, dynamic>)),
      variants: Query$product$product$variants.fromJson(
          (l$variants as Map<String, dynamic>)),
      descriptionHtml: (l$descriptionHtml as String),
      priceRangeV2: Query$product$product$priceRangeV2.fromJson(
          (l$priceRangeV2 as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String title;

  final Query$product$product$images images;

  final Query$product$product$variants variants;

  final String descriptionHtml;

  final Query$product$product$priceRangeV2 priceRangeV2;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$images = images;
    _resultData['images'] = l$images.toJson();
    final l$variants = variants;
    _resultData['variants'] = l$variants.toJson();
    final l$descriptionHtml = descriptionHtml;
    _resultData['descriptionHtml'] = l$descriptionHtml;
    final l$priceRangeV2 = priceRangeV2;
    _resultData['priceRangeV2'] = l$priceRangeV2.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$images = images;
    final l$variants = variants;
    final l$descriptionHtml = descriptionHtml;
    final l$priceRangeV2 = priceRangeV2;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      l$images,
      l$variants,
      l$descriptionHtml,
      l$priceRangeV2,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$images = images;
    final lOther$images = other.images;
    if (l$images != lOther$images) {
      return false;
    }
    final l$variants = variants;
    final lOther$variants = other.variants;
    if (l$variants != lOther$variants) {
      return false;
    }
    final l$descriptionHtml = descriptionHtml;
    final lOther$descriptionHtml = other.descriptionHtml;
    if (l$descriptionHtml != lOther$descriptionHtml) {
      return false;
    }
    final l$priceRangeV2 = priceRangeV2;
    final lOther$priceRangeV2 = other.priceRangeV2;
    if (l$priceRangeV2 != lOther$priceRangeV2) {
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

extension UtilityExtension$Query$product$product on Query$product$product {
  CopyWith$Query$product$product<Query$product$product> get copyWith =>
      CopyWith$Query$product$product(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$product$product<TRes> {
  factory CopyWith$Query$product$product(
    Query$product$product instance,
    TRes Function(Query$product$product) then,
  ) = _CopyWithImpl$Query$product$product;

  factory CopyWith$Query$product$product.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product;

  TRes call({
    String? id,
    String? title,
    Query$product$product$images? images,
    Query$product$product$variants? variants,
    String? descriptionHtml,
    Query$product$product$priceRangeV2? priceRangeV2,
    String? $__typename,
  });
  CopyWith$Query$product$product$images<TRes> get images;
  CopyWith$Query$product$product$variants<TRes> get variants;
  CopyWith$Query$product$product$priceRangeV2<TRes> get priceRangeV2;
}

class _CopyWithImpl$Query$product$product<TRes>
    implements CopyWith$Query$product$product<TRes> {
  _CopyWithImpl$Query$product$product(
    this._instance,
    this._then,
  );

  final Query$product$product _instance;

  final TRes Function(Query$product$product) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? images = _undefined,
    Object? variants = _undefined,
    Object? descriptionHtml = _undefined,
    Object? priceRangeV2 = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        images: images == _undefined || images == null
            ? _instance.images
            : (images as Query$product$product$images),
        variants: variants == _undefined || variants == null
            ? _instance.variants
            : (variants as Query$product$product$variants),
        descriptionHtml:
            descriptionHtml == _undefined || descriptionHtml == null
                ? _instance.descriptionHtml
                : (descriptionHtml as String),
        priceRangeV2: priceRangeV2 == _undefined || priceRangeV2 == null
            ? _instance.priceRangeV2
            : (priceRangeV2 as Query$product$product$priceRangeV2),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$product$product$images<TRes> get images {
    final local$images = _instance.images;
    return CopyWith$Query$product$product$images(
        local$images, (e) => call(images: e));
  }

  CopyWith$Query$product$product$variants<TRes> get variants {
    final local$variants = _instance.variants;
    return CopyWith$Query$product$product$variants(
        local$variants, (e) => call(variants: e));
  }

  CopyWith$Query$product$product$priceRangeV2<TRes> get priceRangeV2 {
    final local$priceRangeV2 = _instance.priceRangeV2;
    return CopyWith$Query$product$product$priceRangeV2(
        local$priceRangeV2, (e) => call(priceRangeV2: e));
  }
}

class _CopyWithStubImpl$Query$product$product<TRes>
    implements CopyWith$Query$product$product<TRes> {
  _CopyWithStubImpl$Query$product$product(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    Query$product$product$images? images,
    Query$product$product$variants? variants,
    String? descriptionHtml,
    Query$product$product$priceRangeV2? priceRangeV2,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$product$product$images<TRes> get images =>
      CopyWith$Query$product$product$images.stub(_res);

  CopyWith$Query$product$product$variants<TRes> get variants =>
      CopyWith$Query$product$product$variants.stub(_res);

  CopyWith$Query$product$product$priceRangeV2<TRes> get priceRangeV2 =>
      CopyWith$Query$product$product$priceRangeV2.stub(_res);
}

class Query$product$product$images {
  Query$product$product$images({
    required this.nodes,
    this.$__typename = 'ImageConnection',
  });

  factory Query$product$product$images.fromJson(Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$product$product$images(
      nodes: (l$nodes as List<dynamic>)
          .map((e) => Query$product$product$images$nodes.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$product$product$images$nodes> nodes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$nodes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product$images) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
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

extension UtilityExtension$Query$product$product$images
    on Query$product$product$images {
  CopyWith$Query$product$product$images<Query$product$product$images>
      get copyWith => CopyWith$Query$product$product$images(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$images<TRes> {
  factory CopyWith$Query$product$product$images(
    Query$product$product$images instance,
    TRes Function(Query$product$product$images) then,
  ) = _CopyWithImpl$Query$product$product$images;

  factory CopyWith$Query$product$product$images.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product$images;

  TRes call({
    List<Query$product$product$images$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$product$product$images$nodes> Function(
              Iterable<
                  CopyWith$Query$product$product$images$nodes<
                      Query$product$product$images$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$product$product$images<TRes>
    implements CopyWith$Query$product$product$images<TRes> {
  _CopyWithImpl$Query$product$product$images(
    this._instance,
    this._then,
  );

  final Query$product$product$images _instance;

  final TRes Function(Query$product$product$images) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$images(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<Query$product$product$images$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$product$product$images$nodes> Function(
                  Iterable<
                      CopyWith$Query$product$product$images$nodes<
                          Query$product$product$images$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes
              .map((e) => CopyWith$Query$product$product$images$nodes(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$product$product$images<TRes>
    implements CopyWith$Query$product$product$images<TRes> {
  _CopyWithStubImpl$Query$product$product$images(this._res);

  TRes _res;

  call({
    List<Query$product$product$images$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$product$product$images$nodes {
  Query$product$product$images$nodes({
    this.id,
    required this.url,
    this.$__typename = 'Image',
  });

  factory Query$product$product$images$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$product$product$images$nodes(
      id: (l$id as String?),
      url: (l$url as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$url = url;
    _resultData['url'] = l$url;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$url,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product$images$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$product$product$images$nodes
    on Query$product$product$images$nodes {
  CopyWith$Query$product$product$images$nodes<
          Query$product$product$images$nodes>
      get copyWith => CopyWith$Query$product$product$images$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$images$nodes<TRes> {
  factory CopyWith$Query$product$product$images$nodes(
    Query$product$product$images$nodes instance,
    TRes Function(Query$product$product$images$nodes) then,
  ) = _CopyWithImpl$Query$product$product$images$nodes;

  factory CopyWith$Query$product$product$images$nodes.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product$images$nodes;

  TRes call({
    String? id,
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$product$product$images$nodes<TRes>
    implements CopyWith$Query$product$product$images$nodes<TRes> {
  _CopyWithImpl$Query$product$product$images$nodes(
    this._instance,
    this._then,
  );

  final Query$product$product$images$nodes _instance;

  final TRes Function(Query$product$product$images$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$images$nodes(
        id: id == _undefined ? _instance.id : (id as String?),
        url: url == _undefined || url == null ? _instance.url : (url as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$product$product$images$nodes<TRes>
    implements CopyWith$Query$product$product$images$nodes<TRes> {
  _CopyWithStubImpl$Query$product$product$images$nodes(this._res);

  TRes _res;

  call({
    String? id,
    String? url,
    String? $__typename,
  }) =>
      _res;
}

class Query$product$product$variants {
  Query$product$product$variants({
    required this.nodes,
    this.$__typename = 'ProductVariantConnection',
  });

  factory Query$product$product$variants.fromJson(Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$product$product$variants(
      nodes: (l$nodes as List<dynamic>)
          .map((e) => Query$product$product$variants$nodes.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$product$product$variants$nodes> nodes;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$nodes = nodes;
    _resultData['nodes'] = l$nodes.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$nodes = nodes;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$nodes.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product$variants) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$nodes = nodes;
    final lOther$nodes = other.nodes;
    if (l$nodes.length != lOther$nodes.length) {
      return false;
    }
    for (int i = 0; i < l$nodes.length; i++) {
      final l$nodes$entry = l$nodes[i];
      final lOther$nodes$entry = lOther$nodes[i];
      if (l$nodes$entry != lOther$nodes$entry) {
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

extension UtilityExtension$Query$product$product$variants
    on Query$product$product$variants {
  CopyWith$Query$product$product$variants<Query$product$product$variants>
      get copyWith => CopyWith$Query$product$product$variants(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$variants<TRes> {
  factory CopyWith$Query$product$product$variants(
    Query$product$product$variants instance,
    TRes Function(Query$product$product$variants) then,
  ) = _CopyWithImpl$Query$product$product$variants;

  factory CopyWith$Query$product$product$variants.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product$variants;

  TRes call({
    List<Query$product$product$variants$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$product$product$variants$nodes> Function(
              Iterable<
                  CopyWith$Query$product$product$variants$nodes<
                      Query$product$product$variants$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$product$product$variants<TRes>
    implements CopyWith$Query$product$product$variants<TRes> {
  _CopyWithImpl$Query$product$product$variants(
    this._instance,
    this._then,
  );

  final Query$product$product$variants _instance;

  final TRes Function(Query$product$product$variants) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$variants(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<Query$product$product$variants$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$product$product$variants$nodes> Function(
                  Iterable<
                      CopyWith$Query$product$product$variants$nodes<
                          Query$product$product$variants$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes
              .map((e) => CopyWith$Query$product$product$variants$nodes(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$product$product$variants<TRes>
    implements CopyWith$Query$product$product$variants<TRes> {
  _CopyWithStubImpl$Query$product$product$variants(this._res);

  TRes _res;

  call({
    List<Query$product$product$variants$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$product$product$variants$nodes {
  Query$product$product$variants$nodes({
    required this.id,
    required this.price,
    this.$__typename = 'ProductVariant',
  });

  factory Query$product$product$variants$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$price = json['price'];
    final l$$__typename = json['__typename'];
    return Query$product$product$variants$nodes(
      id: (l$id as String),
      price: (l$price as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String price;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$price = price;
    _resultData['price'] = l$price;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$price = price;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$price,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product$variants$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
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

extension UtilityExtension$Query$product$product$variants$nodes
    on Query$product$product$variants$nodes {
  CopyWith$Query$product$product$variants$nodes<
          Query$product$product$variants$nodes>
      get copyWith => CopyWith$Query$product$product$variants$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$variants$nodes<TRes> {
  factory CopyWith$Query$product$product$variants$nodes(
    Query$product$product$variants$nodes instance,
    TRes Function(Query$product$product$variants$nodes) then,
  ) = _CopyWithImpl$Query$product$product$variants$nodes;

  factory CopyWith$Query$product$product$variants$nodes.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product$variants$nodes;

  TRes call({
    String? id,
    String? price,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$product$product$variants$nodes<TRes>
    implements CopyWith$Query$product$product$variants$nodes<TRes> {
  _CopyWithImpl$Query$product$product$variants$nodes(
    this._instance,
    this._then,
  );

  final Query$product$product$variants$nodes _instance;

  final TRes Function(Query$product$product$variants$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? price = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$variants$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        price: price == _undefined || price == null
            ? _instance.price
            : (price as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$product$product$variants$nodes<TRes>
    implements CopyWith$Query$product$product$variants$nodes<TRes> {
  _CopyWithStubImpl$Query$product$product$variants$nodes(this._res);

  TRes _res;

  call({
    String? id,
    String? price,
    String? $__typename,
  }) =>
      _res;
}

class Query$product$product$priceRangeV2 {
  Query$product$product$priceRangeV2({
    required this.maxVariantPrice,
    required this.minVariantPrice,
    this.$__typename = 'ProductPriceRangeV2',
  });

  factory Query$product$product$priceRangeV2.fromJson(
      Map<String, dynamic> json) {
    final l$maxVariantPrice = json['maxVariantPrice'];
    final l$minVariantPrice = json['minVariantPrice'];
    final l$$__typename = json['__typename'];
    return Query$product$product$priceRangeV2(
      maxVariantPrice:
          Query$product$product$priceRangeV2$maxVariantPrice.fromJson(
              (l$maxVariantPrice as Map<String, dynamic>)),
      minVariantPrice:
          Query$product$product$priceRangeV2$minVariantPrice.fromJson(
              (l$minVariantPrice as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$product$product$priceRangeV2$maxVariantPrice maxVariantPrice;

  final Query$product$product$priceRangeV2$minVariantPrice minVariantPrice;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$maxVariantPrice = maxVariantPrice;
    _resultData['maxVariantPrice'] = l$maxVariantPrice.toJson();
    final l$minVariantPrice = minVariantPrice;
    _resultData['minVariantPrice'] = l$minVariantPrice.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$maxVariantPrice = maxVariantPrice;
    final l$minVariantPrice = minVariantPrice;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$maxVariantPrice,
      l$minVariantPrice,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$product$product$priceRangeV2) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$maxVariantPrice = maxVariantPrice;
    final lOther$maxVariantPrice = other.maxVariantPrice;
    if (l$maxVariantPrice != lOther$maxVariantPrice) {
      return false;
    }
    final l$minVariantPrice = minVariantPrice;
    final lOther$minVariantPrice = other.minVariantPrice;
    if (l$minVariantPrice != lOther$minVariantPrice) {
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

extension UtilityExtension$Query$product$product$priceRangeV2
    on Query$product$product$priceRangeV2 {
  CopyWith$Query$product$product$priceRangeV2<
          Query$product$product$priceRangeV2>
      get copyWith => CopyWith$Query$product$product$priceRangeV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$priceRangeV2<TRes> {
  factory CopyWith$Query$product$product$priceRangeV2(
    Query$product$product$priceRangeV2 instance,
    TRes Function(Query$product$product$priceRangeV2) then,
  ) = _CopyWithImpl$Query$product$product$priceRangeV2;

  factory CopyWith$Query$product$product$priceRangeV2.stub(TRes res) =
      _CopyWithStubImpl$Query$product$product$priceRangeV2;

  TRes call({
    Query$product$product$priceRangeV2$maxVariantPrice? maxVariantPrice,
    Query$product$product$priceRangeV2$minVariantPrice? minVariantPrice,
    String? $__typename,
  });
  CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<TRes>
      get maxVariantPrice;
  CopyWith$Query$product$product$priceRangeV2$minVariantPrice<TRes>
      get minVariantPrice;
}

class _CopyWithImpl$Query$product$product$priceRangeV2<TRes>
    implements CopyWith$Query$product$product$priceRangeV2<TRes> {
  _CopyWithImpl$Query$product$product$priceRangeV2(
    this._instance,
    this._then,
  );

  final Query$product$product$priceRangeV2 _instance;

  final TRes Function(Query$product$product$priceRangeV2) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? maxVariantPrice = _undefined,
    Object? minVariantPrice = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$priceRangeV2(
        maxVariantPrice:
            maxVariantPrice == _undefined || maxVariantPrice == null
                ? _instance.maxVariantPrice
                : (maxVariantPrice
                    as Query$product$product$priceRangeV2$maxVariantPrice),
        minVariantPrice:
            minVariantPrice == _undefined || minVariantPrice == null
                ? _instance.minVariantPrice
                : (minVariantPrice
                    as Query$product$product$priceRangeV2$minVariantPrice),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<TRes>
      get maxVariantPrice {
    final local$maxVariantPrice = _instance.maxVariantPrice;
    return CopyWith$Query$product$product$priceRangeV2$maxVariantPrice(
        local$maxVariantPrice, (e) => call(maxVariantPrice: e));
  }

  CopyWith$Query$product$product$priceRangeV2$minVariantPrice<TRes>
      get minVariantPrice {
    final local$minVariantPrice = _instance.minVariantPrice;
    return CopyWith$Query$product$product$priceRangeV2$minVariantPrice(
        local$minVariantPrice, (e) => call(minVariantPrice: e));
  }
}

class _CopyWithStubImpl$Query$product$product$priceRangeV2<TRes>
    implements CopyWith$Query$product$product$priceRangeV2<TRes> {
  _CopyWithStubImpl$Query$product$product$priceRangeV2(this._res);

  TRes _res;

  call({
    Query$product$product$priceRangeV2$maxVariantPrice? maxVariantPrice,
    Query$product$product$priceRangeV2$minVariantPrice? minVariantPrice,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<TRes>
      get maxVariantPrice =>
          CopyWith$Query$product$product$priceRangeV2$maxVariantPrice.stub(
              _res);

  CopyWith$Query$product$product$priceRangeV2$minVariantPrice<TRes>
      get minVariantPrice =>
          CopyWith$Query$product$product$priceRangeV2$minVariantPrice.stub(
              _res);
}

class Query$product$product$priceRangeV2$maxVariantPrice {
  Query$product$product$priceRangeV2$maxVariantPrice({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$product$product$priceRangeV2$maxVariantPrice.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$product$product$priceRangeV2$maxVariantPrice(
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
    if (!(other is Query$product$product$priceRangeV2$maxVariantPrice) ||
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

extension UtilityExtension$Query$product$product$priceRangeV2$maxVariantPrice
    on Query$product$product$priceRangeV2$maxVariantPrice {
  CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<
          Query$product$product$priceRangeV2$maxVariantPrice>
      get copyWith =>
          CopyWith$Query$product$product$priceRangeV2$maxVariantPrice(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<
    TRes> {
  factory CopyWith$Query$product$product$priceRangeV2$maxVariantPrice(
    Query$product$product$priceRangeV2$maxVariantPrice instance,
    TRes Function(Query$product$product$priceRangeV2$maxVariantPrice) then,
  ) = _CopyWithImpl$Query$product$product$priceRangeV2$maxVariantPrice;

  factory CopyWith$Query$product$product$priceRangeV2$maxVariantPrice.stub(
          TRes res) =
      _CopyWithStubImpl$Query$product$product$priceRangeV2$maxVariantPrice;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$product$product$priceRangeV2$maxVariantPrice<TRes>
    implements
        CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<TRes> {
  _CopyWithImpl$Query$product$product$priceRangeV2$maxVariantPrice(
    this._instance,
    this._then,
  );

  final Query$product$product$priceRangeV2$maxVariantPrice _instance;

  final TRes Function(Query$product$product$priceRangeV2$maxVariantPrice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$priceRangeV2$maxVariantPrice(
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

class _CopyWithStubImpl$Query$product$product$priceRangeV2$maxVariantPrice<TRes>
    implements
        CopyWith$Query$product$product$priceRangeV2$maxVariantPrice<TRes> {
  _CopyWithStubImpl$Query$product$product$priceRangeV2$maxVariantPrice(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$product$product$priceRangeV2$minVariantPrice {
  Query$product$product$priceRangeV2$minVariantPrice({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$product$product$priceRangeV2$minVariantPrice.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$product$product$priceRangeV2$minVariantPrice(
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
    if (!(other is Query$product$product$priceRangeV2$minVariantPrice) ||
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

extension UtilityExtension$Query$product$product$priceRangeV2$minVariantPrice
    on Query$product$product$priceRangeV2$minVariantPrice {
  CopyWith$Query$product$product$priceRangeV2$minVariantPrice<
          Query$product$product$priceRangeV2$minVariantPrice>
      get copyWith =>
          CopyWith$Query$product$product$priceRangeV2$minVariantPrice(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$product$product$priceRangeV2$minVariantPrice<
    TRes> {
  factory CopyWith$Query$product$product$priceRangeV2$minVariantPrice(
    Query$product$product$priceRangeV2$minVariantPrice instance,
    TRes Function(Query$product$product$priceRangeV2$minVariantPrice) then,
  ) = _CopyWithImpl$Query$product$product$priceRangeV2$minVariantPrice;

  factory CopyWith$Query$product$product$priceRangeV2$minVariantPrice.stub(
          TRes res) =
      _CopyWithStubImpl$Query$product$product$priceRangeV2$minVariantPrice;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$product$product$priceRangeV2$minVariantPrice<TRes>
    implements
        CopyWith$Query$product$product$priceRangeV2$minVariantPrice<TRes> {
  _CopyWithImpl$Query$product$product$priceRangeV2$minVariantPrice(
    this._instance,
    this._then,
  );

  final Query$product$product$priceRangeV2$minVariantPrice _instance;

  final TRes Function(Query$product$product$priceRangeV2$minVariantPrice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$product$product$priceRangeV2$minVariantPrice(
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

class _CopyWithStubImpl$Query$product$product$priceRangeV2$minVariantPrice<TRes>
    implements
        CopyWith$Query$product$product$priceRangeV2$minVariantPrice<TRes> {
  _CopyWithStubImpl$Query$product$product$priceRangeV2$minVariantPrice(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}
