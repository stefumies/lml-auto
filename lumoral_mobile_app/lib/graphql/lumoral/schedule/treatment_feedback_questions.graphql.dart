import '../schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$TreatmentFeedbackQuestions {
  Query$TreatmentFeedbackQuestions({
    required this.treatmentFeedbackQuestions,
    this.$__typename = 'Query',
  });

  factory Query$TreatmentFeedbackQuestions.fromJson(Map<String, dynamic> json) {
    final l$treatmentFeedbackQuestions = json['treatmentFeedbackQuestions'];
    final l$$__typename = json['__typename'];
    return Query$TreatmentFeedbackQuestions(
      treatmentFeedbackQuestions:
          (l$treatmentFeedbackQuestions as List<dynamic>)
              .map((e) =>
                  Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions
                      .fromJson((e as Map<String, dynamic>)))
              .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>
      treatmentFeedbackQuestions;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$treatmentFeedbackQuestions = treatmentFeedbackQuestions;
    _resultData['treatmentFeedbackQuestions'] =
        l$treatmentFeedbackQuestions.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$treatmentFeedbackQuestions = treatmentFeedbackQuestions;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$treatmentFeedbackQuestions.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Query$TreatmentFeedbackQuestions) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$treatmentFeedbackQuestions = treatmentFeedbackQuestions;
    final lOther$treatmentFeedbackQuestions = other.treatmentFeedbackQuestions;
    if (l$treatmentFeedbackQuestions.length !=
        lOther$treatmentFeedbackQuestions.length) {
      return false;
    }
    for (int i = 0; i < l$treatmentFeedbackQuestions.length; i++) {
      final l$treatmentFeedbackQuestions$entry =
          l$treatmentFeedbackQuestions[i];
      final lOther$treatmentFeedbackQuestions$entry =
          lOther$treatmentFeedbackQuestions[i];
      if (l$treatmentFeedbackQuestions$entry !=
          lOther$treatmentFeedbackQuestions$entry) {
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

extension UtilityExtension$Query$TreatmentFeedbackQuestions
    on Query$TreatmentFeedbackQuestions {
  CopyWith$Query$TreatmentFeedbackQuestions<Query$TreatmentFeedbackQuestions>
      get copyWith => CopyWith$Query$TreatmentFeedbackQuestions(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$TreatmentFeedbackQuestions<TRes> {
  factory CopyWith$Query$TreatmentFeedbackQuestions(
    Query$TreatmentFeedbackQuestions instance,
    TRes Function(Query$TreatmentFeedbackQuestions) then,
  ) = _CopyWithImpl$Query$TreatmentFeedbackQuestions;

  factory CopyWith$Query$TreatmentFeedbackQuestions.stub(TRes res) =
      _CopyWithStubImpl$Query$TreatmentFeedbackQuestions;

  TRes call({
    List<Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>?
        treatmentFeedbackQuestions,
    String? $__typename,
  });
  TRes treatmentFeedbackQuestions(
      Iterable<Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions> Function(
              Iterable<
                  CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
                      Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>>)
          _fn);
}

class _CopyWithImpl$Query$TreatmentFeedbackQuestions<TRes>
    implements CopyWith$Query$TreatmentFeedbackQuestions<TRes> {
  _CopyWithImpl$Query$TreatmentFeedbackQuestions(
    this._instance,
    this._then,
  );

  final Query$TreatmentFeedbackQuestions _instance;

  final TRes Function(Query$TreatmentFeedbackQuestions) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? treatmentFeedbackQuestions = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$TreatmentFeedbackQuestions(
        treatmentFeedbackQuestions: treatmentFeedbackQuestions == _undefined ||
                treatmentFeedbackQuestions == null
            ? _instance.treatmentFeedbackQuestions
            : (treatmentFeedbackQuestions as List<
                Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));

  TRes treatmentFeedbackQuestions(
          Iterable<Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions> Function(
                  Iterable<
                      CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
                          Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>>)
              _fn) =>
      call(
          treatmentFeedbackQuestions: _fn(_instance.treatmentFeedbackQuestions
              .map((e) =>
                  CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Query$TreatmentFeedbackQuestions<TRes>
    implements CopyWith$Query$TreatmentFeedbackQuestions<TRes> {
  _CopyWithStubImpl$Query$TreatmentFeedbackQuestions(this._res);

  TRes _res;

  call({
    List<Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>?
        treatmentFeedbackQuestions,
    String? $__typename,
  }) =>
      _res;

  treatmentFeedbackQuestions(_fn) => _res;
}

const documentNodeQueryTreatmentFeedbackQuestions = DocumentNode(definitions: [
  OperationDefinitionNode(
    type: OperationType.query,
    name: NameNode(value: 'TreatmentFeedbackQuestions'),
    variableDefinitions: [],
    directives: [],
    selectionSet: SelectionSetNode(selections: [
      FieldNode(
        name: NameNode(value: 'treatmentFeedbackQuestions'),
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
            name: NameNode(value: 'text'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
          FieldNode(
            name: NameNode(value: 'expectedType'),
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
Query$TreatmentFeedbackQuestions _parserFn$Query$TreatmentFeedbackQuestions(
        Map<String, dynamic> data) =>
    Query$TreatmentFeedbackQuestions.fromJson(data);
typedef OnQueryComplete$Query$TreatmentFeedbackQuestions = FutureOr<void>
    Function(
  Map<String, dynamic>?,
  Query$TreatmentFeedbackQuestions?,
);

class Options$Query$TreatmentFeedbackQuestions
    extends graphql.QueryOptions<Query$TreatmentFeedbackQuestions> {
  Options$Query$TreatmentFeedbackQuestions({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$TreatmentFeedbackQuestions? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$TreatmentFeedbackQuestions? onComplete,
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
                    data == null
                        ? null
                        : _parserFn$Query$TreatmentFeedbackQuestions(data),
                  ),
          onError: onError,
          document: documentNodeQueryTreatmentFeedbackQuestions,
          parserFn: _parserFn$Query$TreatmentFeedbackQuestions,
        );

  final OnQueryComplete$Query$TreatmentFeedbackQuestions? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
        ...super.onComplete == null
            ? super.properties
            : super.properties.where((property) => property != onComplete),
        onCompleteWithParsed,
      ];
}

class WatchOptions$Query$TreatmentFeedbackQuestions
    extends graphql.WatchQueryOptions<Query$TreatmentFeedbackQuestions> {
  WatchOptions$Query$TreatmentFeedbackQuestions({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$TreatmentFeedbackQuestions? typedOptimisticResult,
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
          document: documentNodeQueryTreatmentFeedbackQuestions,
          pollInterval: pollInterval,
          eagerlyFetchResults: eagerlyFetchResults,
          carryForwardDataOnException: carryForwardDataOnException,
          fetchResults: fetchResults,
          parserFn: _parserFn$Query$TreatmentFeedbackQuestions,
        );
}

class FetchMoreOptions$Query$TreatmentFeedbackQuestions
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$TreatmentFeedbackQuestions(
      {required graphql.UpdateQuery updateQuery})
      : super(
          updateQuery: updateQuery,
          document: documentNodeQueryTreatmentFeedbackQuestions,
        );
}

extension ClientExtension$Query$TreatmentFeedbackQuestions
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$TreatmentFeedbackQuestions>>
      query$TreatmentFeedbackQuestions(
              [Options$Query$TreatmentFeedbackQuestions? options]) async =>
          await this
              .query(options ?? Options$Query$TreatmentFeedbackQuestions());

  graphql.ObservableQuery<Query$TreatmentFeedbackQuestions>
      watchQuery$TreatmentFeedbackQuestions(
              [WatchOptions$Query$TreatmentFeedbackQuestions? options]) =>
          this.watchQuery(
              options ?? WatchOptions$Query$TreatmentFeedbackQuestions());

  void writeQuery$TreatmentFeedbackQuestions({
    required Query$TreatmentFeedbackQuestions data,
    bool broadcast = true,
  }) =>
      this.writeQuery(
        graphql.Request(
            operation: graphql.Operation(
                document: documentNodeQueryTreatmentFeedbackQuestions)),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$TreatmentFeedbackQuestions? readQuery$TreatmentFeedbackQuestions(
      {bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
          operation: graphql.Operation(
              document: documentNodeQueryTreatmentFeedbackQuestions)),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$TreatmentFeedbackQuestions.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$TreatmentFeedbackQuestions>
    useQuery$TreatmentFeedbackQuestions(
            [Options$Query$TreatmentFeedbackQuestions? options]) =>
        graphql_flutter
            .useQuery(options ?? Options$Query$TreatmentFeedbackQuestions());
graphql.ObservableQuery<Query$TreatmentFeedbackQuestions>
    useWatchQuery$TreatmentFeedbackQuestions(
            [WatchOptions$Query$TreatmentFeedbackQuestions? options]) =>
        graphql_flutter.useWatchQuery(
            options ?? WatchOptions$Query$TreatmentFeedbackQuestions());

class Query$TreatmentFeedbackQuestions$Widget
    extends graphql_flutter.Query<Query$TreatmentFeedbackQuestions> {
  Query$TreatmentFeedbackQuestions$Widget({
    widgets.Key? key,
    Options$Query$TreatmentFeedbackQuestions? options,
    required graphql_flutter.QueryBuilder<Query$TreatmentFeedbackQuestions>
        builder,
  }) : super(
          key: key,
          options: options ?? Options$Query$TreatmentFeedbackQuestions(),
          builder: builder,
        );
}

class Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions {
  Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions({
    required this.id,
    required this.text,
    required this.expectedType,
    this.$__typename = 'TreatmentFeedbackQuestion',
  });

  factory Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions.fromJson(
      Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$text = json['text'];
    final l$expectedType = json['expectedType'];
    final l$$__typename = json['__typename'];
    return Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
      id: (l$id as String),
      text: (l$text as String),
      expectedType: fromJson$Enum$TreatmentFeedbackQuestionExpectedType(
          (l$expectedType as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String text;

  final Enum$TreatmentFeedbackQuestionExpectedType expectedType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$text = text;
    _resultData['text'] = l$text;
    final l$expectedType = expectedType;
    _resultData['expectedType'] =
        toJson$Enum$TreatmentFeedbackQuestionExpectedType(l$expectedType);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$text = text;
    final l$expectedType = expectedType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$text,
      l$expectedType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other
            is Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$text = text;
    final lOther$text = other.text;
    if (l$text != lOther$text) {
      return false;
    }
    final l$expectedType = expectedType;
    final lOther$expectedType = other.expectedType;
    if (l$expectedType != lOther$expectedType) {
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

extension UtilityExtension$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions
    on Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions {
  CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
          Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions>
      get copyWith =>
          CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
            this,
            (i) => i,
          );
}

abstract class CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
    TRes> {
  factory CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
    Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions instance,
    TRes Function(Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions)
        then,
  ) = _CopyWithImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions;

  factory CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions.stub(
          TRes res) =
      _CopyWithStubImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions;

  TRes call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
        TRes>
    implements
        CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
            TRes> {
  _CopyWithImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
    this._instance,
    this._then,
  );

  final Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions _instance;

  final TRes Function(
      Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? text = _undefined,
    Object? expectedType = _undefined,
    Object? $__typename = _undefined,
  }) =>
      _then(Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
        id: id == _undefined || id == null ? _instance.id : (id as String),
        text: text == _undefined || text == null
            ? _instance.text
            : (text as String),
        expectedType: expectedType == _undefined || expectedType == null
            ? _instance.expectedType
            : (expectedType as Enum$TreatmentFeedbackQuestionExpectedType),
        $__typename: $__typename == _undefined || $__typename == null
            ? _instance.$__typename
            : ($__typename as String),
      ));
}

class _CopyWithStubImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
        TRes>
    implements
        CopyWith$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions<
            TRes> {
  _CopyWithStubImpl$Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions(
      this._res);

  TRes _res;

  call({
    String? id,
    String? text,
    Enum$TreatmentFeedbackQuestionExpectedType? expectedType,
    String? $__typename,
  }) =>
      _res;
}
