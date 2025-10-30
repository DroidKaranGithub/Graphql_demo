import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$PopularInfluencers {
  factory Variables$Query$PopularInfluencers({
    int? page,
    int? limit,
    List<String?>? categories,
  }) => Variables$Query$PopularInfluencers._({
    if (page != null) 'page': page,
    if (limit != null) 'limit': limit,
    if (categories != null) 'categories': categories,
  });

  Variables$Query$PopularInfluencers._(this._$data);

  factory Variables$Query$PopularInfluencers.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = l$page as int?;
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = l$limit as int?;
    }
    if (data.containsKey('categories')) {
      final l$categories = data['categories'];
      result$data['categories'] = (l$categories as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList();
    }
    return Variables$Query$PopularInfluencers._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get page => _$data['page'] as int?;

  int? get limit => _$data['limit'] as int?;

  List<String?>? get categories => _$data['categories'] as List<String?>?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('categories')) {
      final l$categories = categories;
      result$data['categories'] = l$categories?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Variables$Query$PopularInfluencers<
    Variables$Query$PopularInfluencers
  >
  get copyWith => CopyWith$Variables$Query$PopularInfluencers(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$PopularInfluencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$categories = categories;
    final lOther$categories = other.categories;
    if (_$data.containsKey('categories') !=
        other._$data.containsKey('categories')) {
      return false;
    }
    if (l$categories != null && lOther$categories != null) {
      if (l$categories.length != lOther$categories.length) {
        return false;
      }
      for (var i = 0; i < l$categories.length; i++) {
        final l$categories$entry = l$categories[i];
        final lOther$categories$entry = lOther$categories[i];
        if (l$categories$entry != lOther$categories$entry) {
          return false;
        }
      }
    } else if (l$categories != lOther$categories) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$page = page;
    final l$limit = limit;
    final l$categories = categories;
    return Object.hashAll([
      if (_$data.containsKey('page')) l$page else const {},
      if (_$data.containsKey('limit')) l$limit else const {},
      if (_$data.containsKey('categories')) l$categories == null
                ? null
                : Object.hashAll(l$categories.map((v) => v)) else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$PopularInfluencers<TRes> {
  factory CopyWith$Variables$Query$PopularInfluencers(
    Variables$Query$PopularInfluencers instance,
    TRes Function(Variables$Query$PopularInfluencers) then,
  ) = _CopyWithImpl$Variables$Query$PopularInfluencers;

  factory CopyWith$Variables$Query$PopularInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$PopularInfluencers;

  TRes call({int? page, int? limit, List<String?>? categories});
}

class _CopyWithImpl$Variables$Query$PopularInfluencers<TRes>
    implements CopyWith$Variables$Query$PopularInfluencers<TRes> {
  _CopyWithImpl$Variables$Query$PopularInfluencers(this._instance, this._then);

  final Variables$Query$PopularInfluencers _instance;

  final TRes Function(Variables$Query$PopularInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? page = _undefined,
    Object? limit = _undefined,
    Object? categories = _undefined,
  }) => _then(
    Variables$Query$PopularInfluencers._({
      ..._instance._$data,
      if (page != _undefined) 'page': (page as int?),
      if (limit != _undefined) 'limit': (limit as int?),
      if (categories != _undefined)
        'categories': (categories as List<String?>?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$PopularInfluencers<TRes>
    implements CopyWith$Variables$Query$PopularInfluencers<TRes> {
  _CopyWithStubImpl$Variables$Query$PopularInfluencers(this._res);

  final TRes _res;

  call({int? page, int? limit, List<String?>? categories}) => _res;
}

class Query$PopularInfluencers {
  Query$PopularInfluencers({
    this.popularInfluencers,
    this.$__typename = 'Query',
  });

  factory Query$PopularInfluencers.fromJson(Map<String, dynamic> json) {
    final l$popularInfluencers = json['popularInfluencers'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers(
      popularInfluencers: l$popularInfluencers == null
          ? null
          : Query$PopularInfluencers$popularInfluencers.fromJson(
              l$popularInfluencers as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$PopularInfluencers$popularInfluencers? popularInfluencers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$popularInfluencers = popularInfluencers;
    resultData['popularInfluencers'] = l$popularInfluencers?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$popularInfluencers = popularInfluencers;
    final l$$__typename = $__typename;
    return Object.hashAll([l$popularInfluencers, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$PopularInfluencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$popularInfluencers = popularInfluencers;
    final lOther$popularInfluencers = other.popularInfluencers;
    if (l$popularInfluencers != lOther$popularInfluencers) {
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

extension UtilityExtension$Query$PopularInfluencers
    on Query$PopularInfluencers {
  CopyWith$Query$PopularInfluencers<Query$PopularInfluencers> get copyWith =>
      CopyWith$Query$PopularInfluencers(this, (i) => i);
}

abstract class CopyWith$Query$PopularInfluencers<TRes> {
  factory CopyWith$Query$PopularInfluencers(
    Query$PopularInfluencers instance,
    TRes Function(Query$PopularInfluencers) then,
  ) = _CopyWithImpl$Query$PopularInfluencers;

  factory CopyWith$Query$PopularInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Query$PopularInfluencers;

  TRes call({
    Query$PopularInfluencers$popularInfluencers? popularInfluencers,
    String? $__typename,
  });
  CopyWith$Query$PopularInfluencers$popularInfluencers<TRes>
  get popularInfluencers;
}

class _CopyWithImpl$Query$PopularInfluencers<TRes>
    implements CopyWith$Query$PopularInfluencers<TRes> {
  _CopyWithImpl$Query$PopularInfluencers(this._instance, this._then);

  final Query$PopularInfluencers _instance;

  final TRes Function(Query$PopularInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? popularInfluencers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers(
      popularInfluencers: popularInfluencers == _undefined
          ? _instance.popularInfluencers
          : (popularInfluencers
                as Query$PopularInfluencers$popularInfluencers?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$PopularInfluencers$popularInfluencers<TRes>
  get popularInfluencers {
    final local$popularInfluencers = _instance.popularInfluencers;
    return local$popularInfluencers == null
        ? CopyWith$Query$PopularInfluencers$popularInfluencers.stub(
            _then(_instance),
          )
        : CopyWith$Query$PopularInfluencers$popularInfluencers(
            local$popularInfluencers,
            (e) => call(popularInfluencers: e),
          );
  }
}

class _CopyWithStubImpl$Query$PopularInfluencers<TRes>
    implements CopyWith$Query$PopularInfluencers<TRes> {
  _CopyWithStubImpl$Query$PopularInfluencers(this._res);

  final TRes _res;

  call({
    Query$PopularInfluencers$popularInfluencers? popularInfluencers,
    String? $__typename,
  }) => _res;

  CopyWith$Query$PopularInfluencers$popularInfluencers<TRes>
  get popularInfluencers =>
      CopyWith$Query$PopularInfluencers$popularInfluencers.stub(_res);
}

const documentNodeQueryPopularInfluencers = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'PopularInfluencers'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int')),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int')),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'categories')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'String'),
            ),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'popularInfluencers'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'categories'),
                value: VariableNode(name: NameNode(value: 'categories')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'influencers'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'username'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'user'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'fullName'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'profileImagePath'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'lastName'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'firstName'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageAssets'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageUrl'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'is_liked'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'socialMediaLinks'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'influencerId'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'bio'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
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
Query$PopularInfluencers _parserFn$Query$PopularInfluencers(
  Map<String, dynamic> data,
) => Query$PopularInfluencers.fromJson(data);
typedef OnQueryComplete$Query$PopularInfluencers =
    FutureOr<void> Function(Map<String, dynamic>?, Query$PopularInfluencers?);

class Options$Query$PopularInfluencers
    extends graphql.QueryOptions<Query$PopularInfluencers> {
  Options$Query$PopularInfluencers({
    String? operationName,
    Variables$Query$PopularInfluencers? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$PopularInfluencers? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$PopularInfluencers? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables?.toJson() ?? {},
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
                 data == null ? null : _parserFn$Query$PopularInfluencers(data),
               ),
         onError: onError,
         document: documentNodeQueryPopularInfluencers,
         parserFn: _parserFn$Query$PopularInfluencers,
       );

  final OnQueryComplete$Query$PopularInfluencers? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$PopularInfluencers
    extends graphql.WatchQueryOptions<Query$PopularInfluencers> {
  WatchOptions$Query$PopularInfluencers({
    String? operationName,
    Variables$Query$PopularInfluencers? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$PopularInfluencers? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables?.toJson() ?? {},
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryPopularInfluencers,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$PopularInfluencers,
       );
}

class FetchMoreOptions$Query$PopularInfluencers
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$PopularInfluencers({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$PopularInfluencers? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryPopularInfluencers,
       );
}

extension ClientExtension$Query$PopularInfluencers on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$PopularInfluencers>>
  query$PopularInfluencers([Options$Query$PopularInfluencers? options]) async =>
      query(options ?? Options$Query$PopularInfluencers());

  graphql.ObservableQuery<Query$PopularInfluencers>
  watchQuery$PopularInfluencers([
    WatchOptions$Query$PopularInfluencers? options,
  ]) => watchQuery(options ?? WatchOptions$Query$PopularInfluencers());

  void writeQuery$PopularInfluencers({
    required Query$PopularInfluencers data,
    Variables$Query$PopularInfluencers? variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryPopularInfluencers,
      ),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$PopularInfluencers? readQuery$PopularInfluencers({
    Variables$Query$PopularInfluencers? variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryPopularInfluencers,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$PopularInfluencers.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$PopularInfluencers>
useQuery$PopularInfluencers([Options$Query$PopularInfluencers? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$PopularInfluencers());
graphql.ObservableQuery<Query$PopularInfluencers>
useWatchQuery$PopularInfluencers([
  WatchOptions$Query$PopularInfluencers? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$PopularInfluencers(),
);

class Query$PopularInfluencers$Widget
    extends graphql_flutter.Query<Query$PopularInfluencers> {
  Query$PopularInfluencers$Widget({
    widgets.Key? key,
    Options$Query$PopularInfluencers? options,
    required graphql_flutter.QueryBuilder<Query$PopularInfluencers> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$PopularInfluencers(),
         builder: builder,
       );
}

class Query$PopularInfluencers$popularInfluencers {
  Query$PopularInfluencers$popularInfluencers({
    required this.success,
    this.message,
    this.influencers,
    required this.pagination,
    this.$__typename = 'PopularInfluencersResponse',
  });

  factory Query$PopularInfluencers$popularInfluencers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$influencers = json['influencers'];
    final l$pagination = json['pagination'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers(
      success: l$success as bool,
      message: l$message as String?,
      influencers: (l$influencers as List<dynamic>?)
          ?.map(
            (e) =>
                Query$PopularInfluencers$popularInfluencers$influencers.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      pagination:
          Query$PopularInfluencers$popularInfluencers$pagination.fromJson(
            l$pagination as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String? message;

  final List<Query$PopularInfluencers$popularInfluencers$influencers>?
  influencers;

  final Query$PopularInfluencers$popularInfluencers$pagination pagination;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$influencers = influencers;
    resultData['influencers'] = l$influencers?.map((e) => e.toJson()).toList();
    final l$pagination = pagination;
    resultData['pagination'] = l$pagination.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$influencers = influencers;
    final l$pagination = pagination;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      if (l$influencers == null) null else Object.hashAll(l$influencers.map((v) => v)),
      l$pagination,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$PopularInfluencers$popularInfluencers ||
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
    final l$influencers = influencers;
    final lOther$influencers = other.influencers;
    if (l$influencers != null && lOther$influencers != null) {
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
    } else if (l$influencers != lOther$influencers) {
      return false;
    }
    final l$pagination = pagination;
    final lOther$pagination = other.pagination;
    if (l$pagination != lOther$pagination) {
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers
    on Query$PopularInfluencers$popularInfluencers {
  CopyWith$Query$PopularInfluencers$popularInfluencers<
    Query$PopularInfluencers$popularInfluencers
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers(this, (i) => i);
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers<TRes> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers(
    Query$PopularInfluencers$popularInfluencers instance,
    TRes Function(Query$PopularInfluencers$popularInfluencers) then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers;

  TRes call({
    bool? success,
    String? message,
    List<Query$PopularInfluencers$popularInfluencers$influencers>? influencers,
    Query$PopularInfluencers$popularInfluencers$pagination? pagination,
    String? $__typename,
  });
  TRes influencers(
    Iterable<Query$PopularInfluencers$popularInfluencers$influencers>? Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<
          Query$PopularInfluencers$popularInfluencers$influencers
        >
      >?,
    )
    fn,
  );
  CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<TRes>
  get pagination;
}

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers<TRes>
    implements CopyWith$Query$PopularInfluencers$popularInfluencers<TRes> {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers _instance;

  final TRes Function(Query$PopularInfluencers$popularInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? influencers = _undefined,
    Object? pagination = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers$popularInfluencers(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined ? _instance.message : (message as String?),
      influencers: influencers == _undefined
          ? _instance.influencers
          : (influencers
                as List<
                  Query$PopularInfluencers$popularInfluencers$influencers
                >?),
      pagination: pagination == _undefined || pagination == null
          ? _instance.pagination
          : (pagination
                as Query$PopularInfluencers$popularInfluencers$pagination),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes influencers(
    Iterable<Query$PopularInfluencers$popularInfluencers$influencers>? Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<
          Query$PopularInfluencers$popularInfluencers$influencers
        >
      >?,
    )
    fn,
  ) => call(
    influencers: fn(
      _instance.influencers?.map(
        (e) => CopyWith$Query$PopularInfluencers$popularInfluencers$influencers(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<TRes>
  get pagination {
    final local$pagination = _instance.pagination;
    return CopyWith$Query$PopularInfluencers$popularInfluencers$pagination(
      local$pagination,
      (e) => call(pagination: e),
    );
  }
}

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers<TRes>
    implements CopyWith$Query$PopularInfluencers$popularInfluencers<TRes> {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    List<Query$PopularInfluencers$popularInfluencers$influencers>? influencers,
    Query$PopularInfluencers$popularInfluencers$pagination? pagination,
    String? $__typename,
  }) => _res;

  influencers(fn) => _res;

  CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<TRes>
  get pagination =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$pagination.stub(
        _res,
      );
}

class Query$PopularInfluencers$popularInfluencers$influencers {
  Query$PopularInfluencers$popularInfluencers$influencers({
    this.username,
    this.user,
    this.firstName,
    this.displayName,
    required this.id,
    this.imageAssets,
    this.is_liked,
    this.lastName,
    this.socialMediaLinks,
    this.bio,
    this.$__typename = 'Influencer',
  });

  factory Query$PopularInfluencers$popularInfluencers$influencers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$username = json['username'];
    final l$user = json['user'];
    final l$firstName = json['firstName'];
    final l$displayName = json['displayName'];
    final l$id = json['id'];
    final l$imageAssets = json['imageAssets'];
    final l$is_liked = json['is_liked'];
    final l$lastName = json['lastName'];
    final l$socialMediaLinks = json['socialMediaLinks'];
    final l$bio = json['bio'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers$influencers(
      username: l$username as String?,
      user: l$user == null
          ? null
          : Query$PopularInfluencers$popularInfluencers$influencers$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      firstName: l$firstName as String?,
      displayName: l$displayName as String?,
      id: l$id as String,
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) =>
                Query$PopularInfluencers$popularInfluencers$influencers$imageAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      is_liked: l$is_liked as bool?,
      lastName: l$lastName as String?,
      socialMediaLinks: (l$socialMediaLinks as List<dynamic>?)
          ?.map(
            (e) =>
                Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      bio: l$bio as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? username;

  final Query$PopularInfluencers$popularInfluencers$influencers$user? user;

  final String? firstName;

  final String? displayName;

  final String id;

  final List<
    Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
  >?
  imageAssets;

  final bool? is_liked;

  final String? lastName;

  final List<
    Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
  >?
  socialMediaLinks;

  final String? bio;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$username = username;
    resultData['username'] = l$username;
    final l$user = user;
    resultData['user'] = l$user?.toJson();
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$id = id;
    resultData['id'] = l$id;
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets?.map((e) => e.toJson()).toList();
    final l$is_liked = is_liked;
    resultData['is_liked'] = l$is_liked;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$socialMediaLinks = socialMediaLinks;
    resultData['socialMediaLinks'] = l$socialMediaLinks
        ?.map((e) => e.toJson())
        .toList();
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$username = username;
    final l$user = user;
    final l$firstName = firstName;
    final l$displayName = displayName;
    final l$id = id;
    final l$imageAssets = imageAssets;
    final l$is_liked = is_liked;
    final l$lastName = lastName;
    final l$socialMediaLinks = socialMediaLinks;
    final l$bio = bio;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$username,
      l$user,
      l$firstName,
      l$displayName,
      l$id,
      if (l$imageAssets == null) null else Object.hashAll(l$imageAssets.map((v) => v)),
      l$is_liked,
      l$lastName,
      if (l$socialMediaLinks == null) null else Object.hashAll(l$socialMediaLinks.map((v) => v)),
      l$bio,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$PopularInfluencers$popularInfluencers$influencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets != null && lOther$imageAssets != null) {
      if (l$imageAssets.length != lOther$imageAssets.length) {
        return false;
      }
      for (var i = 0; i < l$imageAssets.length; i++) {
        final l$imageAssets$entry = l$imageAssets[i];
        final lOther$imageAssets$entry = lOther$imageAssets[i];
        if (l$imageAssets$entry != lOther$imageAssets$entry) {
          return false;
        }
      }
    } else if (l$imageAssets != lOther$imageAssets) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$socialMediaLinks = socialMediaLinks;
    final lOther$socialMediaLinks = other.socialMediaLinks;
    if (l$socialMediaLinks != null && lOther$socialMediaLinks != null) {
      if (l$socialMediaLinks.length != lOther$socialMediaLinks.length) {
        return false;
      }
      for (var i = 0; i < l$socialMediaLinks.length; i++) {
        final l$socialMediaLinks$entry = l$socialMediaLinks[i];
        final lOther$socialMediaLinks$entry = lOther$socialMediaLinks[i];
        if (l$socialMediaLinks$entry != lOther$socialMediaLinks$entry) {
          return false;
        }
      }
    } else if (l$socialMediaLinks != lOther$socialMediaLinks) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (l$bio != lOther$bio) {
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers$influencers
    on Query$PopularInfluencers$popularInfluencers$influencers {
  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<
    Query$PopularInfluencers$popularInfluencers$influencers
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$influencers(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<
  TRes
> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers(
    Query$PopularInfluencers$popularInfluencers$influencers instance,
    TRes Function(Query$PopularInfluencers$popularInfluencers$influencers) then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers;

  TRes call({
    String? username,
    Query$PopularInfluencers$popularInfluencers$influencers$user? user,
    String? firstName,
    String? displayName,
    String? id,
    List<Query$PopularInfluencers$popularInfluencers$influencers$imageAssets>?
    imageAssets,
    bool? is_liked,
    String? lastName,
    List<
      Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    >?
    socialMediaLinks,
    String? bio,
    String? $__typename,
  });
  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<TRes>
  get user;
  TRes imageAssets(
    Iterable<
      Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
    >?
    Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
          Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
        >
      >?,
    )
    fn,
  );
  TRes socialMediaLinks(
    Iterable<
      Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    >?
    Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
          Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
        >
      >?,
    )
    fn,
  );
}

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<TRes> {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers$influencers _instance;

  final TRes Function(Query$PopularInfluencers$popularInfluencers$influencers)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? username = _undefined,
    Object? user = _undefined,
    Object? firstName = _undefined,
    Object? displayName = _undefined,
    Object? id = _undefined,
    Object? imageAssets = _undefined,
    Object? is_liked = _undefined,
    Object? lastName = _undefined,
    Object? socialMediaLinks = _undefined,
    Object? bio = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers$popularInfluencers$influencers(
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      user: user == _undefined
          ? _instance.user
          : (user
                as Query$PopularInfluencers$popularInfluencers$influencers$user?),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      imageAssets: imageAssets == _undefined
          ? _instance.imageAssets
          : (imageAssets
                as List<
                  Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
                >?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      socialMediaLinks: socialMediaLinks == _undefined
          ? _instance.socialMediaLinks
          : (socialMediaLinks
                as List<
                  Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
                >?),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<TRes>
  get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user.stub(
            _then(_instance),
          )
        : CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user(
            local$user,
            (e) => call(user: e),
          );
  }

  TRes imageAssets(
    Iterable<
      Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
    >?
    Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
          Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
        >
      >?,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets?.map(
        (e) =>
            CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  TRes socialMediaLinks(
    Iterable<
      Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    >?
    Function(
      Iterable<
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
          Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
        >
      >?,
    )
    fn,
  ) => call(
    socialMediaLinks: fn(
      _instance.socialMediaLinks?.map(
        (e) =>
            CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers<TRes> {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers(
    this._res,
  );

  final TRes _res;

  call({
    String? username,
    Query$PopularInfluencers$popularInfluencers$influencers$user? user,
    String? firstName,
    String? displayName,
    String? id,
    List<Query$PopularInfluencers$popularInfluencers$influencers$imageAssets>?
    imageAssets,
    bool? is_liked,
    String? lastName,
    List<
      Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    >?
    socialMediaLinks,
    String? bio,
    String? $__typename,
  }) => _res;

  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<TRes>
  get user =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user.stub(
        _res,
      );

  imageAssets(fn) => _res;

  socialMediaLinks(fn) => _res;
}

class Query$PopularInfluencers$popularInfluencers$influencers$user {
  Query$PopularInfluencers$popularInfluencers$influencers$user({
    required this.id,
    this.fullName,
    this.profileImagePath,
    this.lastName,
    this.firstName,
    this.$__typename = 'User',
  });

  factory Query$PopularInfluencers$popularInfluencers$influencers$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$fullName = json['fullName'];
    final l$profileImagePath = json['profileImagePath'];
    final l$lastName = json['lastName'];
    final l$firstName = json['firstName'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers$influencers$user(
      id: l$id as String,
      fullName: l$fullName as String?,
      profileImagePath: l$profileImagePath as String?,
      lastName: l$lastName as String?,
      firstName: l$firstName as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? fullName;

  final String? profileImagePath;

  final String? lastName;

  final String? firstName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$profileImagePath = profileImagePath;
    resultData['profileImagePath'] = l$profileImagePath;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$fullName = fullName;
    final l$profileImagePath = profileImagePath;
    final l$lastName = lastName;
    final l$firstName = firstName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$fullName,
      l$profileImagePath,
      l$lastName,
      l$firstName,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$PopularInfluencers$popularInfluencers$influencers$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$profileImagePath = profileImagePath;
    final lOther$profileImagePath = other.profileImagePath;
    if (l$profileImagePath != lOther$profileImagePath) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers$influencers$user
    on Query$PopularInfluencers$popularInfluencers$influencers$user {
  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<
    Query$PopularInfluencers$popularInfluencers$influencers$user
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<
  TRes
> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user(
    Query$PopularInfluencers$popularInfluencers$influencers$user instance,
    TRes Function(Query$PopularInfluencers$popularInfluencers$influencers$user)
    then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$user;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$user;

  TRes call({
    String? id,
    String? fullName,
    String? profileImagePath,
    String? lastName,
    String? firstName,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$user<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<
          TRes
        > {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$user(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers$influencers$user _instance;

  final TRes Function(
    Query$PopularInfluencers$popularInfluencers$influencers$user,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? fullName = _undefined,
    Object? profileImagePath = _undefined,
    Object? lastName = _undefined,
    Object? firstName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers$popularInfluencers$influencers$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      fullName: fullName == _undefined
          ? _instance.fullName
          : (fullName as String?),
      profileImagePath: profileImagePath == _undefined
          ? _instance.profileImagePath
          : (profileImagePath as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$user<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$user<
          TRes
        > {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$user(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? fullName,
    String? profileImagePath,
    String? lastName,
    String? firstName,
    String? $__typename,
  }) => _res;
}

class Query$PopularInfluencers$popularInfluencers$influencers$imageAssets {
  Query$PopularInfluencers$popularInfluencers$influencers$imageAssets({
    required this.id,
    required this.imageUrl,
    this.$__typename = 'ImageAsset',
  });

  factory Query$PopularInfluencers$popularInfluencers$influencers$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$imageUrl = json['imageUrl'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
      id: l$id as String,
      imageUrl: l$imageUrl as String,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String imageUrl;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$imageUrl = imageUrl;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$imageUrl, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$PopularInfluencers$popularInfluencers$influencers$imageAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
    on Query$PopularInfluencers$popularInfluencers$influencers$imageAssets {
  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
    Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
  TRes
> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
    Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
    instance,
    TRes Function(
      Query$PopularInfluencers$popularInfluencers$influencers$imageAssets,
    )
    then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets;

  TRes call({String? id, String? imageUrl, String? $__typename});
}

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
          TRes
        > {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers$influencers$imageAssets
  _instance;

  final TRes Function(
    Query$PopularInfluencers$popularInfluencers$influencers$imageAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? imageUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      imageUrl: imageUrl == _undefined || imageUrl == null
          ? _instance.imageUrl
          : (imageUrl as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$imageAssets(
    this._res,
  );

  final TRes _res;

  call({String? id, String? imageUrl, String? $__typename}) => _res;
}

class Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks {
  Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks({
    required this.id,
    required this.influencerId,
    this.$__typename = 'SocialMediaLink',
  });

  factory Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
      id: l$id as String,
      influencerId: l$influencerId as String,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String influencerId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$influencerId, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    on Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks {
  CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
    Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
  TRes
> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
    Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
    instance,
    TRes Function(
      Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks,
    )
    then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks;

  TRes call({String? id, String? influencerId, String? $__typename});
}

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
          TRes
        > {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks
  _instance;

  final TRes Function(
    Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks<
          TRes
        > {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$influencers$socialMediaLinks(
    this._res,
  );

  final TRes _res;

  call({String? id, String? influencerId, String? $__typename}) => _res;
}

class Query$PopularInfluencers$popularInfluencers$pagination {
  Query$PopularInfluencers$popularInfluencers$pagination({
    required this.page,
    required this.limit,
    required this.totalItems,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPreviousPage,
    this.$__typename = 'Pagination',
  });

  factory Query$PopularInfluencers$popularInfluencers$pagination.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$page = json['page'];
    final l$limit = json['limit'];
    final l$totalItems = json['totalItems'];
    final l$totalPages = json['totalPages'];
    final l$hasNextPage = json['hasNextPage'];
    final l$hasPreviousPage = json['hasPreviousPage'];
    final l$$__typename = json['__typename'];
    return Query$PopularInfluencers$popularInfluencers$pagination(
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
    if (other is! Query$PopularInfluencers$popularInfluencers$pagination ||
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

extension UtilityExtension$Query$PopularInfluencers$popularInfluencers$pagination
    on Query$PopularInfluencers$popularInfluencers$pagination {
  CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<
    Query$PopularInfluencers$popularInfluencers$pagination
  >
  get copyWith =>
      CopyWith$Query$PopularInfluencers$popularInfluencers$pagination(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<
  TRes
> {
  factory CopyWith$Query$PopularInfluencers$popularInfluencers$pagination(
    Query$PopularInfluencers$popularInfluencers$pagination instance,
    TRes Function(Query$PopularInfluencers$popularInfluencers$pagination) then,
  ) = _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$pagination;

  factory CopyWith$Query$PopularInfluencers$popularInfluencers$pagination.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$pagination;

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

class _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$pagination<TRes>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<TRes> {
  _CopyWithImpl$Query$PopularInfluencers$popularInfluencers$pagination(
    this._instance,
    this._then,
  );

  final Query$PopularInfluencers$popularInfluencers$pagination _instance;

  final TRes Function(Query$PopularInfluencers$popularInfluencers$pagination)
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
    Query$PopularInfluencers$popularInfluencers$pagination(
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

class _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$pagination<
  TRes
>
    implements
        CopyWith$Query$PopularInfluencers$popularInfluencers$pagination<TRes> {
  _CopyWithStubImpl$Query$PopularInfluencers$popularInfluencers$pagination(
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
