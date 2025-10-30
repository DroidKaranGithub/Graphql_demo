import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetDashboard {
  Query$GetDashboard({this.getDashboard, this.$__typename = 'Query'});

  factory Query$GetDashboard.fromJson(Map<String, dynamic> json) {
    final l$getDashboard = json['getDashboard'];
    final l$$__typename = json['__typename'];
    return Query$GetDashboard(
      getDashboard: l$getDashboard == null
          ? null
          : Query$GetDashboard$getDashboard.fromJson(
              l$getDashboard as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetDashboard$getDashboard? getDashboard;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getDashboard = getDashboard;
    resultData['getDashboard'] = l$getDashboard?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getDashboard = getDashboard;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getDashboard, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDashboard || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getDashboard = getDashboard;
    final lOther$getDashboard = other.getDashboard;
    if (l$getDashboard != lOther$getDashboard) {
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

extension UtilityExtension$Query$GetDashboard on Query$GetDashboard {
  CopyWith$Query$GetDashboard<Query$GetDashboard> get copyWith =>
      CopyWith$Query$GetDashboard(this, (i) => i);
}

abstract class CopyWith$Query$GetDashboard<TRes> {
  factory CopyWith$Query$GetDashboard(
    Query$GetDashboard instance,
    TRes Function(Query$GetDashboard) then,
  ) = _CopyWithImpl$Query$GetDashboard;

  factory CopyWith$Query$GetDashboard.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDashboard;

  TRes call({
    Query$GetDashboard$getDashboard? getDashboard,
    String? $__typename,
  });
  CopyWith$Query$GetDashboard$getDashboard<TRes> get getDashboard;
}

class _CopyWithImpl$Query$GetDashboard<TRes>
    implements CopyWith$Query$GetDashboard<TRes> {
  _CopyWithImpl$Query$GetDashboard(this._instance, this._then);

  final Query$GetDashboard _instance;

  final TRes Function(Query$GetDashboard) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getDashboard = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDashboard(
      getDashboard: getDashboard == _undefined
          ? _instance.getDashboard
          : (getDashboard as Query$GetDashboard$getDashboard?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetDashboard$getDashboard<TRes> get getDashboard {
    final local$getDashboard = _instance.getDashboard;
    return local$getDashboard == null
        ? CopyWith$Query$GetDashboard$getDashboard.stub(_then(_instance))
        : CopyWith$Query$GetDashboard$getDashboard(
            local$getDashboard,
            (e) => call(getDashboard: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetDashboard<TRes>
    implements CopyWith$Query$GetDashboard<TRes> {
  _CopyWithStubImpl$Query$GetDashboard(this._res);

  final TRes _res;

  call({Query$GetDashboard$getDashboard? getDashboard, String? $__typename}) =>
      _res;

  CopyWith$Query$GetDashboard$getDashboard<TRes> get getDashboard =>
      CopyWith$Query$GetDashboard$getDashboard.stub(_res);
}

const documentNodeQueryGetDashboard = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetDashboard'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getDashboard'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: 'message'),
                ),
                FieldNode(
                  name: NameNode(value: 'influencerCategoryWise'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'popular'),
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
Query$GetDashboard _parserFn$Query$GetDashboard(Map<String, dynamic> data) =>
    Query$GetDashboard.fromJson(data);
typedef OnQueryComplete$Query$GetDashboard =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetDashboard?);

class Options$Query$GetDashboard
    extends graphql.QueryOptions<Query$GetDashboard> {
  Options$Query$GetDashboard({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDashboard? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetDashboard? onComplete,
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
                 data == null ? null : _parserFn$Query$GetDashboard(data),
               ),
         onError: onError,
         document: documentNodeQueryGetDashboard,
         parserFn: _parserFn$Query$GetDashboard,
       );

  final OnQueryComplete$Query$GetDashboard? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetDashboard
    extends graphql.WatchQueryOptions<Query$GetDashboard> {
  WatchOptions$Query$GetDashboard({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDashboard? typedOptimisticResult,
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
         document: documentNodeQueryGetDashboard,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetDashboard,
       );
}

class FetchMoreOptions$Query$GetDashboard extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetDashboard({
    required graphql.UpdateQuery updateQuery,
  }) : super(updateQuery: updateQuery, document: documentNodeQueryGetDashboard);
}

extension ClientExtension$Query$GetDashboard on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetDashboard>> query$GetDashboard([
    Options$Query$GetDashboard? options,
  ]) async => query(options ?? Options$Query$GetDashboard());

  graphql.ObservableQuery<Query$GetDashboard> watchQuery$GetDashboard([
    WatchOptions$Query$GetDashboard? options,
  ]) => watchQuery(options ?? WatchOptions$Query$GetDashboard());

  void writeQuery$GetDashboard({
    required Query$GetDashboard data,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetDashboard),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetDashboard? readQuery$GetDashboard({bool optimistic = true}) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetDashboard),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetDashboard.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetDashboard> useQuery$GetDashboard([
  Options$Query$GetDashboard? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$GetDashboard());
graphql.ObservableQuery<Query$GetDashboard> useWatchQuery$GetDashboard([
  WatchOptions$Query$GetDashboard? options,
]) =>
    graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$GetDashboard());

class Query$GetDashboard$Widget
    extends graphql_flutter.Query<Query$GetDashboard> {
  Query$GetDashboard$Widget({
    widgets.Key? key,
    Options$Query$GetDashboard? options,
    required graphql_flutter.QueryBuilder<Query$GetDashboard> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetDashboard(),
         builder: builder,
       );
}

class Query$GetDashboard$getDashboard {
  Query$GetDashboard$getDashboard({
    this.success,
    this.message,
    this.influencerCategoryWise,
    this.$__typename = 'GetDashboardResponse',
  });

  factory Query$GetDashboard$getDashboard.fromJson(Map<String, dynamic> json) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$influencerCategoryWise = json['influencerCategoryWise'];
    final l$$__typename = json['__typename'];
    return Query$GetDashboard$getDashboard(
      success: l$success as bool?,
      message: l$message as String?,
      influencerCategoryWise: l$influencerCategoryWise == null
          ? null
          : Query$GetDashboard$getDashboard$influencerCategoryWise.fromJson(
              l$influencerCategoryWise as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool? success;

  final String? message;

  final Query$GetDashboard$getDashboard$influencerCategoryWise?
  influencerCategoryWise;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$influencerCategoryWise = influencerCategoryWise;
    resultData['influencerCategoryWise'] = l$influencerCategoryWise?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$influencerCategoryWise = influencerCategoryWise;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$influencerCategoryWise,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDashboard$getDashboard ||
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
    final l$influencerCategoryWise = influencerCategoryWise;
    final lOther$influencerCategoryWise = other.influencerCategoryWise;
    if (l$influencerCategoryWise != lOther$influencerCategoryWise) {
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

extension UtilityExtension$Query$GetDashboard$getDashboard
    on Query$GetDashboard$getDashboard {
  CopyWith$Query$GetDashboard$getDashboard<Query$GetDashboard$getDashboard>
  get copyWith => CopyWith$Query$GetDashboard$getDashboard(this, (i) => i);
}

abstract class CopyWith$Query$GetDashboard$getDashboard<TRes> {
  factory CopyWith$Query$GetDashboard$getDashboard(
    Query$GetDashboard$getDashboard instance,
    TRes Function(Query$GetDashboard$getDashboard) then,
  ) = _CopyWithImpl$Query$GetDashboard$getDashboard;

  factory CopyWith$Query$GetDashboard$getDashboard.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDashboard$getDashboard;

  TRes call({
    bool? success,
    String? message,
    Query$GetDashboard$getDashboard$influencerCategoryWise?
    influencerCategoryWise,
    String? $__typename,
  });
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes>
  get influencerCategoryWise;
}

class _CopyWithImpl$Query$GetDashboard$getDashboard<TRes>
    implements CopyWith$Query$GetDashboard$getDashboard<TRes> {
  _CopyWithImpl$Query$GetDashboard$getDashboard(this._instance, this._then);

  final Query$GetDashboard$getDashboard _instance;

  final TRes Function(Query$GetDashboard$getDashboard) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? influencerCategoryWise = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDashboard$getDashboard(
      success: success == _undefined ? _instance.success : (success as bool?),
      message: message == _undefined ? _instance.message : (message as String?),
      influencerCategoryWise: influencerCategoryWise == _undefined
          ? _instance.influencerCategoryWise
          : (influencerCategoryWise
                as Query$GetDashboard$getDashboard$influencerCategoryWise?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes>
  get influencerCategoryWise {
    final local$influencerCategoryWise = _instance.influencerCategoryWise;
    return local$influencerCategoryWise == null
        ? CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise(
            local$influencerCategoryWise,
            (e) => call(influencerCategoryWise: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetDashboard$getDashboard<TRes>
    implements CopyWith$Query$GetDashboard$getDashboard<TRes> {
  _CopyWithStubImpl$Query$GetDashboard$getDashboard(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    Query$GetDashboard$getDashboard$influencerCategoryWise?
    influencerCategoryWise,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes>
  get influencerCategoryWise =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise.stub(
        _res,
      );
}

class Query$GetDashboard$getDashboard$influencerCategoryWise {
  Query$GetDashboard$getDashboard$influencerCategoryWise({
    required this.popular,
    this.$__typename = 'InfluencerCategoryWise',
  });

  factory Query$GetDashboard$getDashboard$influencerCategoryWise.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$popular = json['popular'];
    final l$$__typename = json['__typename'];
    return Query$GetDashboard$getDashboard$influencerCategoryWise(
      popular: (l$popular as List<dynamic>)
          .map(
            (e) =>
                Query$GetDashboard$getDashboard$influencerCategoryWise$popular.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<Query$GetDashboard$getDashboard$influencerCategoryWise$popular>
  popular;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$popular = popular;
    resultData['popular'] = l$popular.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$popular = popular;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$popular.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDashboard$getDashboard$influencerCategoryWise ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$popular = popular;
    final lOther$popular = other.popular;
    if (l$popular.length != lOther$popular.length) {
      return false;
    }
    for (var i = 0; i < l$popular.length; i++) {
      final l$popular$entry = l$popular[i];
      final lOther$popular$entry = lOther$popular[i];
      if (l$popular$entry != lOther$popular$entry) {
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

extension UtilityExtension$Query$GetDashboard$getDashboard$influencerCategoryWise
    on Query$GetDashboard$getDashboard$influencerCategoryWise {
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<
    Query$GetDashboard$getDashboard$influencerCategoryWise
  >
  get copyWith =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<
  TRes
> {
  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise(
    Query$GetDashboard$getDashboard$influencerCategoryWise instance,
    TRes Function(Query$GetDashboard$getDashboard$influencerCategoryWise) then,
  ) = _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise;

  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise;

  TRes call({
    List<Query$GetDashboard$getDashboard$influencerCategoryWise$popular>?
    popular,
    String? $__typename,
  });
  TRes popular(
    Iterable<Query$GetDashboard$getDashboard$influencerCategoryWise$popular>
    Function(
      Iterable<
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
          Query$GetDashboard$getDashboard$influencerCategoryWise$popular
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes> {
  _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise(
    this._instance,
    this._then,
  );

  final Query$GetDashboard$getDashboard$influencerCategoryWise _instance;

  final TRes Function(Query$GetDashboard$getDashboard$influencerCategoryWise)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? popular = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDashboard$getDashboard$influencerCategoryWise(
      popular: popular == _undefined || popular == null
          ? _instance.popular
          : (popular
                as List<
                  Query$GetDashboard$getDashboard$influencerCategoryWise$popular
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes popular(
    Iterable<Query$GetDashboard$getDashboard$influencerCategoryWise$popular>
    Function(
      Iterable<
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
          Query$GetDashboard$getDashboard$influencerCategoryWise$popular
        >
      >,
    )
    fn,
  ) => call(
    popular: fn(
      _instance.popular.map(
        (e) =>
            CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise<TRes> {
  _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise(
    this._res,
  );

  final TRes _res;

  call({
    List<Query$GetDashboard$getDashboard$influencerCategoryWise$popular>?
    popular,
    String? $__typename,
  }) => _res;

  popular(fn) => _res;
}

class Query$GetDashboard$getDashboard$influencerCategoryWise$popular {
  Query$GetDashboard$getDashboard$influencerCategoryWise$popular({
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

  factory Query$GetDashboard$getDashboard$influencerCategoryWise$popular.fromJson(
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
    return Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
      id: l$id as String,
      firstName: l$firstName as String?,
      displayName: l$displayName as String?,
      username: l$username as String?,
      lastName: l$lastName as String?,
      bio: l$bio as String?,
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets.fromJson(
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
          : Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user.fromJson(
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

  final List<
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
  >?
  imageAssets;

  final bool? isVerified;

  final bool? is_liked;

  final String? phoneNumber;

  final String? status;

  final Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user?
  user;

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
    if (other
            is! Query$GetDashboard$getDashboard$influencerCategoryWise$popular ||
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

extension UtilityExtension$Query$GetDashboard$getDashboard$influencerCategoryWise$popular
    on Query$GetDashboard$getDashboard$influencerCategoryWise$popular {
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular
  >
  get copyWith =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
  TRes
> {
  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular instance,
    TRes Function(
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular,
    )
    then,
  ) = _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular;

  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular;

  TRes call({
    String? id,
    String? firstName,
    String? displayName,
    String? username,
    String? lastName,
    String? bio,
    List<
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    >?
    imageAssets,
    bool? isVerified,
    bool? is_liked,
    String? phoneNumber,
    String? status,
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user? user,
    String? $__typename,
  });
  TRes imageAssets(
    Iterable<
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    >?
    Function(
      Iterable<
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
          Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
        >
      >?,
    )
    fn,
  );
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
    TRes
  >
  get user;
}

class _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
          TRes
        > {
  _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
    this._instance,
    this._then,
  );

  final Query$GetDashboard$getDashboard$influencerCategoryWise$popular
  _instance;

  final TRes Function(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular,
  )
  _then;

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
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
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
                as List<
                  Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
                >?),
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
          : (user
                as Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes imageAssets(
    Iterable<
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    >?
    Function(
      Iterable<
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
          Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
        >
      >?,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets?.map(
        (e) =>
            CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
    TRes
  >
  get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
            local$user,
            (e) => call(user: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular<
          TRes
        > {
  _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? firstName,
    String? displayName,
    String? username,
    String? lastName,
    String? bio,
    List<
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    >?
    imageAssets,
    bool? isVerified,
    bool? is_liked,
    String? phoneNumber,
    String? status,
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user? user,
    String? $__typename,
  }) => _res;

  imageAssets(fn) => _res;

  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
    TRes
  >
  get user =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user.stub(
        _res,
      );
}

class Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets {
  Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets({
    required this.id,
    required this.imageUrl,
    this.$__typename = 'ImageAsset',
  });

  factory Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$imageUrl = json['imageUrl'];
    final l$$__typename = json['__typename'];
    return Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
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
            is! Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets ||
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

extension UtilityExtension$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    on Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets {
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
  >
  get copyWith =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
  TRes
> {
  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
    instance,
    TRes Function(
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets,
    )
    then,
  ) = _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets;

  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets;

  TRes call({String? id, String? imageUrl, String? $__typename});
}

class _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
    this._instance,
    this._then,
  );

  final Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets
  _instance;

  final TRes Function(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? imageUrl = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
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

class _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$imageAssets(
    this._res,
  );

  final TRes _res;

  call({String? id, String? imageUrl, String? $__typename}) => _res;
}

class Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user {
  Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user({
    this.fullName,
    this.profileImagePath,
    required this.id,
    this.$__typename = 'User',
  });

  factory Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fullName = json['fullName'];
    final l$profileImagePath = json['profileImagePath'];
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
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
    if (other
            is! Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user ||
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

extension UtilityExtension$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user
    on Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user {
  CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user
  >
  get copyWith =>
      CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
  TRes
> {
  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user
    instance,
    TRes Function(
      Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user,
    )
    then,
  ) = _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user;

  factory CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user;

  TRes call({
    String? fullName,
    String? profileImagePath,
    String? id,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
          TRes
        > {
  _CopyWithImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
    this._instance,
    this._then,
  );

  final Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user
  _instance;

  final TRes Function(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fullName = _undefined,
    Object? profileImagePath = _undefined,
    Object? id = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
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

class _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
  TRes
>
    implements
        CopyWith$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user<
          TRes
        > {
  _CopyWithStubImpl$Query$GetDashboard$getDashboard$influencerCategoryWise$popular$user(
    this._res,
  );

  final TRes _res;

  call({
    String? fullName,
    String? profileImagePath,
    String? id,
    String? $__typename,
  }) => _res;
}
