import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$sellingPlans {
  Query$sellingPlans({
    required this.sellingPlanGroups,
    this.$__typename = 'QueryRoot',
  });

  factory Query$sellingPlans.fromJson(Map<String, dynamic> json) {
    final l$sellingPlanGroups = json['sellingPlanGroups'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans(
      sellingPlanGroups: Query$sellingPlans$sellingPlanGroups.fromJson(
          (l$sellingPlanGroups as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$sellingPlans$sellingPlanGroups sellingPlanGroups;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sellingPlanGroups = sellingPlanGroups;
    _resultData['sellingPlanGroups'] = l$sellingPlanGroups.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sellingPlanGroups = sellingPlanGroups;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$sellingPlanGroups,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$sellingPlans) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$sellingPlanGroups = sellingPlanGroups;
    final lOther$sellingPlanGroups = other.sellingPlanGroups;
    if (l$sellingPlanGroups != lOther$sellingPlanGroups) {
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

extension UtilityExtension$Query$sellingPlans on Query$sellingPlans {
  CopyWith$Query$sellingPlans<Query$sellingPlans> get copyWith =>
      CopyWith$Query$sellingPlans(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$sellingPlans<TRes> {
  factory CopyWith$Query$sellingPlans(
    Query$sellingPlans instance,
    TRes Function(Query$sellingPlans) then,
  ) = _CopyWithImpl$Query$sellingPlans;

  factory CopyWith$Query$sellingPlans.stub(TRes res) =
      _CopyWithStubImpl$Query$sellingPlans;

  TRes call({
    Query$sellingPlans$sellingPlanGroups? sellingPlanGroups,
    String? $__typename,
  });
  CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> get sellingPlanGroups;
}

class _CopyWithImpl$Query$sellingPlans<TRes>
    implements CopyWith$Query$sellingPlans<TRes> {
  _CopyWithImpl$Query$sellingPlans(
    this._instance,
    this._then,
  );

  final Query$sellingPlans _instance;

  final TRes Function(Query$sellingPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sellingPlanGroups = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$sellingPlans(
        sellingPlanGroups:
            sellingPlanGroups == _undefined || sellingPlanGroups == null
                ? _instance.sellingPlanGroups
                : (sellingPlanGroups as Query$sellingPlans$sellingPlanGroups),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> get sellingPlanGroups {
    final local$sellingPlanGroups = _instance.sellingPlanGroups;
    return CopyWith$Query$sellingPlans$sellingPlanGroups(
        local$sellingPlanGroups, (e) => call(sellingPlanGroups: e));
  }
}

class _CopyWithStubImpl$Query$sellingPlans<TRes>
    implements CopyWith$Query$sellingPlans<TRes> {
  _CopyWithStubImpl$Query$sellingPlans(this._res);

  TRes _res;

  call({
    Query$sellingPlans$sellingPlanGroups? sellingPlanGroups,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> get sellingPlanGroups =>
      CopyWith$Query$sellingPlans$sellingPlanGroups.stub(_res);
}

const documentNodeQuerysellingPlans = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'sellingPlans'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'sellingPlanGroups'),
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
                name: NameNode(value: 'name'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'appId'),
                alias: null,
                arguments: [],
                directives: [],
                selectionSet: null,
              ),
              FieldNode(
                name: NameNode(value: 'sellingPlans'),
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
                        name: NameNode(value: 'description'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'name'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'billingPolicy'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          InlineFragmentNode(
                            typeCondition: TypeConditionNode(
                                on: NamedTypeNode(
                              name: NameNode(
                                  value: 'SellingPlanRecurringBillingPolicy'),
                              isNonNull: false,
                            )),
                            directives: [],
                            selectionSet: SelectionSetNode(selections: [
                              FieldNode(
                                name: NameNode(value: 'intervalCount'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              FieldNode(
                                name: NameNode(value: 'interval'),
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
                        name: NameNode(value: 'deliveryPolicy'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(selections: [
                          InlineFragmentNode(
                            typeCondition: TypeConditionNode(
                                on: NamedTypeNode(
                              name: NameNode(
                                  value: 'SellingPlanRecurringDeliveryPolicy'),
                              isNonNull: false,
                            )),
                            directives: [],
                            selectionSet: SelectionSetNode(selections: [
                              FieldNode(
                                name: NameNode(value: 'interval'),
                                alias: null,
                                arguments: [],
                                directives: [],
                                selectionSet: null,
                              ),
                              FieldNode(
                                name: NameNode(value: 'intervalCount'),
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
Query$sellingPlans _parserFn$Query$sellingPlans(Map<String, dynamic> data) =>
    Query$sellingPlans.fromJson(data);
typedef OnQueryComplete$Query$sellingPlans = FutureOr<void> Function(
  Map<String, dynamic>?,
  Query$sellingPlans?,
);

class Options$Query$sellingPlans
    extends graphql.QueryOptions<Query$sellingPlans> {
  Options$Query$sellingPlans({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$sellingPlans? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$sellingPlans? onComplete,
    graphql.OnQueryError? onError,
  })  : onCompleteWithParsed = onComplete,
        super(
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
                    data == null ? null : _parserFn$Query$sellingPlans(data),
                  ),
          onError: onError,
          document: documentNodeQuerysellingPlans,
          parserFn: _parserFn$Query$sellingPlans,
        );

  final OnQueryComplete$Query$sellingPlans? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$sellingPlans
    extends graphql.WatchQueryOptions<Query$sellingPlans> {
  WatchOptions$Query$sellingPlans({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$sellingPlans? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
          operationName: operationName,
          fetchPolicy: fetchPolicy,
          errorPolicy: errorPolicy,
          cacheRereadPolicy: cacheRereadPolicy,
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
          context: context,
          document: documentNodeQuerysellingPlans,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$sellingPlans,
        );
}

class FetchMoreOptions$Query$sellingPlans extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$sellingPlans(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQuerysellingPlans,
        );
}

extension ClientExtension$Query$sellingPlans on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$sellingPlans>> query$sellingPlans(
          [Options$Query$sellingPlans? options]) async =>
      await this.query(options ?? Options$Query$sellingPlans());

  graphql.ObservableQuery<Query$sellingPlans> watchQuery$sellingPlans(
          [WatchOptions$Query$sellingPlans? options]) =>
      this.watchQuery(options ?? WatchOptions$Query$sellingPlans());

  void writeQuery$sellingPlans({
    required Query$sellingPlans data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation:
                graphql.Operation(document: documentNodeQuerysellingPlans)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$sellingPlans? readQuery$sellingPlans({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation:
              graphql.Operation(document: documentNodeQuerysellingPlans)),
      optimistic: optimistic,
    );
    return result == null ? null : Query$sellingPlans.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$sellingPlans> useQuery$sellingPlans(
        [Options$Query$sellingPlans? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$sellingPlans());
graphql.ObservableQuery<Query$sellingPlans> useWatchQuery$sellingPlans(
        [WatchOptions$Query$sellingPlans? options]) =>
    graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$sellingPlans());

class Query$sellingPlans$Widget
    extends graphql_flutter.Query<Query$sellingPlans> {
  Query$sellingPlans$Widget({
    widgets.Key? key,
    Options$Query$sellingPlans? options,
    required graphql_flutter.QueryBuilder<Query$sellingPlans> builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$sellingPlans(),
          builder: builder,
        );
}

class Query$sellingPlans$sellingPlanGroups {
  Query$sellingPlans$sellingPlanGroups({
    required this.nodes,
    this.$__typename = 'SellingPlanGroupConnection',
  });

  factory Query$sellingPlans$sellingPlanGroups.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups(
      nodes: (l$nodes as List<dynamic>)
          .map((e) => Query$sellingPlans$sellingPlanGroups$nodes.fromJson(
              (e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$sellingPlans$sellingPlanGroups$nodes> nodes;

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
    if (!(other is Query$sellingPlans$sellingPlanGroups) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups
    on Query$sellingPlans$sellingPlanGroups {
  CopyWith$Query$sellingPlans$sellingPlanGroups<
          Query$sellingPlans$sellingPlanGroups>
      get copyWith => CopyWith$Query$sellingPlans$sellingPlanGroups(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups(
    Query$sellingPlans$sellingPlanGroups instance,
    TRes Function(Query$sellingPlans$sellingPlanGroups) then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups.stub(TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups;

  TRes call({
    List<Query$sellingPlans$sellingPlanGroups$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$sellingPlans$sellingPlanGroups$nodes> Function(
              Iterable<
                  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<
                      Query$sellingPlans$sellingPlanGroups$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups<TRes>
    implements CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups _instance;

  final TRes Function(Query$sellingPlans$sellingPlanGroups) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$sellingPlans$sellingPlanGroups(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<Query$sellingPlans$sellingPlanGroups$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$sellingPlans$sellingPlanGroups$nodes> Function(
                  Iterable<
                      CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<
                          Query$sellingPlans$sellingPlanGroups$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes
              .map((e) => CopyWith$Query$sellingPlans$sellingPlanGroups$nodes(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups<TRes>
    implements CopyWith$Query$sellingPlans$sellingPlanGroups<TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups(this._res);

  TRes _res;

  call({
    List<Query$sellingPlans$sellingPlanGroups$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes {
  Query$sellingPlans$sellingPlanGroups$nodes({
    required this.id,
    required this.name,
    this.appId,
    required this.sellingPlans,
    this.$__typename = 'SellingPlanGroup',
  });

  factory Query$sellingPlans$sellingPlanGroups$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$appId = json['appId'];
    final l$sellingPlans = json['sellingPlans'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes(
      id: (l$id as String),
      name: (l$name as String),
      appId: (l$appId as String?),
      sellingPlans:
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans.fromJson(
              (l$sellingPlans as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String? appId;

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans sellingPlans;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$appId = appId;
    _resultData['appId'] = l$appId;
    final l$sellingPlans = sellingPlans;
    _resultData['sellingPlans'] = l$sellingPlans.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$appId = appId;
    final l$sellingPlans = sellingPlans;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$appId,
      l$sellingPlans,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$sellingPlans$sellingPlanGroups$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$appId = appId;
    final lOther$appId = other.appId;
    if (l$appId != lOther$appId) {
      return false;
    }
    final l$sellingPlans = sellingPlans;
    final lOther$sellingPlans = other.sellingPlans;
    if (l$sellingPlans != lOther$sellingPlans) {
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes
    on Query$sellingPlans$sellingPlanGroups$nodes {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<
          Query$sellingPlans$sellingPlanGroups$nodes>
      get copyWith => CopyWith$Query$sellingPlans$sellingPlanGroups$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes(
    Query$sellingPlans$sellingPlanGroups$nodes instance,
    TRes Function(Query$sellingPlans$sellingPlanGroups$nodes) then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes.stub(TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes;

  TRes call({
    String? id,
    String? name,
    String? appId,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans? sellingPlans,
    String? $__typename,
  });
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<TRes>
      get sellingPlans;
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes<TRes>
    implements CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes _instance;

  final TRes Function(Query$sellingPlans$sellingPlanGroups$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? appId = _undefined,
    Object? sellingPlans = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$sellingPlans$sellingPlanGroups$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        appId: appId == _undefined ? _instance.appId : (appId as String?),
        sellingPlans: sellingPlans == _undefined || sellingPlans == null
            ? _instance.sellingPlans
            : (sellingPlans
                as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<TRes>
      get sellingPlans {
    final local$sellingPlans = _instance.sellingPlans;
    return CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
        local$sellingPlans, (e) => call(sellingPlans: e));
  }
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes<TRes>
    implements CopyWith$Query$sellingPlans$sellingPlanGroups$nodes<TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? appId,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans? sellingPlans,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<TRes>
      get sellingPlans =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans.stub(
              _res);
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans({
    required this.nodes,
    this.$__typename = 'SellingPlanConnection',
  });

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans.fromJson(
      Map<String, dynamic> json) {
    final l$nodes = json['nodes'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
      nodes: (l$nodes as List<dynamic>)
          .map((e) =>
              Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes
                  .fromJson((e as Map<String, dynamic>)))
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>
      nodes;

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
    if (!(other is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans instance,
    TRes Function(Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans) then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans;

  TRes call({
    List<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>? nodes,
    String? $__typename,
  });
  TRes nodes(
      Iterable<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes> Function(
              Iterable<
                  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
                      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>>)
          _fn);
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans _instance;

  final TRes Function(Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? nodes = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
        nodes: nodes == _undefined || nodes == null
            ? _instance.nodes
            : (nodes as List<
                Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes nodes(
          Iterable<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes> Function(
                  Iterable<
                      CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
                          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>>)
              _fn) =>
      call(
          nodes: _fn(_instance.nodes.map((e) =>
              CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
                e,
                (i) => i,
              ))).toList());
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans<TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans(
      this._res);

  TRes _res;

  call({
    List<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>? nodes,
    String? $__typename,
  }) =>
      _res;

  nodes(_fn) => _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes({
    required this.id,
    this.description,
    required this.name,
    required this.billingPolicy,
    required this.deliveryPolicy,
    this.$__typename = 'SellingPlan',
  });

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$description = json['description'];
    final l$name = json['name'];
    final l$billingPolicy = json['billingPolicy'];
    final l$deliveryPolicy = json['deliveryPolicy'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
      id: (l$id as String),
      description: (l$description as String?),
      name: (l$name as String),
      billingPolicy:
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
              .fromJson((l$billingPolicy as Map<String, dynamic>)),
      deliveryPolicy:
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
              .fromJson((l$deliveryPolicy as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? description;

  final String name;

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
      billingPolicy;

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
      deliveryPolicy;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$billingPolicy = billingPolicy;
    _resultData['billingPolicy'] = l$billingPolicy.toJson();
    final l$deliveryPolicy = deliveryPolicy;
    _resultData['deliveryPolicy'] = l$deliveryPolicy.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$description = description;
    final l$name = name;
    final l$billingPolicy = billingPolicy;
    final l$deliveryPolicy = deliveryPolicy;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$description,
      l$name,
      l$billingPolicy,
      l$deliveryPolicy,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$billingPolicy = billingPolicy;
    final lOther$billingPolicy = other.billingPolicy;
    if (l$billingPolicy != lOther$billingPolicy) {
      return false;
    }
    final l$deliveryPolicy = deliveryPolicy;
    final lOther$deliveryPolicy = other.deliveryPolicy;
    if (l$deliveryPolicy != lOther$deliveryPolicy) {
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes instance,
    TRes Function(Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes;

  TRes call({
    String? id,
    String? description,
    String? name,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy?
        billingPolicy,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy?
        deliveryPolicy,
    String? $__typename,
  });
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
      TRes> get billingPolicy;
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
      TRes> get deliveryPolicy;
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes _instance;

  final TRes Function(
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? description = _undefined,
    Object? name = _undefined,
    Object? billingPolicy = _undefined,
    Object? deliveryPolicy = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        description: description == _undefined
            ? _instance.description
            : (description as String?),
        name: name == _undefined || name == null
            ? _instance.name
            : (name as String),
        billingPolicy: billingPolicy == _undefined || billingPolicy == null
            ? _instance.billingPolicy
            : (billingPolicy
                as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy),
        deliveryPolicy: deliveryPolicy == _undefined || deliveryPolicy == null
            ? _instance.deliveryPolicy
            : (deliveryPolicy
                as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
      TRes> get billingPolicy {
    final local$billingPolicy = _instance.billingPolicy;
    return CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
        local$billingPolicy, (e) => call(billingPolicy: e));
  }

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
      TRes> get deliveryPolicy {
    final local$deliveryPolicy = _instance.deliveryPolicy;
    return CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
        local$deliveryPolicy, (e) => call(deliveryPolicy: e));
  }
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes(
      this._res);

  TRes _res;

  call({
    String? id,
    String? description,
    String? name,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy?
        billingPolicy,
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy?
        deliveryPolicy,
    String? $__typename,
  }) =>
      _res;

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
          TRes>
      get billingPolicy =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
              .stub(_res);

  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
          TRes>
      get deliveryPolicy =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
              .stub(_res);
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
      {required this.$__typename});

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "SellingPlanRecurringBillingPolicy":
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy
            .fromJson(json);

      case "SellingPlanFixedBillingPolicy":
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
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
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy)
        sellingPlanRecurringBillingPolicy,
    required _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy)
        sellingPlanFixedBillingPolicy,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SellingPlanRecurringBillingPolicy":
        return sellingPlanRecurringBillingPolicy(this
            as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy);

      case "SellingPlanFixedBillingPolicy":
        return sellingPlanFixedBillingPolicy(this
            as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy)?
        sellingPlanRecurringBillingPolicy,
    _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy)?
        sellingPlanFixedBillingPolicy,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SellingPlanRecurringBillingPolicy":
        if (sellingPlanRecurringBillingPolicy != null) {
          return sellingPlanRecurringBillingPolicy(this
              as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy);
        } else {
          return orElse();
        }

      case "SellingPlanFixedBillingPolicy":
        if (sellingPlanFixedBillingPolicy != null) {
          return sellingPlanFixedBillingPolicy(this
              as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy
    implements
        Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy({
    required this.intervalCount,
    required this.interval,
    this.$__typename = 'SellingPlanRecurringBillingPolicy',
  });

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$intervalCount = json['intervalCount'];
    final l$interval = json['interval'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
      intervalCount: (l$intervalCount as int),
      interval: fromJson$Enum$SellingPlanInterval((l$interval as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final int intervalCount;

  final Enum$SellingPlanInterval interval;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$intervalCount = intervalCount;
    _resultData['intervalCount'] = l$intervalCount;
    final l$interval = interval;
    _resultData['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$intervalCount = intervalCount;
    final l$interval = interval;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$intervalCount,
      l$interval,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$intervalCount = intervalCount;
    final lOther$intervalCount = other.intervalCount;
    if (l$intervalCount != lOther$intervalCount) {
      return false;
    }
    final l$interval = interval;
    final lOther$interval = other.interval;
    if (l$interval != lOther$interval) {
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy;

  TRes call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? intervalCount = _undefined,
    Object? interval = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
        intervalCount: intervalCount == _undefined || intervalCount == null
            ? _instance.intervalCount
            : (intervalCount as int),
        interval: interval == _undefined || interval == null
            ? _instance.interval
            : (interval as Enum$SellingPlanInterval),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy(
      this._res);

  TRes _res;

  call({
    int? intervalCount,
    Enum$SellingPlanInterval? interval,
    String? $__typename,
  }) =>
      _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy
    implements
        Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
      {this.$__typename = 'SellingPlanFixedBillingPolicy'});

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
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
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanFixedBillingPolicy(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
      {required this.$__typename});

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    switch (json["__typename"] as String) {
      case "SellingPlanRecurringDeliveryPolicy":
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy
            .fromJson(json);

      case "SellingPlanFixedDeliveryPolicy":
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy
            .fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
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
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
            this,
            (i) => i,
          );

  _T when<_T>({
    required _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy)
        sellingPlanRecurringDeliveryPolicy,
    required _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy)
        sellingPlanFixedDeliveryPolicy,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SellingPlanRecurringDeliveryPolicy":
        return sellingPlanRecurringDeliveryPolicy(this
            as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy);

      case "SellingPlanFixedDeliveryPolicy":
        return sellingPlanFixedDeliveryPolicy(this
            as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy);

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy)?
        sellingPlanRecurringDeliveryPolicy,
    _T Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy)?
        sellingPlanFixedDeliveryPolicy,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "SellingPlanRecurringDeliveryPolicy":
        if (sellingPlanRecurringDeliveryPolicy != null) {
          return sellingPlanRecurringDeliveryPolicy(this
              as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy);
        } else {
          return orElse();
        }

      case "SellingPlanFixedDeliveryPolicy":
        if (sellingPlanFixedDeliveryPolicy != null) {
          return sellingPlanFixedDeliveryPolicy(this
              as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy);
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy
    implements
        Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy({
    required this.interval,
    required this.intervalCount,
    this.$__typename = 'SellingPlanRecurringDeliveryPolicy',
  });

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$interval = json['interval'];
    final l$intervalCount = json['intervalCount'];
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
      interval: fromJson$Enum$SellingPlanInterval((l$interval as String)),
      intervalCount: (l$intervalCount as int),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$SellingPlanInterval interval;

  final int intervalCount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$interval = interval;
    _resultData['interval'] = toJson$Enum$SellingPlanInterval(l$interval);
    final l$intervalCount = intervalCount;
    _resultData['intervalCount'] = l$intervalCount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$interval = interval;
    final l$intervalCount = intervalCount;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$interval,
      l$intervalCount,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy) ||
        runtimeType != other.runtimeType) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy;

  TRes call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? interval = _undefined,
    Object? intervalCount = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
        interval: interval == _undefined || interval == null
            ? _instance.interval
            : (interval as Enum$SellingPlanInterval),
        intervalCount: intervalCount == _undefined || intervalCount == null
            ? _instance.intervalCount
            : (intervalCount as int),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy(
      this._res);

  TRes _res;

  call({
    Enum$SellingPlanInterval? interval,
    int? intervalCount,
    String? $__typename,
  }) =>
      _res;
}

class Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy
    implements
        Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy {
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
      {this.$__typename = 'SellingPlanFixedDeliveryPolicy'});

  factory Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy.fromJson(
      Map<String, dynamic> json) {
    final l$$__typename = json['__typename'];
    return Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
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
            is Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy) ||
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

extension UtilityExtension$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy
    on Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy {
  CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy>
      get copyWith =>
          CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
    TRes> {
  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
    Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy
        instance,
    TRes Function(
            Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy)
        then,
  ) = _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy;

  factory CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy.stub(
          TRes res) =
      _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
            TRes> {
  _CopyWithImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
    this._instance,
    this._then,
  );

  final Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy
      _instance;

  final TRes Function(
          Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy)
      _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String)));
}

class _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
        TRes>
    implements
        CopyWith$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy<
            TRes> {
  _CopyWithStubImpl$Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanFixedDeliveryPolicy(
      this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}
