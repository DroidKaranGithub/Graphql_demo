import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$FanFavouriteInfluencers {
  Query$FanFavouriteInfluencers({
    required this.fanFavouriteInfluencers,
    this.$__typename = 'Query',
  });

  factory Query$FanFavouriteInfluencers.fromJson(Map<String, dynamic> json) {
    final l$fanFavouriteInfluencers = json['fanFavouriteInfluencers'];
    final l$$__typename = json['__typename'];
    return Query$FanFavouriteInfluencers(
      fanFavouriteInfluencers:
          Query$FanFavouriteInfluencers$fanFavouriteInfluencers.fromJson(
            l$fanFavouriteInfluencers as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$FanFavouriteInfluencers$fanFavouriteInfluencers
  fanFavouriteInfluencers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$fanFavouriteInfluencers = fanFavouriteInfluencers;
    resultData['fanFavouriteInfluencers'] = l$fanFavouriteInfluencers.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$fanFavouriteInfluencers = fanFavouriteInfluencers;
    final l$$__typename = $__typename;
    return Object.hashAll([l$fanFavouriteInfluencers, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$FanFavouriteInfluencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fanFavouriteInfluencers = fanFavouriteInfluencers;
    final lOther$fanFavouriteInfluencers = other.fanFavouriteInfluencers;
    if (l$fanFavouriteInfluencers != lOther$fanFavouriteInfluencers) {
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

extension UtilityExtension$Query$FanFavouriteInfluencers
    on Query$FanFavouriteInfluencers {
  CopyWith$Query$FanFavouriteInfluencers<Query$FanFavouriteInfluencers>
  get copyWith => CopyWith$Query$FanFavouriteInfluencers(this, (i) => i);
}

abstract class CopyWith$Query$FanFavouriteInfluencers<TRes> {
  factory CopyWith$Query$FanFavouriteInfluencers(
    Query$FanFavouriteInfluencers instance,
    TRes Function(Query$FanFavouriteInfluencers) then,
  ) = _CopyWithImpl$Query$FanFavouriteInfluencers;

  factory CopyWith$Query$FanFavouriteInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Query$FanFavouriteInfluencers;

  TRes call({
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers?
    fanFavouriteInfluencers,
    String? $__typename,
  });
  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes>
  get fanFavouriteInfluencers;
}

class _CopyWithImpl$Query$FanFavouriteInfluencers<TRes>
    implements CopyWith$Query$FanFavouriteInfluencers<TRes> {
  _CopyWithImpl$Query$FanFavouriteInfluencers(this._instance, this._then);

  final Query$FanFavouriteInfluencers _instance;

  final TRes Function(Query$FanFavouriteInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fanFavouriteInfluencers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FanFavouriteInfluencers(
      fanFavouriteInfluencers:
          fanFavouriteInfluencers == _undefined ||
              fanFavouriteInfluencers == null
          ? _instance.fanFavouriteInfluencers
          : (fanFavouriteInfluencers
                as Query$FanFavouriteInfluencers$fanFavouriteInfluencers),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes>
  get fanFavouriteInfluencers {
    final local$fanFavouriteInfluencers = _instance.fanFavouriteInfluencers;
    return CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
      local$fanFavouriteInfluencers,
      (e) => call(fanFavouriteInfluencers: e),
    );
  }
}

class _CopyWithStubImpl$Query$FanFavouriteInfluencers<TRes>
    implements CopyWith$Query$FanFavouriteInfluencers<TRes> {
  _CopyWithStubImpl$Query$FanFavouriteInfluencers(this._res);

  final TRes _res;

  call({
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers?
    fanFavouriteInfluencers,
    String? $__typename,
  }) => _res;

  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes>
  get fanFavouriteInfluencers =>
      CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers.stub(_res);
}

const documentNodeQueryFanFavouriteInfluencers = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'FanFavouriteInfluencers'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'fanFavouriteInfluencers'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'pagination'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'page'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'limit'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalItems'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalPages'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'hasNextPage'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'hasPreviousPage'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'influencers'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'username'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'bio'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayImage'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'profilePicture'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Query$FanFavouriteInfluencers _parserFn$Query$FanFavouriteInfluencers(
  Map<String, dynamic> data,
) => Query$FanFavouriteInfluencers.fromJson(data);
typedef OnQueryComplete$Query$FanFavouriteInfluencers =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$FanFavouriteInfluencers?,
    );

class Options$Query$FanFavouriteInfluencers
    extends graphql.QueryOptions<Query$FanFavouriteInfluencers> {
  Options$Query$FanFavouriteInfluencers({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$FanFavouriteInfluencers? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$FanFavouriteInfluencers? onComplete,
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
                 data == null
                     ? null
                     : _parserFn$Query$FanFavouriteInfluencers(data),
               ),
         onError: onError,
         document: documentNodeQueryFanFavouriteInfluencers,
         parserFn: _parserFn$Query$FanFavouriteInfluencers,
       );

  final OnQueryComplete$Query$FanFavouriteInfluencers? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$FanFavouriteInfluencers
    extends graphql.WatchQueryOptions<Query$FanFavouriteInfluencers> {
  WatchOptions$Query$FanFavouriteInfluencers({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$FanFavouriteInfluencers? typedOptimisticResult,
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
         document: documentNodeQueryFanFavouriteInfluencers,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$FanFavouriteInfluencers,
       );
}

class FetchMoreOptions$Query$FanFavouriteInfluencers
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$FanFavouriteInfluencers({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryFanFavouriteInfluencers,
       );
}

extension ClientExtension$Query$FanFavouriteInfluencers
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$FanFavouriteInfluencers>>
  query$FanFavouriteInfluencers([
    Options$Query$FanFavouriteInfluencers? options,
  ]) async =>
      query(options ?? Options$Query$FanFavouriteInfluencers());

  graphql.ObservableQuery<Query$FanFavouriteInfluencers>
  watchQuery$FanFavouriteInfluencers([
    WatchOptions$Query$FanFavouriteInfluencers? options,
  ]) =>
      watchQuery(options ?? WatchOptions$Query$FanFavouriteInfluencers());

  void writeQuery$FanFavouriteInfluencers({
    required Query$FanFavouriteInfluencers data,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryFanFavouriteInfluencers,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$FanFavouriteInfluencers? readQuery$FanFavouriteInfluencers({
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryFanFavouriteInfluencers,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$FanFavouriteInfluencers.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$FanFavouriteInfluencers>
useQuery$FanFavouriteInfluencers([
  Options$Query$FanFavouriteInfluencers? options,
]) => graphql_flutter.useQuery(
  options ?? Options$Query$FanFavouriteInfluencers(),
);
graphql.ObservableQuery<Query$FanFavouriteInfluencers>
useWatchQuery$FanFavouriteInfluencers([
  WatchOptions$Query$FanFavouriteInfluencers? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$FanFavouriteInfluencers(),
);

class Query$FanFavouriteInfluencers$Widget
    extends graphql_flutter.Query<Query$FanFavouriteInfluencers> {
  Query$FanFavouriteInfluencers$Widget({
    widgets.Key? key,
    Options$Query$FanFavouriteInfluencers? options,
    required graphql_flutter.QueryBuilder<Query$FanFavouriteInfluencers>
    builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$FanFavouriteInfluencers(),
         builder: builder,
       );
}

class Query$FanFavouriteInfluencers$fanFavouriteInfluencers {
  Query$FanFavouriteInfluencers$fanFavouriteInfluencers({
    required this.success,
    this.message,
    required this.pagination,
    required this.influencers,
    this.$__typename = 'FanFavouriteInfluencersResponse',
  });

  factory Query$FanFavouriteInfluencers$fanFavouriteInfluencers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$pagination = json['pagination'];
    final l$influencers = json['influencers'];
    final l$$__typename = json['__typename'];
    return Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
      success: l$success as bool,
      message: l$message as String?,
      pagination:
          Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination.fromJson(
            l$pagination as Map<String, dynamic>,
          ),
      influencers: (l$influencers as List<dynamic>)
          .map(
            (e) =>
                Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String? message;

  final Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination
  pagination;

  final List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>
  influencers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$pagination = pagination;
    resultData['pagination'] = l$pagination.toJson();
    final l$influencers = influencers;
    resultData['influencers'] = l$influencers.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$pagination = pagination;
    final l$influencers = influencers;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$pagination,
      Object.hashAll(l$influencers.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$FanFavouriteInfluencers$fanFavouriteInfluencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$pagination = pagination;
    final lOther$pagination = other.pagination;
    if (l$pagination != lOther$pagination) {
      return false;
    }
    final l$influencers = influencers;
    final lOther$influencers = other.influencers;
    if (l$influencers.length != lOther$influencers.length) {
      return false;
    }
    for (var i = 0; i < l$influencers.length; i++) {
      final l$influencers$entry = l$influencers[i];
      final lOther$influencers$entry = lOther$influencers[i];
      if (l$influencers$entry != lOther$influencers$entry) {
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

extension UtilityExtension$Query$FanFavouriteInfluencers$fanFavouriteInfluencers
    on Query$FanFavouriteInfluencers$fanFavouriteInfluencers {
  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers
  >
  get copyWith =>
      CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<
  TRes
> {
  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers instance,
    TRes Function(Query$FanFavouriteInfluencers$fanFavouriteInfluencers) then,
  ) = _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers;

  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers;

  TRes call({
    bool? success,
    String? message,
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination?
    pagination,
    List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
    influencers,
    String? $__typename,
  });
  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
    TRes
  >
  get pagination;
  TRes influencers(
    Iterable<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>
    Function(
      Iterable<
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
          Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes> {
  _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
    this._instance,
    this._then,
  );

  final Query$FanFavouriteInfluencers$fanFavouriteInfluencers _instance;

  final TRes Function(Query$FanFavouriteInfluencers$fanFavouriteInfluencers)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? pagination = _undefined,
    Object? influencers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined ? _instance.message : (message as String?),
      pagination: pagination == _undefined || pagination == null
          ? _instance.pagination
          : (pagination
                as Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination),
      influencers: influencers == _undefined || influencers == null
          ? _instance.influencers
          : (influencers
                as List<
                  Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
    TRes
  >
  get pagination {
    final local$pagination = _instance.pagination;
    return CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
      local$pagination,
      (e) => call(pagination: e),
    );
  }

  TRes influencers(
    Iterable<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>
    Function(
      Iterable<
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
          Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
        >
      >,
    )
    fn,
  ) => call(
    influencers: fn(
      _instance.influencers.map(
        (e) =>
            CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<
  TRes
>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers<TRes> {
  _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination?
    pagination,
    List<Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers>?
    influencers,
    String? $__typename,
  }) => _res;

  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
    TRes
  >
  get pagination =>
      CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination.stub(
        _res,
      );

  influencers(fn) => _res;
}

class Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination {
  Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination({
    required this.page,
    required this.limit,
    required this.totalItems,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.$__typename = 'PageInfo',
  });

  factory Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$page = json['page'];
    final l$limit = json['limit'];
    final l$totalItems = json['totalItems'];
    final l$totalPages = json['totalPages'];
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$$__typename = json['__typename'];
    return Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
      page: l$page as int,
      limit: l$limit as int,
      totalItems: l$totalItems as int,
      totalPages: l$totalPages as int,
      hasNextPage: l$hasNextPage as bool,
      hasPreviousPage: l$hasPreviousPage as bool,
      $__typename: l$$__typename as String,
    );
  }

  final int page;

  final int limit;

  final int totalItems;

  final int totalPages;

  final bool hasNextPage;

  final bool hasPreviousPage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$page = page;
    resultData['page'] = l$page;
    final l$limit = limit;
    resultData['limit'] = l$limit;
    final l$totalItems = totalItems;
    resultData['totalItems'] = l$totalItems;
    final l$totalPages = totalPages;
    resultData['totalPages'] = l$totalPages;
    final l$hasNextPage = hasNextPage;
    resultData['hasNextPage'] = l$hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    resultData['hasPreviousPage'] = l$hasPreviousPage;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$page = page;
    final l$limit = limit;
    final l$totalItems = totalItems;
    final l$totalPages = totalPages;
    final l$hasNextPage = hasNextPage;
    final l$hasPreviousPage = hasPreviousPage;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$page,
      l$limit,
      l$totalItems,
      l$totalPages,
      l$hasNextPage,
      l$hasPreviousPage,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (l$page != lOther$page) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$totalItems = totalItems;
    final lOther$totalItems = other.totalItems;
    if (l$totalItems != lOther$totalItems) {
      return false;
    }
    final l$totalPages = totalPages;
    final lOther$totalPages = other.totalPages;
    if (l$totalPages != lOther$totalPages) {
      return false;
    }
    final l$hasNextPage = hasNextPage;
    final lOther$hasNextPage = other.hasNextPage;
    if (l$hasNextPage != lOther$hasNextPage) {
      return false;
    }
    final l$hasPreviousPage = hasPreviousPage;
    final lOther$hasPreviousPage = other.hasPreviousPage;
    if (l$hasPreviousPage != lOther$hasPreviousPage) {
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

extension UtilityExtension$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination
    on Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination {
  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination
  >
  get copyWith =>
      CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
  TRes
> {
  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination instance,
    TRes Function(
      Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination,
    )
    then,
  ) = _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination;

  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination;

  TRes call({
    int? page,
    int? limit,
    int? totalItems,
    int? totalPages,
    bool? hasNextPage,
    bool? hasPreviousPage,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
  TRes
>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
          TRes
        > {
  _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
    this._instance,
    this._then,
  );

  final Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination
  _instance;

  final TRes Function(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? page = _undefined,
    Object? limit = _undefined,
    Object? totalItems = _undefined,
    Object? totalPages = _undefined,
    Object? hasNextPage = _undefined,
    Object? hasPreviousPage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
      page: page == _undefined || page == null ? _instance.page : (page as int),
      limit: limit == _undefined || limit == null
          ? _instance.limit
          : (limit as int),
      totalItems: totalItems == _undefined || totalItems == null
          ? _instance.totalItems
          : (totalItems as int),
      totalPages: totalPages == _undefined || totalPages == null
          ? _instance.totalPages
          : (totalPages as int),
      hasNextPage: hasNextPage == _undefined || hasNextPage == null
          ? _instance.hasNextPage
          : (hasNextPage as bool),
      hasPreviousPage: hasPreviousPage == _undefined || hasPreviousPage == null
          ? _instance.hasPreviousPage
          : (hasPreviousPage as bool),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
  TRes
>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination<
          TRes
        > {
  _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$pagination(
    this._res,
  );

  final TRes _res;

  call({
    int? page,
    int? limit,
    int? totalItems,
    int? totalPages,
    bool? hasNextPage,
    bool? hasPreviousPage,
    String? $__typename,
  }) => _res;
}

class Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers {
  Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.displayName,
    this.bio,
    this.displayImage,
    this.profilePicture,
    this.$__typename = 'FanFavouriteInfluencer',
  });

  factory Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$username = json['username'];
    final l$displayName = json['displayName'];
    final l$bio = json['bio'];
    final l$displayImage = json['displayImage'];
    final l$profilePicture = json['profilePicture'];
    final l$$__typename = json['__typename'];
    return Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
      id: l$id as String,
      firstName: l$firstName as String,
      lastName: l$lastName as String,
      username: l$username as String,
      displayName: l$displayName as String,
      bio: l$bio as String?,
      displayImage: l$displayImage as String?,
      profilePicture: l$profilePicture as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String firstName;

  final String lastName;

  final String username;

  final String displayName;

  final String? bio;

  final String? displayImage;

  final String? profilePicture;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$username = username;
    resultData['username'] = l$username;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$displayImage = displayImage;
    resultData['displayImage'] = l$displayImage;
    final l$profilePicture = profilePicture;
    resultData['profilePicture'] = l$profilePicture;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$username = username;
    final l$displayName = displayName;
    final l$bio = bio;
    final l$displayImage = displayImage;
    final l$profilePicture = profilePicture;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$username,
      l$displayName,
      l$bio,
      l$displayImage,
      l$profilePicture,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (l$bio != lOther$bio) {
      return false;
    }
    final l$displayImage = displayImage;
    final lOther$displayImage = other.displayImage;
    if (l$displayImage != lOther$displayImage) {
      return false;
    }
    final l$profilePicture = profilePicture;
    final lOther$profilePicture = other.profilePicture;
    if (l$profilePicture != lOther$profilePicture) {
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

extension UtilityExtension$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
    on Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers {
  CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
  >
  get copyWith =>
      CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
  TRes
> {
  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers instance,
    TRes Function(
      Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers,
    )
    then,
  ) = _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers;

  factory CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? username,
    String? displayName,
    String? bio,
    String? displayImage,
    String? profilePicture,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
  TRes
>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
          TRes
        > {
  _CopyWithImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
    this._instance,
    this._then,
  );

  final Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers
  _instance;

  final TRes Function(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? username = _undefined,
    Object? displayName = _undefined,
    Object? bio = _undefined,
    Object? displayImage = _undefined,
    Object? profilePicture = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      username: username == _undefined || username == null
          ? _instance.username
          : (username as String),
      displayName: displayName == _undefined || displayName == null
          ? _instance.displayName
          : (displayName as String),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      displayImage: displayImage == _undefined
          ? _instance.displayImage
          : (displayImage as String?),
      profilePicture: profilePicture == _undefined
          ? _instance.profilePicture
          : (profilePicture as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
  TRes
>
    implements
        CopyWith$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers<
          TRes
        > {
  _CopyWithStubImpl$Query$FanFavouriteInfluencers$fanFavouriteInfluencers$influencers(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? username,
    String? displayName,
    String? bio,
    String? displayImage,
    String? profilePicture,
    String? $__typename,
  }) => _res;
}
