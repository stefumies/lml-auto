import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$collection {
  factory Variables$Query$collection({required String id}) =>
      Variables$Query$collection._({
        r'id': id,
      });

  Variables$Query$collection._(this._$data);

  factory Variables$Query$collection.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    return Variables$Query$collection._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    return result$data;
  }

  CopyWith$Variables$Query$collection<Variables$Query$collection>
      get copyWith => CopyWith$Variables$Query$collection(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Variables$Query$collection) ||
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

abstract class CopyWith$Variables$Query$collection<TRes> {
  factory CopyWith$Variables$Query$collection(
    Variables$Query$collection instance,
    TRes Function(Variables$Query$collection) then,
  ) = _CopyWithImpl$Variables$Query$collection;

  factory CopyWith$Variables$Query$collection.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$collection;

  TRes call({String? id});
}

class _CopyWithImpl$Variables$Query$collection<TRes>
    implements CopyWith$Variables$Query$collection<TRes> {
  _CopyWithImpl$Variables$Query$collection(
    this._instance,
    this._then,
  );

  final Variables$Query$collection _instance;

  final TRes Function(Variables$Query$collection) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined}) => _then(Variables$Query$collection._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
      }));
}

class _CopyWithStubImpl$Variables$Query$collection<TRes>
    implements CopyWith$Variables$Query$collection<TRes> {
  _CopyWithStubImpl$Variables$Query$collection(this._res);

  TRes _res;

  call({String? id}) => _res;
}

class Query$collection {
  Query$collection({
    this.collection,
    this.$__typename = 'QueryRoot',
  });

