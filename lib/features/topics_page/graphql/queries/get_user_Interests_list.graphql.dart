import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetUserInterests {
  Query$GetUserInterests({
    required this.getUserInterests,
    this.$__typename = 'Query',
  });

  factory Query$GetUserInterests.fromJson(Map<String, dynamic> json) {
    final l$getUserInterests = json['getUserInterests'];
    final l$$__typename = json['__typename'];
    return Query$GetUserInterests(
      getUserInterests: (l$getUserInterests as List<dynamic>)
          .map(
            (e) => Query$GetUserInterests$getUserInterests.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetUserInterests$getUserInterests> getUserInterests;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getUserInterests = getUserInterests;
    _resultData['getUserInterests'] = l$getUserInterests
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getUserInterests = getUserInterests;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getUserInterests.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUserInterests || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getUserInterests = getUserInterests;
    final lOther$getUserInterests = other.getUserInterests;
    if (l$getUserInterests.length != lOther$getUserInterests.length) {
      return false;
    }
    for (int i = 0; i < l$getUserInterests.length; i++) {
      final l$getUserInterests$entry = l$getUserInterests[i];
      final lOther$getUserInterests$entry = lOther$getUserInterests[i];
      if (l$getUserInterests$entry != lOther$getUserInterests$entry) {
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

extension UtilityExtension$Query$GetUserInterests on Query$GetUserInterests {
  CopyWith$Query$GetUserInterests<Query$GetUserInterests> get copyWith =>
      CopyWith$Query$GetUserInterests(this, (i) => i);
}

abstract class CopyWith$Query$GetUserInterests<TRes> {
  factory CopyWith$Query$GetUserInterests(
    Query$GetUserInterests instance,
    TRes Function(Query$GetUserInterests) then,
  ) = _CopyWithImpl$Query$GetUserInterests;

  factory CopyWith$Query$GetUserInterests.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserInterests;

  TRes call({
    List<Query$GetUserInterests$getUserInterests>? getUserInterests,
    String? $__typename,
  });
  TRes getUserInterests(
    Iterable<Query$GetUserInterests$getUserInterests> Function(
      Iterable<
        CopyWith$Query$GetUserInterests$getUserInterests<
          Query$GetUserInterests$getUserInterests
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetUserInterests<TRes>
    implements CopyWith$Query$GetUserInterests<TRes> {
  _CopyWithImpl$Query$GetUserInterests(this._instance, this._then);

  final Query$GetUserInterests _instance;

  final TRes Function(Query$GetUserInterests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getUserInterests = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserInterests(
      getUserInterests:
          getUserInterests == _undefined || getUserInterests == null
          ? _instance.getUserInterests
          : (getUserInterests as List<Query$GetUserInterests$getUserInterests>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getUserInterests(
    Iterable<Query$GetUserInterests$getUserInterests> Function(
      Iterable<
        CopyWith$Query$GetUserInterests$getUserInterests<
          Query$GetUserInterests$getUserInterests
        >
      >,
    )
    _fn,
  ) => call(
    getUserInterests: _fn(
      _instance.getUserInterests.map(
        (e) => CopyWith$Query$GetUserInterests$getUserInterests(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetUserInterests<TRes>
    implements CopyWith$Query$GetUserInterests<TRes> {
  _CopyWithStubImpl$Query$GetUserInterests(this._res);

  TRes _res;

  call({
    List<Query$GetUserInterests$getUserInterests>? getUserInterests,
    String? $__typename,
  }) => _res;

  getUserInterests(_fn) => _res;
}

const documentNodeQueryGetUserInterests = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetUserInterests'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getUserInterests'),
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
                  name: NameNode(value: 'icon'),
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
Query$GetUserInterests _parserFn$Query$GetUserInterests(
  Map<String, dynamic> data,
) => Query$GetUserInterests.fromJson(data);
typedef OnQueryComplete$Query$GetUserInterests =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetUserInterests?);

class Options$Query$GetUserInterests
    extends graphql.QueryOptions<Query$GetUserInterests> {
  Options$Query$GetUserInterests({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserInterests? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetUserInterests? onComplete,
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
                 data == null ? null : _parserFn$Query$GetUserInterests(data),
               ),
         onError: onError,
         document: documentNodeQueryGetUserInterests,
         parserFn: _parserFn$Query$GetUserInterests,
       );

  final OnQueryComplete$Query$GetUserInterests? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetUserInterests
    extends graphql.WatchQueryOptions<Query$GetUserInterests> {
  WatchOptions$Query$GetUserInterests({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserInterests? typedOptimisticResult,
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
         document: documentNodeQueryGetUserInterests,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetUserInterests,
       );
}

class FetchMoreOptions$Query$GetUserInterests extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetUserInterests({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetUserInterests,
       );
}

extension ClientExtension$Query$GetUserInterests on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetUserInterests>> query$GetUserInterests([
    Options$Query$GetUserInterests? options,
  ]) async => await this.query(options ?? Options$Query$GetUserInterests());

  graphql.ObservableQuery<Query$GetUserInterests> watchQuery$GetUserInterests([
    WatchOptions$Query$GetUserInterests? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetUserInterests());

  void writeQuery$GetUserInterests({
    required Query$GetUserInterests data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetUserInterests),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetUserInterests? readQuery$GetUserInterests({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetUserInterests,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetUserInterests.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetUserInterests>
useQuery$GetUserInterests([Options$Query$GetUserInterests? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetUserInterests());
graphql.ObservableQuery<Query$GetUserInterests> useWatchQuery$GetUserInterests([
  WatchOptions$Query$GetUserInterests? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetUserInterests(),
);

class Query$GetUserInterests$Widget
    extends graphql_flutter.Query<Query$GetUserInterests> {
  Query$GetUserInterests$Widget({
    widgets.Key? key,
    Options$Query$GetUserInterests? options,
    required graphql_flutter.QueryBuilder<Query$GetUserInterests> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetUserInterests(),
         builder: builder,
       );
}

class Query$GetUserInterests$getUserInterests {
  Query$GetUserInterests$getUserInterests({
    required this.id,
    required this.name,
    required this.displayName,
    this.description,
    this.cms_category_id,
    this.base64Icon,
    this.icon,
    this.active,
    this.$__typename = 'UserInterest',
  });

  factory Query$GetUserInterests$getUserInterests.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$displayName = json['displayName'];
    final l$description = json['description'];
    final l$cms_category_id = json['cms_category_id'];
    final l$base64Icon = json['base64Icon'];
    final l$icon = json['icon'];
    final l$active = json['active'];
    final l$$__typename = json['__typename'];
    return Query$GetUserInterests$getUserInterests(
      id: (l$id as String),
      name: (l$name as String),
      displayName: (l$displayName as String),
      description: (l$description as String?),
      cms_category_id: (l$cms_category_id as String?),
      base64Icon: (l$base64Icon as String?),
      icon: l$icon == null
          ? null
          : Query$GetUserInterests$getUserInterests$icon.fromJson(
              (l$icon as Map<String, dynamic>),
            ),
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

  final Query$GetUserInterests$getUserInterests$icon? icon;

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
    final l$icon = icon;
    _resultData['icon'] = l$icon?.toJson();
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
    final l$icon = icon;
    final l$active = active;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$displayName,
      l$description,
      l$cms_category_id,
      l$base64Icon,
      l$icon,
      l$active,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUserInterests$getUserInterests ||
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
    final l$icon = icon;
    final lOther$icon = other.icon;
    if (l$icon != lOther$icon) {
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

extension UtilityExtension$Query$GetUserInterests$getUserInterests
    on Query$GetUserInterests$getUserInterests {
  CopyWith$Query$GetUserInterests$getUserInterests<
    Query$GetUserInterests$getUserInterests
  >
  get copyWith =>
      CopyWith$Query$GetUserInterests$getUserInterests(this, (i) => i);
}

abstract class CopyWith$Query$GetUserInterests$getUserInterests<TRes> {
  factory CopyWith$Query$GetUserInterests$getUserInterests(
    Query$GetUserInterests$getUserInterests instance,
    TRes Function(Query$GetUserInterests$getUserInterests) then,
  ) = _CopyWithImpl$Query$GetUserInterests$getUserInterests;

  factory CopyWith$Query$GetUserInterests$getUserInterests.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserInterests$getUserInterests;

  TRes call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    Query$GetUserInterests$getUserInterests$icon? icon,
    bool? active,
    String? $__typename,
  });
  CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> get icon;
}

class _CopyWithImpl$Query$GetUserInterests$getUserInterests<TRes>
    implements CopyWith$Query$GetUserInterests$getUserInterests<TRes> {
  _CopyWithImpl$Query$GetUserInterests$getUserInterests(
    this._instance,
    this._then,
  );

  final Query$GetUserInterests$getUserInterests _instance;

  final TRes Function(Query$GetUserInterests$getUserInterests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? displayName = _undefined,
    Object? description = _undefined,
    Object? cms_category_id = _undefined,
    Object? base64Icon = _undefined,
    Object? icon = _undefined,
    Object? active = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserInterests$getUserInterests(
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
      icon: icon == _undefined
          ? _instance.icon
          : (icon as Query$GetUserInterests$getUserInterests$icon?),
      active: active == _undefined ? _instance.active : (active as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> get icon {
    final local$icon = _instance.icon;
    return local$icon == null
        ? CopyWith$Query$GetUserInterests$getUserInterests$icon.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetUserInterests$getUserInterests$icon(
            local$icon,
            (e) => call(icon: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetUserInterests$getUserInterests<TRes>
    implements CopyWith$Query$GetUserInterests$getUserInterests<TRes> {
  _CopyWithStubImpl$Query$GetUserInterests$getUserInterests(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    Query$GetUserInterests$getUserInterests$icon? icon,
    bool? active,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> get icon =>
      CopyWith$Query$GetUserInterests$getUserInterests$icon.stub(_res);
}

class Query$GetUserInterests$getUserInterests$icon {
  Query$GetUserInterests$getUserInterests$icon();

  factory Query$GetUserInterests$getUserInterests$icon.fromJson(
    Map<String, dynamic> json,
  ) {
    return Query$GetUserInterests$getUserInterests$icon();
  }

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    return _resultData;
  }

  @override
  int get hashCode {
    return Object.hashAll([]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUserInterests$getUserInterests$icon ||
        runtimeType != other.runtimeType) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetUserInterests$getUserInterests$icon
    on Query$GetUserInterests$getUserInterests$icon {
  CopyWith$Query$GetUserInterests$getUserInterests$icon<
    Query$GetUserInterests$getUserInterests$icon
  >
  get copyWith =>
      CopyWith$Query$GetUserInterests$getUserInterests$icon(this, (i) => i);
}

abstract class CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> {
  factory CopyWith$Query$GetUserInterests$getUserInterests$icon(
    Query$GetUserInterests$getUserInterests$icon instance,
    TRes Function(Query$GetUserInterests$getUserInterests$icon) then,
  ) = _CopyWithImpl$Query$GetUserInterests$getUserInterests$icon;

  factory CopyWith$Query$GetUserInterests$getUserInterests$icon.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserInterests$getUserInterests$icon;

  TRes call();
}

class _CopyWithImpl$Query$GetUserInterests$getUserInterests$icon<TRes>
    implements CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> {
  _CopyWithImpl$Query$GetUserInterests$getUserInterests$icon(
    this._instance,
    this._then,
  );

  final Query$GetUserInterests$getUserInterests$icon _instance;

  final TRes Function(Query$GetUserInterests$getUserInterests$icon) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call() => _then(Query$GetUserInterests$getUserInterests$icon());
}

class _CopyWithStubImpl$Query$GetUserInterests$getUserInterests$icon<TRes>
    implements CopyWith$Query$GetUserInterests$getUserInterests$icon<TRes> {
  _CopyWithStubImpl$Query$GetUserInterests$getUserInterests$icon(this._res);

  TRes _res;

  call() => _res;
}
