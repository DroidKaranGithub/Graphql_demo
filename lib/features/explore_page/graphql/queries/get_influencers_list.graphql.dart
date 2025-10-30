import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/explore_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetInfluencers {
  factory Variables$Query$GetInfluencers({
    Input$PaginationInput? pagination,
    List<String?>? categories,
  }) => Variables$Query$GetInfluencers._({
    if (pagination != null) 'pagination': pagination,
    if (categories != null) 'categories': categories,
  });

  Variables$Query$GetInfluencers._(this._$data);

  factory Variables$Query$GetInfluencers.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('pagination')) {
      final l$pagination = data['pagination'];
      result$data['pagination'] = l$pagination == null
          ? null
          : Input$PaginationInput.fromJson(
              l$pagination as Map<String, dynamic>,
            );
    }
    if (data.containsKey('categories')) {
      final l$categories = data['categories'];
      result$data['categories'] = (l$categories as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList();
    }
    return Variables$Query$GetInfluencers._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$PaginationInput? get pagination =>
      _$data['pagination'] as Input$PaginationInput?;

  List<String?>? get categories => _$data['categories'] as List<String?>?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('pagination')) {
      final l$pagination = pagination;
      result$data['pagination'] = l$pagination?.toJson();
    }
    if (_$data.containsKey('categories')) {
      final l$categories = categories;
      result$data['categories'] = l$categories?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetInfluencers<Variables$Query$GetInfluencers>
  get copyWith => CopyWith$Variables$Query$GetInfluencers(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetInfluencers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pagination = pagination;
    final lOther$pagination = other.pagination;
    if (_$data.containsKey('pagination') !=
        other._$data.containsKey('pagination')) {
      return false;
    }
    if (l$pagination != lOther$pagination) {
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
    final l$pagination = pagination;
    final l$categories = categories;
    return Object.hashAll([
      if (_$data.containsKey('pagination')) l$pagination else const {},
      if (_$data.containsKey('categories')) l$categories == null
                ? null
                : Object.hashAll(l$categories.map((v) => v)) else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetInfluencers<TRes> {
  factory CopyWith$Variables$Query$GetInfluencers(
    Variables$Query$GetInfluencers instance,
    TRes Function(Variables$Query$GetInfluencers) then,
  ) = _CopyWithImpl$Variables$Query$GetInfluencers;

  factory CopyWith$Variables$Query$GetInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetInfluencers;

  TRes call({Input$PaginationInput? pagination, List<String?>? categories});
}

class _CopyWithImpl$Variables$Query$GetInfluencers<TRes>
    implements CopyWith$Variables$Query$GetInfluencers<TRes> {
  _CopyWithImpl$Variables$Query$GetInfluencers(this._instance, this._then);

  final Variables$Query$GetInfluencers _instance;

  final TRes Function(Variables$Query$GetInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pagination = _undefined,
    Object? categories = _undefined,
  }) => _then(
    Variables$Query$GetInfluencers._({
      ..._instance._$data,
      if (pagination != _undefined)
        'pagination': (pagination as Input$PaginationInput?),
      if (categories != _undefined)
        'categories': (categories as List<String?>?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetInfluencers<TRes>
    implements CopyWith$Variables$Query$GetInfluencers<TRes> {
  _CopyWithStubImpl$Variables$Query$GetInfluencers(this._res);

  final TRes _res;

  call({Input$PaginationInput? pagination, List<String?>? categories}) => _res;
}

class Query$GetInfluencers {
  Query$GetInfluencers({this.getInfluencers, this.$__typename = 'Query'});

  factory Query$GetInfluencers.fromJson(Map<String, dynamic> json) {
    final l$getInfluencers = json['getInfluencers'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencers(
      getInfluencers: (l$getInfluencers as List<dynamic>?)
          ?.map(
            (e) => Query$GetInfluencers$getInfluencers.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<Query$GetInfluencers$getInfluencers>? getInfluencers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getInfluencers = getInfluencers;
    resultData['getInfluencers'] = l$getInfluencers
        ?.map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getInfluencers = getInfluencers;
    final l$$__typename = $__typename;
    return Object.hashAll([
      if (l$getInfluencers == null) null else Object.hashAll(l$getInfluencers.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencers || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getInfluencers = getInfluencers;
    final lOther$getInfluencers = other.getInfluencers;
    if (l$getInfluencers != null && lOther$getInfluencers != null) {
      if (l$getInfluencers.length != lOther$getInfluencers.length) {
        return false;
      }
      for (var i = 0; i < l$getInfluencers.length; i++) {
        final l$getInfluencers$entry = l$getInfluencers[i];
        final lOther$getInfluencers$entry = lOther$getInfluencers[i];
        if (l$getInfluencers$entry != lOther$getInfluencers$entry) {
          return false;
        }
      }
    } else if (l$getInfluencers != lOther$getInfluencers) {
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

extension UtilityExtension$Query$GetInfluencers on Query$GetInfluencers {
  CopyWith$Query$GetInfluencers<Query$GetInfluencers> get copyWith =>
      CopyWith$Query$GetInfluencers(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencers<TRes> {
  factory CopyWith$Query$GetInfluencers(
    Query$GetInfluencers instance,
    TRes Function(Query$GetInfluencers) then,
  ) = _CopyWithImpl$Query$GetInfluencers;

  factory CopyWith$Query$GetInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Query$GetInfluencers;

  TRes call({
    List<Query$GetInfluencers$getInfluencers>? getInfluencers,
    String? $__typename,
  });
  TRes getInfluencers(
    Iterable<Query$GetInfluencers$getInfluencers>? Function(
      Iterable<
        CopyWith$Query$GetInfluencers$getInfluencers<
          Query$GetInfluencers$getInfluencers
        >
      >?,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetInfluencers<TRes>
    implements CopyWith$Query$GetInfluencers<TRes> {
  _CopyWithImpl$Query$GetInfluencers(this._instance, this._then);

  final Query$GetInfluencers _instance;

  final TRes Function(Query$GetInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getInfluencers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencers(
      getInfluencers: getInfluencers == _undefined
          ? _instance.getInfluencers
          : (getInfluencers as List<Query$GetInfluencers$getInfluencers>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getInfluencers(
    Iterable<Query$GetInfluencers$getInfluencers>? Function(
      Iterable<
        CopyWith$Query$GetInfluencers$getInfluencers<
          Query$GetInfluencers$getInfluencers
        >
      >?,
    )
    fn,
  ) => call(
    getInfluencers: fn(
      _instance.getInfluencers?.map(
        (e) => CopyWith$Query$GetInfluencers$getInfluencers(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$GetInfluencers<TRes>
    implements CopyWith$Query$GetInfluencers<TRes> {
  _CopyWithStubImpl$Query$GetInfluencers(this._res);

  final TRes _res;

  call({
    List<Query$GetInfluencers$getInfluencers>? getInfluencers,
    String? $__typename,
  }) => _res;

  getInfluencers(fn) => _res;
}

const documentNodeQueryGetInfluencers = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetInfluencers'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'pagination')),
          type: NamedTypeNode(
            name: NameNode(value: 'PaginationInput'),
          ),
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
            name: NameNode(value: 'getInfluencers'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'pagination'),
                value: VariableNode(name: NameNode(value: 'pagination')),
              ),
              ArgumentNode(
                name: NameNode(value: 'categories'),
                value: VariableNode(name: NameNode(value: 'categories')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'firstName'),
                ),
                FieldNode(
                  name: NameNode(value: 'displayName'),
                ),
                FieldNode(
                  name: NameNode(value: 'username'),
                ),
                FieldNode(
                  name: NameNode(value: 'lastName'),
                ),
                FieldNode(
                  name: NameNode(value: 'bio'),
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
                  name: NameNode(value: 'isVerified'),
                ),
                FieldNode(
                  name: NameNode(value: 'is_liked'),
                ),
                FieldNode(
                  name: NameNode(value: 'phoneNumber'),
                ),
                FieldNode(
                  name: NameNode(value: 'status'),
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'fullName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImagePath'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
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
Query$GetInfluencers _parserFn$Query$GetInfluencers(
  Map<String, dynamic> data,
) => Query$GetInfluencers.fromJson(data);
typedef OnQueryComplete$Query$GetInfluencers =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetInfluencers?);

class Options$Query$GetInfluencers
    extends graphql.QueryOptions<Query$GetInfluencers> {
  Options$Query$GetInfluencers({
    String? operationName,
    Variables$Query$GetInfluencers? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencers? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetInfluencers? onComplete,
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
                 data == null ? null : _parserFn$Query$GetInfluencers(data),
               ),
         onError: onError,
         document: documentNodeQueryGetInfluencers,
         parserFn: _parserFn$Query$GetInfluencers,
       );

  final OnQueryComplete$Query$GetInfluencers? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetInfluencers
    extends graphql.WatchQueryOptions<Query$GetInfluencers> {
  WatchOptions$Query$GetInfluencers({
    String? operationName,
    Variables$Query$GetInfluencers? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencers? typedOptimisticResult,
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
         document: documentNodeQueryGetInfluencers,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetInfluencers,
       );
}

class FetchMoreOptions$Query$GetInfluencers extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetInfluencers({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetInfluencers? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetInfluencers,
       );
}

extension ClientExtension$Query$GetInfluencers on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetInfluencers>> query$GetInfluencers([
    Options$Query$GetInfluencers? options,
  ]) async => query(options ?? Options$Query$GetInfluencers());

  graphql.ObservableQuery<Query$GetInfluencers> watchQuery$GetInfluencers([
    WatchOptions$Query$GetInfluencers? options,
  ]) => watchQuery(options ?? WatchOptions$Query$GetInfluencers());

  void writeQuery$GetInfluencers({
    required Query$GetInfluencers data,
    Variables$Query$GetInfluencers? variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetInfluencers),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetInfluencers? readQuery$GetInfluencers({
    Variables$Query$GetInfluencers? variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetInfluencers),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetInfluencers.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetInfluencers> useQuery$GetInfluencers([
  Options$Query$GetInfluencers? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$GetInfluencers());
graphql.ObservableQuery<Query$GetInfluencers> useWatchQuery$GetInfluencers([
  WatchOptions$Query$GetInfluencers? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetInfluencers(),
);

class Query$GetInfluencers$Widget
    extends graphql_flutter.Query<Query$GetInfluencers> {
  Query$GetInfluencers$Widget({
    widgets.Key? key,
    Options$Query$GetInfluencers? options,
    required graphql_flutter.QueryBuilder<Query$GetInfluencers> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetInfluencers(),
         builder: builder,
       );
}

class Query$GetInfluencers$getInfluencers {
  Query$GetInfluencers$getInfluencers({
    required this.id,
    this.firstName,
    this.displayName,
    this.username,
    this.lastName,
    this.bio,
    this.imageAssets,
    this.isVerified,
    this.is_liked,
    this.phoneNumber,
    this.status,
    this.user,
    this.$__typename = 'Influencer',
  });

  factory Query$GetInfluencers$getInfluencers.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$displayName = json['displayName'];
    final l$username = json['username'];
    final l$lastName = json['lastName'];
    final l$bio = json['bio'];
    final l$imageAssets = json['imageAssets'];
    final l$isVerified = json['isVerified'];
    final l$is_liked = json['is_liked'];
    final l$phoneNumber = json['phoneNumber'];
    final l$status = json['status'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencers$getInfluencers(
      id: l$id as String,
      firstName: l$firstName as String?,
      displayName: l$displayName as String?,
      username: l$username as String?,
      lastName: l$lastName as String?,
      bio: l$bio as String?,
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) => Query$GetInfluencers$getInfluencers$imageAssets.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      isVerified: l$isVerified as bool?,
      is_liked: l$is_liked as bool?,
      phoneNumber: l$phoneNumber as String?,
      status: l$status as String?,
      user: l$user == null
          ? null
          : Query$GetInfluencers$getInfluencers$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? firstName;

  final String? displayName;

  final String? username;

  final String? lastName;

  final String? bio;

  final List<Query$GetInfluencers$getInfluencers$imageAssets>? imageAssets;

  final bool? isVerified;

  final bool? is_liked;

  final String? phoneNumber;

  final String? status;

  final Query$GetInfluencers$getInfluencers$user? user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$username = username;
    resultData['username'] = l$username;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets?.map((e) => e.toJson()).toList();
    final l$isVerified = isVerified;
    resultData['isVerified'] = l$isVerified;
    final l$is_liked = is_liked;
    resultData['is_liked'] = l$is_liked;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$status = status;
    resultData['status'] = l$status;
    final l$user = user;
    resultData['user'] = l$user?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$displayName = displayName;
    final l$username = username;
    final l$lastName = lastName;
    final l$bio = bio;
    final l$imageAssets = imageAssets;
    final l$isVerified = isVerified;
    final l$is_liked = is_liked;
    final l$phoneNumber = phoneNumber;
    final l$status = status;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$displayName,
      l$username,
      l$lastName,
      l$bio,
      if (l$imageAssets == null) null else Object.hashAll(l$imageAssets.map((v) => v)),
      l$isVerified,
      l$is_liked,
      l$phoneNumber,
      l$status,
      l$user,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencers$getInfluencers ||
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
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (l$bio != lOther$bio) {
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
    final l$isVerified = isVerified;
    final lOther$isVerified = other.isVerified;
    if (l$isVerified != lOther$isVerified) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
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

extension UtilityExtension$Query$GetInfluencers$getInfluencers
    on Query$GetInfluencers$getInfluencers {
  CopyWith$Query$GetInfluencers$getInfluencers<
    Query$GetInfluencers$getInfluencers
  >
  get copyWith => CopyWith$Query$GetInfluencers$getInfluencers(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencers$getInfluencers<TRes> {
  factory CopyWith$Query$GetInfluencers$getInfluencers(
    Query$GetInfluencers$getInfluencers instance,
    TRes Function(Query$GetInfluencers$getInfluencers) then,
  ) = _CopyWithImpl$Query$GetInfluencers$getInfluencers;

  factory CopyWith$Query$GetInfluencers$getInfluencers.stub(TRes res) =
      _CopyWithStubImpl$Query$GetInfluencers$getInfluencers;

  TRes call({
    String? id,
    String? firstName,
    String? displayName,
    String? username,
    String? lastName,
    String? bio,
    List<Query$GetInfluencers$getInfluencers$imageAssets>? imageAssets,
    bool? isVerified,
    bool? is_liked,
    String? phoneNumber,
    String? status,
    Query$GetInfluencers$getInfluencers$user? user,
    String? $__typename,
  });
  TRes imageAssets(
    Iterable<Query$GetInfluencers$getInfluencers$imageAssets>? Function(
      Iterable<
        CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<
          Query$GetInfluencers$getInfluencers$imageAssets
        >
      >?,
    )
    fn,
  );
  CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> get user;
}

class _CopyWithImpl$Query$GetInfluencers$getInfluencers<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers<TRes> {
  _CopyWithImpl$Query$GetInfluencers$getInfluencers(this._instance, this._then);

  final Query$GetInfluencers$getInfluencers _instance;

  final TRes Function(Query$GetInfluencers$getInfluencers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? displayName = _undefined,
    Object? username = _undefined,
    Object? lastName = _undefined,
    Object? bio = _undefined,
    Object? imageAssets = _undefined,
    Object? isVerified = _undefined,
    Object? is_liked = _undefined,
    Object? phoneNumber = _undefined,
    Object? status = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencers$getInfluencers(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      imageAssets: imageAssets == _undefined
          ? _instance.imageAssets
          : (imageAssets
                as List<Query$GetInfluencers$getInfluencers$imageAssets>?),
      isVerified: isVerified == _undefined
          ? _instance.isVerified
          : (isVerified as bool?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      status: status == _undefined ? _instance.status : (status as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Query$GetInfluencers$getInfluencers$user?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes imageAssets(
    Iterable<Query$GetInfluencers$getInfluencers$imageAssets>? Function(
      Iterable<
        CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<
          Query$GetInfluencers$getInfluencers$imageAssets
        >
      >?,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets?.map(
        (e) => CopyWith$Query$GetInfluencers$getInfluencers$imageAssets(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Query$GetInfluencers$getInfluencers$user.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetInfluencers$getInfluencers$user(
            local$user,
            (e) => call(user: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetInfluencers$getInfluencers<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers<TRes> {
  _CopyWithStubImpl$Query$GetInfluencers$getInfluencers(this._res);

  final TRes _res;

  call({
    String? id,
    String? firstName,
    String? displayName,
    String? username,
    String? lastName,
    String? bio,
    List<Query$GetInfluencers$getInfluencers$imageAssets>? imageAssets,
    bool? isVerified,
    bool? is_liked,
    String? phoneNumber,
    String? status,
    Query$GetInfluencers$getInfluencers$user? user,
    String? $__typename,
  }) => _res;

  imageAssets(fn) => _res;

  CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> get user =>
      CopyWith$Query$GetInfluencers$getInfluencers$user.stub(_res);
}

class Query$GetInfluencers$getInfluencers$imageAssets {
  Query$GetInfluencers$getInfluencers$imageAssets({
    required this.id,
    required this.imageUrl,
    this.$__typename = 'ImageAsset',
  });

  factory Query$GetInfluencers$getInfluencers$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$imageUrl = json['imageUrl'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencers$getInfluencers$imageAssets(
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
    if (other is! Query$GetInfluencers$getInfluencers$imageAssets ||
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

extension UtilityExtension$Query$GetInfluencers$getInfluencers$imageAssets
    on Query$GetInfluencers$getInfluencers$imageAssets {
  CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<
    Query$GetInfluencers$getInfluencers$imageAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencers$getInfluencers$imageAssets(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<TRes> {
  factory CopyWith$Query$GetInfluencers$getInfluencers$imageAssets(
    Query$GetInfluencers$getInfluencers$imageAssets instance,
    TRes Function(Query$GetInfluencers$getInfluencers$imageAssets) then,
  ) = _CopyWithImpl$Query$GetInfluencers$getInfluencers$imageAssets;

  factory CopyWith$Query$GetInfluencers$getInfluencers$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$imageAssets;

  TRes call({String? id, String? imageUrl, String? $__typename});
}

class _CopyWithImpl$Query$GetInfluencers$getInfluencers$imageAssets<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<TRes> {
  _CopyWithImpl$Query$GetInfluencers$getInfluencers$imageAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencers$getInfluencers$imageAssets _instance;

  final TRes Function(Query$GetInfluencers$getInfluencers$imageAssets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? imageUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencers$getInfluencers$imageAssets(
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

class _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$imageAssets<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers$imageAssets<TRes> {
  _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$imageAssets(this._res);

  final TRes _res;

  call({String? id, String? imageUrl, String? $__typename}) => _res;
}

class Query$GetInfluencers$getInfluencers$user {
  Query$GetInfluencers$getInfluencers$user({
    this.fullName,
    this.profileImagePath,
    required this.id,
    this.$__typename = 'User',
  });

  factory Query$GetInfluencers$getInfluencers$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fullName = json['fullName'];
    final l$profileImagePath = json['profileImagePath'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencers$getInfluencers$user(
      fullName: l$fullName as String?,
      profileImagePath: l$profileImagePath as String?,
      id: l$id as String,
      $__typename: l$$__typename as String,
    );
  }

  final String? fullName;

  final String? profileImagePath;

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$profileImagePath = profileImagePath;
    resultData['profileImagePath'] = l$profileImagePath;
    final l$id = id;
    resultData['id'] = l$id;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$fullName = fullName;
    final l$profileImagePath = profileImagePath;
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$fullName,
      l$profileImagePath,
      l$id,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencers$getInfluencers$user ||
        runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$GetInfluencers$getInfluencers$user
    on Query$GetInfluencers$getInfluencers$user {
  CopyWith$Query$GetInfluencers$getInfluencers$user<
    Query$GetInfluencers$getInfluencers$user
  >
  get copyWith =>
      CopyWith$Query$GetInfluencers$getInfluencers$user(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> {
  factory CopyWith$Query$GetInfluencers$getInfluencers$user(
    Query$GetInfluencers$getInfluencers$user instance,
    TRes Function(Query$GetInfluencers$getInfluencers$user) then,
  ) = _CopyWithImpl$Query$GetInfluencers$getInfluencers$user;

  factory CopyWith$Query$GetInfluencers$getInfluencers$user.stub(TRes res) =
      _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$user;

  TRes call({
    String? fullName,
    String? profileImagePath,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencers$getInfluencers$user<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> {
  _CopyWithImpl$Query$GetInfluencers$getInfluencers$user(
    this._instance,
    this._then,
  );

  final Query$GetInfluencers$getInfluencers$user _instance;

  final TRes Function(Query$GetInfluencers$getInfluencers$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fullName = _undefined,
    Object? profileImagePath = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencers$getInfluencers$user(
      fullName: fullName == _undefined
          ? _instance.fullName
          : (fullName as String?),
      profileImagePath: profileImagePath == _undefined
          ? _instance.profileImagePath
          : (profileImagePath as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$user<TRes>
    implements CopyWith$Query$GetInfluencers$getInfluencers$user<TRes> {
  _CopyWithStubImpl$Query$GetInfluencers$getInfluencers$user(this._res);

  final TRes _res;

  call({
    String? fullName,
    String? profileImagePath,
    String? id,
    String? $__typename,
  }) => _res;
}