  factory Query$collection.fromJson(Map<String, dynamic> json) {
    final l$collection = json['collection'];
    final l$$__typename = json['__typename'];
    return Query$collection(
      collection: l$collection == null
          ? null
          : Query$collection$collection.fromJson(
              (l$collection as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$collection$collection? collection;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$collection = collection;
    _resultData['collection'] = l$collection?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$collection = collection;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$collection,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$collection) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$collection = collection;
    final lOther$collection = other.collection;
    if (l$collection != lOther$collection) {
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

extension UtilityExtension$Query$collection on Query$collection {
  CopyWith$Query$collection<Query$collection> get copyWith =>
      CopyWith$Query$collection(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$collection<TRes> {
  factory CopyWith$Query$collection(
    Query$collection instance,
    TRes Function(Query$collection) then,
  ) = _CopyWithImpl$Query$collection;

  factory CopyWith$Query$collection.stub(TRes res) =
      _CopyWithStubImpl$Query$collection;

  TRes call({
    Query$collection$collection? collection,
    String? $__typename,
  });
  CopyWith$Query$collection$collection<TRes> get collection;
}

class _CopyWithImpl$Query$collection<TRes>
    implements CopyWith$Query$collection<TRes> {
  _CopyWithImpl$Query$collection(
    this._instance,
    this._then,
  );

  final Query$collection _instance;

  final TRes Function(Query$collection) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? collection = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection(
        collection: collection == _undefined
            ? _instance.collection
            : (collection as Query$collection$collection?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$collection$collection<TRes> get collection {
    final local$collection = _instance.collection;
    return local$collection == null
        ? CopyWith$Query$collection$collection.stub(_then(_instance))
        : CopyWith$Query$collection$collection(
            local$collection, (e) => call(collection: e));
  }
}

class _CopyWithStubImpl$Query$collection<TRes>
    implements CopyWith$Query$collection<TRes> {
  _CopyWithStubImpl$Query$collection(this._res);

  TRes _res;

  call({
    Query$collection$collection? collection,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$collection$collection<TRes> get collection =>
      CopyWith$Query$collection$collection.stub(_res);
}

const documentNodeQuerycollection = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'collection'),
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
        name: NameNode(value: 'collection'),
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
            name: NameNode(value: 'products'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'first'),
                value: IntValueNode(value: '20'),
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
                    name: NameNode(value: 'title'),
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
                    name: NameNode(value: 'featuredImage'),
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
        name: NameNode(value: '__typename'),
        alias: null,
        arguments: [],
        directives: [],
        selectionSet: null,
      ),
    ]),
  ),
]);
Query$collection _parserFn$Query$collection(Map<String, dynamic> data) =>
    Query$collection.fromJson(data);
typedef OnQueryComplete$Query$collection = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$collection?,
);

class Options$Query$collection extends graphql.QueryOptions<Query$collection> {
  Options$Query$collection({
    String? operationName,
    required Variables$Query$collection variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$collection? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$collection? onComplete,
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
                    data == null ? null : _parserFn$Query$collection(data),
                  ),
          onError: onError,
          document: documentNodeQuerycollection,
          parserFn: _parserFn$Query$collection,
        );

  final OnQueryComplete$Query$collection? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$collection
    extends graphql.WatchQueryOptions<Query$collection> {
  WatchOptions$Query$collection({
    String? operationName,
    required Variables$Query$collection variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$collection? typedOptimisticResult,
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
          document: documentNodeQuerycollection,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$collection,
        );
}

class FetchMoreOptions$Query$collection extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$collection({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$collection variables,
  }) : super(
          updateQuery: updateQuery,
          variables: variables.toJson(),
          document: documentNodeQuerycollection,
        );
}

extension ClientExtension$Query$collection on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$collection>> query$collection(
          Options$Query$collection options) async =>
      await this.query(options);

  graphql.ObservableQuery<Query$collection> watchQuery$collection(
          WatchOptions$Query$collection options) =>
      this.watchQuery(options);

  void writeQuery$collection({
    required Query$collection data,
    required Variables$Query$collection variables,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQuerycollection),
          variables: variables.toJson(),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$collection? readQuery$collection({
    required Variables$Query$collection variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQuerycollection),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$collection.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$collection> useQuery$collection(
        Options$Query$collection options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$collection> useWatchQuery$collection(
        WatchOptions$Query$collection options) =>
    graphql_flutter.useWatchQuery(options);

class Query$collection$Widget extends graphql_flutter.Query<Query$collection> {
  Query$collection$Widget({
    widgets.Key? key,
    required Options$Query$collection options,
    required graphql_flutter.QueryBuilder<Query$collection> builder,
  }) : super(
          key: key,
          options: options,
          builder: builder,
        );
}

class Query$collection$collection {
  Query$collection$collection({
    required this.products,
    this.$__typename = 'Collection',
  });

  factory Query$collection$collection.fromJson(Map<String, dynamic> json) {
    final l$products = json['products'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection(
      products: Query$collection$collection$products.fromJson(
          (l$products as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$collection$collection$products products;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$products = products;
    _resultData['products'] = l$products.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$products = products;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$products,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$collection$collection) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$products = products;
    final lOther$products = other.products;
    if (l$products != lOther$products) {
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

extension UtilityExtension$Query$collection$collection
    on Query$collection$collection {
  CopyWith$Query$collection$collection<Query$collection$collection>
      get copyWith => CopyWith$Query$collection$collection(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection<TRes> {
  factory CopyWith$Query$collection$collection(
    Query$collection$collection instance,
    TRes Function(Query$collection$collection) then,
  ) = _CopyWithImpl$Query$collection$collection;

  factory CopyWith$Query$collection$collection.stub(TRes res) =
      _CopyWithStubImpl$Query$collection$collection;

  TRes call({
    Query$collection$collection$products? products,
    String? $__typename,
  });
  CopyWith$Query$collection$collection$products<TRes> get products;
}

class _CopyWithImpl$Query$collection$collection<TRes>
    implements CopyWith$Query$collection$collection<TRes> {
  _CopyWithImpl$Query$collection$collection(
    this._instance,
    this._then,
  );

  final Query$collection$collection _instance;

  final TRes Function(Query$collection$collection) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? products = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection$collection(
        products: products == _undefined || products == null
            ? _instance.products
            : (products as Query$collection$collection$products),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$collection$collection$products<TRes> get products {
    final local$products = _instance.products;
    return CopyWith$Query$collection$collection$products(
        local$products, (e) => call(products: e));
  }
}

class _CopyWithStubImpl$Query$collection$collection<TRes>
    implements CopyWith$Query$collection$collection<TRes> {
  _CopyWithStubImpl$Query$collection$collection(this._res);

  TRes _res;

  call({
    Query$collection$collection$products? products,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$collection$collection$products<TRes> get products =>
      CopyWith$Query$collection$collection$products.stub(_res);
}

class Query$collection$collection$products {
  Query$collection$collection$products({
    required this.nodes,
    this.$__typename = 'ProductConnection',
  });

  factory Query$collection$collection$products.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection$products(
      nodes: (l$nodes as List<dynamic>)
          .map((e) => Query$collection$collection$products$nodes.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$collection$collection$products$nodes> nodes;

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
    if (!(other is Query$collection$collection$products) ||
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

extension UtilityExtension$Query$collection$collection$products
    on Query$collection$collection$products {
  CopyWith$Query$collection$collection$products<
          Query$collection$collection$products>
      get copyWith => CopyWith$Query$collection$collection$products(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection$products<TRes> {
  factory CopyWith$Query$collection$collection$products(
    Query$collection$collection$products instance,
    TRes Function(Query$collection$collection$products) then,
  ) = _CopyWithImpl$Query$collection$collection$products;

  factory CopyWith$Query$collection$collection$products.stub(TRes res) =
      _CopyWithStubImpl$Query$collection$collection$products;

  TRes call({
    List<Query$collection$collection$products$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$collection$collection$products$nodes> Function(
              Iterable<
                  CopyWith$Query$collection$collection$products$nodes<
                      Query$collection$collection$products$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$collection$collection$products<TRes>
    implements CopyWith$Query$collection$collection$products<TRes> {
  _CopyWithImpl$Query$collection$collection$products(
    this._instance,
    this._then,
  );

  final Query$collection$collection$products _instance;

  final TRes Function(Query$collection$collection$products) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection$collection$products(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<Query$collection$collection$products$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$collection$collection$products$nodes> Function(
                  Iterable<
                      CopyWith$Query$collection$collection$products$nodes<
                          Query$collection$collection$products$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes
              .map((e) => CopyWith$Query$collection$collection$products$nodes(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$collection$collection$products<TRes>
    implements CopyWith$Query$collection$collection$products<TRes> {
  _CopyWithStubImpl$Query$collection$collection$products(this._res);

  TRes _res;

  call({
    List<Query$collection$collection$products$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$collection$collection$products$nodes {
  Query$collection$collection$products$nodes({
    required this.id,
    required this.title,
    required this.priceRangeV2,
    this.featuredImage,
    this.$__typename = 'Product',
  });

  factory Query$collection$collection$products$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$title = json['title'];
    final l$priceRangeV2 = json['priceRangeV2'];
    final l$featuredImage = json['featuredImage'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection$products$nodes(
      id: (l$id as String),
      title: (l$title as String),
      priceRangeV2:
          Query$collection$collection$products$nodes$priceRangeV2.fromJson(
              (l$priceRangeV2 as Map<String, dynamic>)),
      featuredImage: l$featuredImage == null
          ? null
          : Query$collection$collection$products$nodes$featuredImage.fromJson(
              (l$featuredImage as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String title;

  final Query$collection$collection$products$nodes$priceRangeV2 priceRangeV2;

  final Query$collection$collection$products$nodes$featuredImage? featuredImage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$priceRangeV2 = priceRangeV2;
    _resultData['priceRangeV2'] = l$priceRangeV2.toJson();
    final l$featuredImage = featuredImage;
    _resultData['featuredImage'] = l$featuredImage?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$title = title;
    final l$priceRangeV2 = priceRangeV2;
    final l$featuredImage = featuredImage;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$title,
      l$priceRangeV2,
      l$featuredImage,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$collection$collection$products$nodes) ||
        runtimeType != other.runtimeType) {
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
    final l$priceRangeV2 = priceRangeV2;
    final lOther$priceRangeV2 = other.priceRangeV2;
    if (l$priceRangeV2 != lOther$priceRangeV2) {
      return false;
    }
    final l$featuredImage = featuredImage;
    final lOther$featuredImage = other.featuredImage;
    if (l$featuredImage != lOther$featuredImage) {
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

extension UtilityExtension$Query$collection$collection$products$nodes
    on Query$collection$collection$products$nodes {
  CopyWith$Query$collection$collection$products$nodes<
          Query$collection$collection$products$nodes>
      get copyWith => CopyWith$Query$collection$collection$products$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection$products$nodes<TRes> {
  factory CopyWith$Query$collection$collection$products$nodes(
    Query$collection$collection$products$nodes instance,
    TRes Function(Query$collection$collection$products$nodes) then,
  ) = _CopyWithImpl$Query$collection$collection$products$nodes;

  factory CopyWith$Query$collection$collection$products$nodes.stub(TRes res) =
      _CopyWithStubImpl$Query$collection$collection$products$nodes;

  TRes call({
    String? id,
    String? title,
    Query$collection$collection$products$nodes$priceRangeV2? priceRangeV2,
    Query$collection$collection$products$nodes$featuredImage? featuredImage,
    String? $__typename,
  });
  CopyWith$Query$collection$collection$products$nodes$priceRangeV2<TRes>
      get priceRangeV2;
  CopyWith$Query$collection$collection$products$nodes$featuredImage<TRes>
      get featuredImage;
}

class _CopyWithImpl$Query$collection$collection$products$nodes<TRes>
    implements CopyWith$Query$collection$collection$products$nodes<TRes> {
  _CopyWithImpl$Query$collection$collection$products$nodes(
    this._instance,
    this._then,
  );

  final Query$collection$collection$products$nodes _instance;

  final TRes Function(Query$collection$collection$products$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? title = _undefined,
    Object? priceRangeV2 = _undefined,
    Object? featuredImage = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection$collection$products$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        title: title == _undefined || title == null
            ? _instance.title
            : (title as String),
        priceRangeV2: priceRangeV2 == _undefined || priceRangeV2 == null
            ? _instance.priceRangeV2
            : (priceRangeV2
                as Query$collection$collection$products$nodes$priceRangeV2),
        featuredImage: featuredImage == _undefined
            ? _instance.featuredImage
            : (featuredImage
                as Query$collection$collection$products$nodes$featuredImage?),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$collection$collection$products$nodes$priceRangeV2<TRes>
      get priceRangeV2 {
    final local$priceRangeV2 = _instance.priceRangeV2;
    return CopyWith$Query$collection$collection$products$nodes$priceRangeV2(
        local$priceRangeV2, (e) => call(priceRangeV2: e));
  }

  CopyWith$Query$collection$collection$products$nodes$featuredImage<TRes>
      get featuredImage {
    final local$featuredImage = _instance.featuredImage;
    return local$featuredImage == null
        ? CopyWith$Query$collection$collection$products$nodes$featuredImage
            .stub(_then(_instance))
        : CopyWith$Query$collection$collection$products$nodes$featuredImage(
            local$featuredImage, (e) => call(featuredImage: e));
  }
}

class _CopyWithStubImpl$Query$collection$collection$products$nodes<TRes>
    implements CopyWith$Query$collection$collection$products$nodes<TRes> {
  _CopyWithStubImpl$Query$collection$collection$products$nodes(this._res);

  TRes _res;

  call({
    String? id,
    String? title,
    Query$collection$collection$products$nodes$priceRangeV2? priceRangeV2,
    Query$collection$collection$products$nodes$featuredImage? featuredImage,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$collection$collection$products$nodes$priceRangeV2<TRes>
      get priceRangeV2 =>
          CopyWith$Query$collection$collection$products$nodes$priceRangeV2.stub(
              _res);

  CopyWith$Query$collection$collection$products$nodes$featuredImage<TRes>
      get featuredImage =>
          CopyWith$Query$collection$collection$products$nodes$featuredImage
              .stub(_res);
}

class Query$collection$collection$products$nodes$priceRangeV2 {
  Query$collection$collection$products$nodes$priceRangeV2({
    required this.minVariantPrice,
    this.$__typename = 'ProductPriceRangeV2',
  });

  factory Query$collection$collection$products$nodes$priceRangeV2.fromJson(
      Map<String, dynamic> json) {
    final l$minVariantPrice = json['minVariantPrice'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection$products$nodes$priceRangeV2(
      minVariantPrice:
          Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
              .fromJson((l$minVariantPrice as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
      minVariantPrice;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$minVariantPrice = minVariantPrice;
    _resultData['minVariantPrice'] = l$minVariantPrice.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$minVariantPrice = minVariantPrice;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$minVariantPrice,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$collection$collection$products$nodes$priceRangeV2) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$collection$collection$products$nodes$priceRangeV2
    on Query$collection$collection$products$nodes$priceRangeV2 {
  CopyWith$Query$collection$collection$products$nodes$priceRangeV2<
          Query$collection$collection$products$nodes$priceRangeV2>
      get copyWith =>
          CopyWith$Query$collection$collection$products$nodes$priceRangeV2(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection$products$nodes$priceRangeV2<
    TRes> {
  factory CopyWith$Query$collection$collection$products$nodes$priceRangeV2(
    Query$collection$collection$products$nodes$priceRangeV2 instance,
    TRes Function(Query$collection$collection$products$nodes$priceRangeV2) then,
  ) = _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2;

  factory CopyWith$Query$collection$collection$products$nodes$priceRangeV2.stub(
          TRes res) =
      _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2;

  TRes call({
    Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice?
        minVariantPrice,
    String? $__typename,
  });
  CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
      TRes> get minVariantPrice;
}

class _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$priceRangeV2<TRes> {
  _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2(
    this._instance,
    this._then,
  );

  final Query$collection$collection$products$nodes$priceRangeV2 _instance;

  final TRes Function(Query$collection$collection$products$nodes$priceRangeV2)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? minVariantPrice = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection$collection$products$nodes$priceRangeV2(
        minVariantPrice: minVariantPrice == _undefined ||
                minVariantPrice == null
            ? _instance.minVariantPrice
            : (minVariantPrice
                as Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
      TRes> get minVariantPrice {
    final local$minVariantPrice = _instance.minVariantPrice;
    return CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
        local$minVariantPrice, (e) => call(minVariantPrice: e));
  }
}

class _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$priceRangeV2<TRes> {
  _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2(
      this._res);

  TRes _res;

  call({
    Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice?
        minVariantPrice,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
          TRes>
      get minVariantPrice =>
          CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
              .stub(_res);
}

class Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice {
  Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice({
    required this.amount,
    required this.currencyCode,
    this.$__typename = 'MoneyV2',
  });

  factory Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice.fromJson(
      Map<String, dynamic> json) {
    final l$amount = json['amount'];
    final l$currencyCode = json['currencyCode'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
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
            is Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice) ||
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

extension UtilityExtension$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
    on Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice {
  CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
          Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice>
      get copyWith =>
          CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
    TRes> {
  factory CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
    Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
        instance,
    TRes Function(
            Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice)
        then,
  ) = _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice;

  factory CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice.stub(
          TRes res) =
      _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
            TRes> {
  _CopyWithImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
    this._instance,
    this._then,
  );

  final Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice
      _instance;

  final TRes Function(
          Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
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

class _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice<
            TRes> {
  _CopyWithStubImpl$Query$collection$collection$products$nodes$priceRangeV2$minVariantPrice(
      this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
    String? $__typename,
  }) =>
      _res;
}

class Query$collection$collection$products$nodes$featuredImage {
  Query$collection$collection$products$nodes$featuredImage({
    required this.url,
    this.$__typename = 'Image',
  });

  factory Query$collection$collection$products$nodes$featuredImage.fromJson(
      Map<String, dynamic> json) {
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$collection$collection$products$nodes$featuredImage(
      url: (l$url as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$url = url;
    _resultData['url'] = l$url;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$url,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$collection$collection$products$nodes$featuredImage) ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$collection$collection$products$nodes$featuredImage
    on Query$collection$collection$products$nodes$featuredImage {
  CopyWith$Query$collection$collection$products$nodes$featuredImage<
          Query$collection$collection$products$nodes$featuredImage>
      get copyWith =>
          CopyWith$Query$collection$collection$products$nodes$featuredImage(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$collection$collection$products$nodes$featuredImage<
    TRes> {
  factory CopyWith$Query$collection$collection$products$nodes$featuredImage(
    Query$collection$collection$products$nodes$featuredImage instance,
    TRes Function(Query$collection$collection$products$nodes$featuredImage)
        then,
  ) = _CopyWithImpl$Query$collection$collection$products$nodes$featuredImage;

  factory CopyWith$Query$collection$collection$products$nodes$featuredImage.stub(
          TRes res) =
      _CopyWithStubImpl$Query$collection$collection$products$nodes$featuredImage;

  TRes call({
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$collection$collection$products$nodes$featuredImage<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$featuredImage<
            TRes> {
  _CopyWithImpl$Query$collection$collection$products$nodes$featuredImage(
    this._instance,
    this._then,
  );

  final Query$collection$collection$products$nodes$featuredImage _instance;

  final TRes Function(Query$collection$collection$products$nodes$featuredImage)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$collection$collection$products$nodes$featuredImage(
        url: url == _undefined || url == null ? _instance.url : (url as String),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$collection$collection$products$nodes$featuredImage<
        TRes>
    implements
        CopyWith$Query$collection$collection$products$nodes$featuredImage<
            TRes> {
  _CopyWithStubImpl$Query$collection$collection$products$nodes$featuredImage(
      this._res);

  TRes _res;

  call({
    String? url,
    String? $__typename,
  }) =>
      _res;
}
