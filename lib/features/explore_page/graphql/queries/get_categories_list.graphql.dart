import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetCategories {
  Query$GetCategories({
    required this.getCategories,
    this.$__typename = 'Query',
  });

  factory Query$GetCategories.fromJson(Map<String, dynamic> json) {
    final l$getCategories = json['getCategories'];
    final l$$__typename = json['__typename'];
    return Query$GetCategories(
      getCategories: (l$getCategories as List<dynamic>)
          .map(
            (e) => Query$GetCategories$getCategories.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetCategories$getCategories> getCategories;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getCategories = getCategories;
    _resultData['getCategories'] = l$getCategories
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getCategories = getCategories;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getCategories.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCategories || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getCategories = getCategories;
    final lOther$getCategories = other.getCategories;
    if (l$getCategories.length != lOther$getCategories.length) {
      return false;
    }
    for (int i = 0; i < l$getCategories.length; i++) {
      final l$getCategories$entry = l$getCategories[i];
      final lOther$getCategories$entry = lOther$getCategories[i];
      if (l$getCategories$entry != lOther$getCategories$entry) {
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

extension UtilityExtension$Query$GetCategories on Query$GetCategories {
  CopyWith$Query$GetCategories<Query$GetCategories> get copyWith =>
      CopyWith$Query$GetCategories(this, (i) => i);
}

abstract class CopyWith$Query$GetCategories<TRes> {
  factory CopyWith$Query$GetCategories(
    Query$GetCategories instance,
    TRes Function(Query$GetCategories) then,
  ) = _CopyWithImpl$Query$GetCategories;

  factory CopyWith$Query$GetCategories.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCategories;

  TRes call({
    List<Query$GetCategories$getCategories>? getCategories,
    String? $__typename,
  });
  TRes getCategories(
    Iterable<Query$GetCategories$getCategories> Function(
      Iterable<
        CopyWith$Query$GetCategories$getCategories<
          Query$GetCategories$getCategories
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetCategories<TRes>
    implements CopyWith$Query$GetCategories<TRes> {
  _CopyWithImpl$Query$GetCategories(this._instance, this._then);

  final Query$GetCategories _instance;

  final TRes Function(Query$GetCategories) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getCategories = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetCategories(
      getCategories: getCategories == _undefined || getCategories == null
          ? _instance.getCategories
          : (getCategories as List<Query$GetCategories$getCategories>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getCategories(
    Iterable<Query$GetCategories$getCategories> Function(
      Iterable<
        CopyWith$Query$GetCategories$getCategories<
          Query$GetCategories$getCategories
        >
      >,
    )
    _fn,
  ) => call(
    getCategories: _fn(
      _instance.getCategories.map(
        (e) => CopyWith$Query$GetCategories$getCategories(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetCategories<TRes>
    implements CopyWith$Query$GetCategories<TRes> {
  _CopyWithStubImpl$Query$GetCategories(this._res);

  TRes _res;

  call({
    List<Query$GetCategories$getCategories>? getCategories,
    String? $__typename,
  }) => _res;

  getCategories(_fn) => _res;
}

const documentNodeQueryGetCategories = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetCategories'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getCategories'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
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
                  name: NameNode(value: 'displayName'),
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
                  name: NameNode(value: 'cms_category_id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'base64Icon'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'active'),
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
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);
Query$GetCategories _parserFn$Query$GetCategories(Map<String, dynamic> data) =>
    Query$GetCategories.fromJson(data);
typedef OnQueryComplete$Query$GetCategories =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetCategories?);

class Options$Query$GetCategories
    extends graphql.QueryOptions<Query$GetCategories> {
  Options$Query$GetCategories({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCategories? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetCategories? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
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
                 data == null ? null : _parserFn$Query$GetCategories(data),
               ),
         onError: onError,
         document: documentNodeQueryGetCategories,
         parserFn: _parserFn$Query$GetCategories,
       );

  final OnQueryComplete$Query$GetCategories? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetCategories
    extends graphql.WatchQueryOptions<Query$GetCategories> {
  WatchOptions$Query$GetCategories({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCategories? typedOptimisticResult,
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
         document: documentNodeQueryGetCategories,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetCategories,
       );
}

class FetchMoreOptions$Query$GetCategories extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetCategories({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetCategories,
       );
}

extension ClientExtension$Query$GetCategories on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetCategories>> query$GetCategories([
    Options$Query$GetCategories? options,
  ]) async => await this.query(options ?? Options$Query$GetCategories());

  graphql.ObservableQuery<Query$GetCategories> watchQuery$GetCategories([
    WatchOptions$Query$GetCategories? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetCategories());

  void writeQuery$GetCategories({
    required Query$GetCategories data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetCategories),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetCategories? readQuery$GetCategories({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetCategories),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetCategories.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetCategories> useQuery$GetCategories([
  Options$Query$GetCategories? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$GetCategories());
graphql.ObservableQuery<Query$GetCategories> useWatchQuery$GetCategories([
  WatchOptions$Query$GetCategories? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetCategories(),
);

class Query$GetCategories$Widget
    extends graphql_flutter.Query<Query$GetCategories> {
  Query$GetCategories$Widget({
    widgets.Key? key,
    Options$Query$GetCategories? options,
    required graphql_flutter.QueryBuilder<Query$GetCategories> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetCategories(),
         builder: builder,
       );
}

class Query$GetCategories$getCategories {
  Query$GetCategories$getCategories({
    required this.id,
    required this.name,
    required this.displayName,
    this.description,
    this.cms_category_id,
    this.base64Icon,
    this.active,
    this.$__typename = 'Category',
  });

  factory Query$GetCategories$getCategories.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$displayName = json['displayName'];
    final l$description = json['description'];
    final l$cms_category_id = json['cms_category_id'];
    final l$base64Icon = json['base64Icon'];
    final l$active = json['active'];
    final l$$__typename = json['__typename'];
    return Query$GetCategories$getCategories(
      id: (l$id as String),
      name: (l$name as String),
      displayName: (l$displayName as String),
      description: (l$description as String?),
      cms_category_id: (l$cms_category_id as String?),
      base64Icon: (l$base64Icon as String?),
      active: (l$active as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String name;

  final String displayName;

  final String? description;

  final String? cms_category_id;

  final String? base64Icon;

  final bool? active;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$displayName = displayName;
    _resultData['displayName'] = l$displayName;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$cms_category_id = cms_category_id;
    _resultData['cms_category_id'] = l$cms_category_id;
    final l$base64Icon = base64Icon;
    _resultData['base64Icon'] = l$base64Icon;
    final l$active = active;
    _resultData['active'] = l$active;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$displayName = displayName;
    final l$description = description;
    final l$cms_category_id = cms_category_id;
    final l$base64Icon = base64Icon;
    final l$active = active;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$displayName,
      l$description,
      l$cms_category_id,
      l$base64Icon,
      l$active,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCategories$getCategories ||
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
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$cms_category_id = cms_category_id;
    final lOther$cms_category_id = other.cms_category_id;
    if (l$cms_category_id != lOther$cms_category_id) {
      return false;
    }
    final l$base64Icon = base64Icon;
    final lOther$base64Icon = other.base64Icon;
    if (l$base64Icon != lOther$base64Icon) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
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

extension UtilityExtension$Query$GetCategories$getCategories
    on Query$GetCategories$getCategories {
  CopyWith$Query$GetCategories$getCategories<Query$GetCategories$getCategories>
  get copyWith => CopyWith$Query$GetCategories$getCategories(this, (i) => i);
}

abstract class CopyWith$Query$GetCategories$getCategories<TRes> {
  factory CopyWith$Query$GetCategories$getCategories(
    Query$GetCategories$getCategories instance,
    TRes Function(Query$GetCategories$getCategories) then,
  ) = _CopyWithImpl$Query$GetCategories$getCategories;

  factory CopyWith$Query$GetCategories$getCategories.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCategories$getCategories;

  TRes call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    bool? active,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetCategories$getCategories<TRes>
    implements CopyWith$Query$GetCategories$getCategories<TRes> {
  _CopyWithImpl$Query$GetCategories$getCategories(this._instance, this._then);

  final Query$GetCategories$getCategories _instance;

  final TRes Function(Query$GetCategories$getCategories) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? displayName = _undefined,
    Object? description = _undefined,
    Object? cms_category_id = _undefined,
    Object? base64Icon = _undefined,
    Object? active = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetCategories$getCategories(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      displayName: displayName == _undefined || displayName == null
          ? _instance.displayName
          : (displayName as String),
      description: description == _undefined
          ? _instance.description
          : (description as String?),
      cms_category_id: cms_category_id == _undefined
          ? _instance.cms_category_id
          : (cms_category_id as String?),
      base64Icon: base64Icon == _undefined
          ? _instance.base64Icon
          : (base64Icon as String?),
      active: active == _undefined ? _instance.active : (active as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetCategories$getCategories<TRes>
    implements CopyWith$Query$GetCategories$getCategories<TRes> {
  _CopyWithStubImpl$Query$GetCategories$getCategories(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    bool? active,
    String? $__typename,
  }) => _res;
}
