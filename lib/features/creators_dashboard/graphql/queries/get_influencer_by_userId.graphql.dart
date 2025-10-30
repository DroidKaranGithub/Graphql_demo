import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetInfluencerByUserId {
  factory Variables$Query$GetInfluencerByUserId({required String userId}) =>
      Variables$Query$GetInfluencerByUserId._({'userId': userId});

  Variables$Query$GetInfluencerByUserId._(this._$data);

  factory Variables$Query$GetInfluencerByUserId.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$userId = data['userId'];
    result$data['userId'] = l$userId as String;
    return Variables$Query$GetInfluencerByUserId._(result$data);
  }

  Map<String, dynamic> _$data;

  String get userId => _$data['userId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$userId = userId;
    result$data['userId'] = l$userId;
    return result$data;
  }

  CopyWith$Variables$Query$GetInfluencerByUserId<
    Variables$Query$GetInfluencerByUserId
  >
  get copyWith =>
      CopyWith$Variables$Query$GetInfluencerByUserId(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetInfluencerByUserId ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$userId = userId;
    return Object.hashAll([l$userId]);
  }
}

abstract class CopyWith$Variables$Query$GetInfluencerByUserId<TRes> {
  factory CopyWith$Variables$Query$GetInfluencerByUserId(
    Variables$Query$GetInfluencerByUserId instance,
    TRes Function(Variables$Query$GetInfluencerByUserId) then,
  ) = _CopyWithImpl$Variables$Query$GetInfluencerByUserId;

  factory CopyWith$Variables$Query$GetInfluencerByUserId.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetInfluencerByUserId;

  TRes call({String? userId});
}

class _CopyWithImpl$Variables$Query$GetInfluencerByUserId<TRes>
    implements CopyWith$Variables$Query$GetInfluencerByUserId<TRes> {
  _CopyWithImpl$Variables$Query$GetInfluencerByUserId(
    this._instance,
    this._then,
  );

  final Variables$Query$GetInfluencerByUserId _instance;

  final TRes Function(Variables$Query$GetInfluencerByUserId) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? userId = _undefined}) => _then(
    Variables$Query$GetInfluencerByUserId._({
      ..._instance._$data,
      if (userId != _undefined && userId != null) 'userId': (userId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetInfluencerByUserId<TRes>
    implements CopyWith$Variables$Query$GetInfluencerByUserId<TRes> {
  _CopyWithStubImpl$Variables$Query$GetInfluencerByUserId(this._res);

  final TRes _res;

  call({String? userId}) => _res;
}

class Query$GetInfluencerByUserId {
  Query$GetInfluencerByUserId({
    this.getInfluencerByUserId,
    this.$__typename = 'Query',
  });

  factory Query$GetInfluencerByUserId.fromJson(Map<String, dynamic> json) {
    final l$getInfluencerByUserId = json['getInfluencerByUserId'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId(
      getInfluencerByUserId: l$getInfluencerByUserId == null
          ? null
          : Query$GetInfluencerByUserId$getInfluencerByUserId.fromJson(
              l$getInfluencerByUserId as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetInfluencerByUserId$getInfluencerByUserId?
  getInfluencerByUserId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getInfluencerByUserId = getInfluencerByUserId;
    resultData['getInfluencerByUserId'] = l$getInfluencerByUserId?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getInfluencerByUserId = getInfluencerByUserId;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getInfluencerByUserId, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencerByUserId ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getInfluencerByUserId = getInfluencerByUserId;
    final lOther$getInfluencerByUserId = other.getInfluencerByUserId;
    if (l$getInfluencerByUserId != lOther$getInfluencerByUserId) {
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

extension UtilityExtension$Query$GetInfluencerByUserId
    on Query$GetInfluencerByUserId {
  CopyWith$Query$GetInfluencerByUserId<Query$GetInfluencerByUserId>
  get copyWith => CopyWith$Query$GetInfluencerByUserId(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencerByUserId<TRes> {
  factory CopyWith$Query$GetInfluencerByUserId(
    Query$GetInfluencerByUserId instance,
    TRes Function(Query$GetInfluencerByUserId) then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId;

  factory CopyWith$Query$GetInfluencerByUserId.stub(TRes res) =
      _CopyWithStubImpl$Query$GetInfluencerByUserId;

  TRes call({
    Query$GetInfluencerByUserId$getInfluencerByUserId? getInfluencerByUserId,
    String? $__typename,
  });
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes>
  get getInfluencerByUserId;
}

class _CopyWithImpl$Query$GetInfluencerByUserId<TRes>
    implements CopyWith$Query$GetInfluencerByUserId<TRes> {
  _CopyWithImpl$Query$GetInfluencerByUserId(this._instance, this._then);

  final Query$GetInfluencerByUserId _instance;

  final TRes Function(Query$GetInfluencerByUserId) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getInfluencerByUserId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId(
      getInfluencerByUserId: getInfluencerByUserId == _undefined
          ? _instance.getInfluencerByUserId
          : (getInfluencerByUserId
                as Query$GetInfluencerByUserId$getInfluencerByUserId?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes>
  get getInfluencerByUserId {
    final local$getInfluencerByUserId = _instance.getInfluencerByUserId;
    return local$getInfluencerByUserId == null
        ? CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId(
            local$getInfluencerByUserId,
            (e) => call(getInfluencerByUserId: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId<TRes>
    implements CopyWith$Query$GetInfluencerByUserId<TRes> {
  _CopyWithStubImpl$Query$GetInfluencerByUserId(this._res);

  final TRes _res;

  call({
    Query$GetInfluencerByUserId$getInfluencerByUserId? getInfluencerByUserId,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes>
  get getInfluencerByUserId =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId.stub(_res);
}

const documentNodeQueryGetInfluencerByUserId = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetInfluencerByUserId'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'ID'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getInfluencerByUserId'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'userId'),
                value: VariableNode(name: NameNode(value: 'userId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'userId'),
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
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
                        name: NameNode(value: 'fullName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'email'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userType'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isEmailVerified'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isPhoneNumberVerified'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isTwoFactorEnabled'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImagePath'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'ciamUserId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'chatExperience'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'influencer'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'userId'),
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
                              name: NameNode(value: 'phoneNumber'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'displayName'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'bio'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'isVerified'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'status'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'is_liked'),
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
                                    name: NameNode(value: 'platform'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'linkOrHandler'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: '__typename'),
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageAssets'),
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'id'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'userId'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'imageUrl'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'imageType'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'alt'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'originalFilename'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'contentType'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: '__typename'),
                                  ),
                                ],
                              ),
                            ),
                            FieldNode(
                              name: NameNode(value: 'videoAssets'),
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'id'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'userId'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'videoUrl'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'videoType'),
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
                        name: NameNode(value: 'imageAssets'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'userId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageUrl'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageType'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'alt'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'originalFilename'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'contentType'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'fanId'),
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
                  name: NameNode(value: 'firstName'),
                ),
                FieldNode(
                  name: NameNode(value: 'lastName'),
                ),
                FieldNode(
                  name: NameNode(value: 'username'),
                ),
                FieldNode(
                  name: NameNode(value: 'phoneNumber'),
                ),
                FieldNode(
                  name: NameNode(value: 'displayName'),
                ),
                FieldNode(
                  name: NameNode(value: 'bio'),
                ),
                FieldNode(
                  name: NameNode(value: 'isVerified'),
                ),
                FieldNode(
                  name: NameNode(value: 'status'),
                ),
                FieldNode(
                  name: NameNode(value: 'is_liked'),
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
                        name: NameNode(value: 'platform'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'linkOrHandler'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'imageAssets'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageType'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'alt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'originalFilename'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'contentType'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'videoAssets'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'videoUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'videoType'),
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
Query$GetInfluencerByUserId _parserFn$Query$GetInfluencerByUserId(
  Map<String, dynamic> data,
) => Query$GetInfluencerByUserId.fromJson(data);
typedef OnQueryComplete$Query$GetInfluencerByUserId =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetInfluencerByUserId?,
    );

class Options$Query$GetInfluencerByUserId
    extends graphql.QueryOptions<Query$GetInfluencerByUserId> {
  Options$Query$GetInfluencerByUserId({
    String? operationName,
    required Variables$Query$GetInfluencerByUserId variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencerByUserId? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetInfluencerByUserId? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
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
                 data == null
                     ? null
                     : _parserFn$Query$GetInfluencerByUserId(data),
               ),
         onError: onError,
         document: documentNodeQueryGetInfluencerByUserId,
         parserFn: _parserFn$Query$GetInfluencerByUserId,
       );

  final OnQueryComplete$Query$GetInfluencerByUserId? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetInfluencerByUserId
    extends graphql.WatchQueryOptions<Query$GetInfluencerByUserId> {
  WatchOptions$Query$GetInfluencerByUserId({
    String? operationName,
    required Variables$Query$GetInfluencerByUserId variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencerByUserId? typedOptimisticResult,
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
         document: documentNodeQueryGetInfluencerByUserId,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetInfluencerByUserId,
       );
}

class FetchMoreOptions$Query$GetInfluencerByUserId
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetInfluencerByUserId({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetInfluencerByUserId variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetInfluencerByUserId,
       );
}

extension ClientExtension$Query$GetInfluencerByUserId on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetInfluencerByUserId>>
  query$GetInfluencerByUserId(
    Options$Query$GetInfluencerByUserId options,
  ) async => query(options);

  graphql.ObservableQuery<Query$GetInfluencerByUserId>
  watchQuery$GetInfluencerByUserId(
    WatchOptions$Query$GetInfluencerByUserId options,
  ) => watchQuery(options);

  void writeQuery$GetInfluencerByUserId({
    required Query$GetInfluencerByUserId data,
    required Variables$Query$GetInfluencerByUserId variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetInfluencerByUserId,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetInfluencerByUserId? readQuery$GetInfluencerByUserId({
    required Variables$Query$GetInfluencerByUserId variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetInfluencerByUserId,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetInfluencerByUserId.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetInfluencerByUserId>
useQuery$GetInfluencerByUserId(Options$Query$GetInfluencerByUserId options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetInfluencerByUserId>
useWatchQuery$GetInfluencerByUserId(
  WatchOptions$Query$GetInfluencerByUserId options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetInfluencerByUserId$Widget
    extends graphql_flutter.Query<Query$GetInfluencerByUserId> {
  Query$GetInfluencerByUserId$Widget({
    widgets.Key? key,
    required Options$Query$GetInfluencerByUserId options,
    required graphql_flutter.QueryBuilder<Query$GetInfluencerByUserId> builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetInfluencerByUserId$getInfluencerByUserId {
  Query$GetInfluencerByUserId$getInfluencerByUserId({
    required this.id,
    required this.userId,
    this.user,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.displayName,
    this.bio,
    this.isVerified,
    this.status,
    this.is_liked,
    required this.socialMediaLinks,
    required this.imageAssets,
    required this.videoAssets,
    this.$__typename = 'Influencer',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$user = json['user'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$username = json['username'];
    final l$phoneNumber = json['phoneNumber'];
    final l$displayName = json['displayName'];
    final l$bio = json['bio'];
    final l$isVerified = json['isVerified'];
    final l$status = json['status'];
    final l$is_liked = json['is_liked'];
    final l$socialMediaLinks = json['socialMediaLinks'];
    final l$imageAssets = json['imageAssets'];
    final l$videoAssets = json['videoAssets'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId(
      id: l$id as String,
      userId: l$userId as String,
      user: l$user == null
          ? null
          : Query$GetInfluencerByUserId$getInfluencerByUserId$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      firstName: l$firstName as String?,
      lastName: l$lastName as String?,
      username: l$username as String?,
      phoneNumber: l$phoneNumber as String?,
      displayName: l$displayName as String?,
      bio: l$bio as String?,
      isVerified: l$isVerified as bool?,
      status: l$status as String?,
      is_liked: l$is_liked as bool?,
      socialMediaLinks: (l$socialMediaLinks as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      imageAssets: (l$imageAssets as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      videoAssets: (l$videoAssets as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String userId;

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user? user;

  final String? firstName;

  final String? lastName;

  final String? username;

  final String? phoneNumber;

  final String? displayName;

  final String? bio;

  final bool? isVerified;

  final String? status;

  final bool? is_liked;

  final List<Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks>
  socialMediaLinks;

  final List<Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets>
  imageAssets;

  final List<Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets>
  videoAssets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$user = user;
    resultData['user'] = l$user?.toJson();
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$username = username;
    resultData['username'] = l$username;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$isVerified = isVerified;
    resultData['isVerified'] = l$isVerified;
    final l$status = status;
    resultData['status'] = l$status;
    final l$is_liked = is_liked;
    resultData['is_liked'] = l$is_liked;
    final l$socialMediaLinks = socialMediaLinks;
    resultData['socialMediaLinks'] = l$socialMediaLinks
        .map((e) => e.toJson())
        .toList();
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets.map((e) => e.toJson()).toList();
    final l$videoAssets = videoAssets;
    resultData['videoAssets'] = l$videoAssets.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$user = user;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$username = username;
    final l$phoneNumber = phoneNumber;
    final l$displayName = displayName;
    final l$bio = bio;
    final l$isVerified = isVerified;
    final l$status = status;
    final l$is_liked = is_liked;
    final l$socialMediaLinks = socialMediaLinks;
    final l$imageAssets = imageAssets;
    final l$videoAssets = videoAssets;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$user,
      l$firstName,
      l$lastName,
      l$username,
      l$phoneNumber,
      l$displayName,
      l$bio,
      l$isVerified,
      l$status,
      l$is_liked,
      Object.hashAll(l$socialMediaLinks.map((v) => v)),
      Object.hashAll(l$imageAssets.map((v) => v)),
      Object.hashAll(l$videoAssets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencerByUserId$getInfluencerByUserId ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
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
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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
    final l$isVerified = isVerified;
    final lOther$isVerified = other.isVerified;
    if (l$isVerified != lOther$isVerified) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
      return false;
    }
    final l$socialMediaLinks = socialMediaLinks;
    final lOther$socialMediaLinks = other.socialMediaLinks;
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
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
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
    final l$videoAssets = videoAssets;
    final lOther$videoAssets = other.videoAssets;
    if (l$videoAssets.length != lOther$videoAssets.length) {
      return false;
    }
    for (var i = 0; i < l$videoAssets.length; i++) {
      final l$videoAssets$entry = l$videoAssets[i];
      final lOther$videoAssets$entry = lOther$videoAssets[i];
      if (l$videoAssets$entry != lOther$videoAssets$entry) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId
    on Query$GetInfluencerByUserId$getInfluencerByUserId {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<
    Query$GetInfluencerByUserId$getInfluencerByUserId
  >
  get copyWith => CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId(
    Query$GetInfluencerByUserId$getInfluencerByUserId instance,
    TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId) then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId;

  TRes call({
    String? id,
    String? userId,
    Query$GetInfluencerByUserId$getInfluencerByUserId$user? user,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    bool? is_liked,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks>?
    socialMediaLinks,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets>?
    imageAssets,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets>?
    videoAssets,
    String? $__typename,
  });
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes>
  get user;
  TRes socialMediaLinks(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
          Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
        >
      >,
    )
    fn,
  );
  TRes imageAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets
        >
      >,
    )
    fn,
  );
  TRes videoAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes> {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId _instance;

  final TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? user = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? username = _undefined,
    Object? phoneNumber = _undefined,
    Object? displayName = _undefined,
    Object? bio = _undefined,
    Object? isVerified = _undefined,
    Object? status = _undefined,
    Object? is_liked = _undefined,
    Object? socialMediaLinks = _undefined,
    Object? imageAssets = _undefined,
    Object? videoAssets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      user: user == _undefined
          ? _instance.user
          : (user as Query$GetInfluencerByUserId$getInfluencerByUserId$user?),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      isVerified: isVerified == _undefined
          ? _instance.isVerified
          : (isVerified as bool?),
      status: status == _undefined ? _instance.status : (status as String?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      socialMediaLinks:
          socialMediaLinks == _undefined || socialMediaLinks == null
          ? _instance.socialMediaLinks
          : (socialMediaLinks
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
                >),
      imageAssets: imageAssets == _undefined || imageAssets == null
          ? _instance.imageAssets
          : (imageAssets
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets
                >),
      videoAssets: videoAssets == _undefined || videoAssets == null
          ? _instance.videoAssets
          : (videoAssets
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes>
  get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user(
            local$user,
            (e) => call(user: e),
          );
  }

  TRes socialMediaLinks(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
          Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
        >
      >,
    )
    fn,
  ) => call(
    socialMediaLinks: fn(
      _instance.socialMediaLinks.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  TRes imageAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets
        >
      >,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  TRes videoAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets
        >
      >,
    )
    fn,
  ) => call(
    videoAssets: fn(
      _instance.videoAssets.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId<TRes> {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    Query$GetInfluencerByUserId$getInfluencerByUserId$user? user,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    bool? is_liked,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks>?
    socialMediaLinks,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets>?
    imageAssets,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets>?
    videoAssets,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes>
  get user =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user.stub(
        _res,
      );

  socialMediaLinks(fn) => _res;

  imageAssets(fn) => _res;

  videoAssets(fn) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user({
    required this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.userType,
    this.status,
    this.isEmailVerified,
    this.isPhoneNumberVerified,
    this.isTwoFactorEnabled,
    this.profileImagePath,
    this.ciamUserId,
    this.chatExperience,
    this.influencer,
    required this.imageAssets,
    this.fanId,
    this.influencerId,
    this.$__typename = 'User',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$fullName = json['fullName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$userType = json['userType'];
    final l$status = json['status'];
    final l$isEmailVerified = json['isEmailVerified'];
    final l$isPhoneNumberVerified = json['isPhoneNumberVerified'];
    final l$isTwoFactorEnabled = json['isTwoFactorEnabled'];
    final l$profileImagePath = json['profileImagePath'];
    final l$ciamUserId = json['ciamUserId'];
    final l$chatExperience = json['chatExperience'];
    final l$influencer = json['influencer'];
    final l$imageAssets = json['imageAssets'];
    final l$fanId = json['fanId'];
    final l$influencerId = json['influencerId'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user(
      id: l$id as String,
      firstName: l$firstName as String?,
      lastName: l$lastName as String?,
      fullName: l$fullName as String?,
      email: l$email as String?,
      phoneNumber: l$phoneNumber as String?,
      userType: l$userType as String?,
      status: l$status as String?,
      isEmailVerified: l$isEmailVerified as bool?,
      isPhoneNumberVerified: l$isPhoneNumberVerified as bool?,
      isTwoFactorEnabled: l$isTwoFactorEnabled as bool?,
      profileImagePath: l$profileImagePath as String?,
      ciamUserId: l$ciamUserId as String?,
      chatExperience: l$chatExperience as String?,
      influencer: l$influencer == null
          ? null
          : Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer.fromJson(
              l$influencer as Map<String, dynamic>,
            ),
      imageAssets: (l$imageAssets as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      fanId: l$fanId as String?,
      influencerId: l$influencerId as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? firstName;

  final String? lastName;

  final String? fullName;

  final String? email;

  final String? phoneNumber;

  final String? userType;

  final String? status;

  final bool? isEmailVerified;

  final bool? isPhoneNumberVerified;

  final bool? isTwoFactorEnabled;

  final String? profileImagePath;

  final String? ciamUserId;

  final String? chatExperience;

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer?
  influencer;

  final List<Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets>
  imageAssets;

  final String? fanId;

  final String? influencerId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$email = email;
    resultData['email'] = l$email;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$userType = userType;
    resultData['userType'] = l$userType;
    final l$status = status;
    resultData['status'] = l$status;
    final l$isEmailVerified = isEmailVerified;
    resultData['isEmailVerified'] = l$isEmailVerified;
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    resultData['isPhoneNumberVerified'] = l$isPhoneNumberVerified;
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    resultData['isTwoFactorEnabled'] = l$isTwoFactorEnabled;
    final l$profileImagePath = profileImagePath;
    resultData['profileImagePath'] = l$profileImagePath;
    final l$ciamUserId = ciamUserId;
    resultData['ciamUserId'] = l$ciamUserId;
    final l$chatExperience = chatExperience;
    resultData['chatExperience'] = l$chatExperience;
    final l$influencer = influencer;
    resultData['influencer'] = l$influencer?.toJson();
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets.map((e) => e.toJson()).toList();
    final l$fanId = fanId;
    resultData['fanId'] = l$fanId;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$fullName = fullName;
    final l$email = email;
    final l$phoneNumber = phoneNumber;
    final l$userType = userType;
    final l$status = status;
    final l$isEmailVerified = isEmailVerified;
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    final l$profileImagePath = profileImagePath;
    final l$ciamUserId = ciamUserId;
    final l$chatExperience = chatExperience;
    final l$influencer = influencer;
    final l$imageAssets = imageAssets;
    final l$fanId = fanId;
    final l$influencerId = influencerId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$fullName,
      l$email,
      l$phoneNumber,
      l$userType,
      l$status,
      l$isEmailVerified,
      l$isPhoneNumberVerified,
      l$isTwoFactorEnabled,
      l$profileImagePath,
      l$ciamUserId,
      l$chatExperience,
      l$influencer,
      Object.hashAll(l$imageAssets.map((v) => v)),
      l$fanId,
      l$influencerId,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencerByUserId$getInfluencerByUserId$user ||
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
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$userType = userType;
    final lOther$userType = other.userType;
    if (l$userType != lOther$userType) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$isEmailVerified = isEmailVerified;
    final lOther$isEmailVerified = other.isEmailVerified;
    if (l$isEmailVerified != lOther$isEmailVerified) {
      return false;
    }
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    final lOther$isPhoneNumberVerified = other.isPhoneNumberVerified;
    if (l$isPhoneNumberVerified != lOther$isPhoneNumberVerified) {
      return false;
    }
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    final lOther$isTwoFactorEnabled = other.isTwoFactorEnabled;
    if (l$isTwoFactorEnabled != lOther$isTwoFactorEnabled) {
      return false;
    }
    final l$profileImagePath = profileImagePath;
    final lOther$profileImagePath = other.profileImagePath;
    if (l$profileImagePath != lOther$profileImagePath) {
      return false;
    }
    final l$ciamUserId = ciamUserId;
    final lOther$ciamUserId = other.ciamUserId;
    if (l$ciamUserId != lOther$ciamUserId) {
      return false;
    }
    final l$chatExperience = chatExperience;
    final lOther$chatExperience = other.chatExperience;
    if (l$chatExperience != lOther$chatExperience) {
      return false;
    }
    final l$influencer = influencer;
    final lOther$influencer = other.influencer;
    if (l$influencer != lOther$influencer) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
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
    final l$fanId = fanId;
    final lOther$fanId = other.fanId;
    if (l$fanId != lOther$fanId) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user
    on Query$GetInfluencerByUserId$getInfluencerByUserId$user {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user instance,
    TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId$user) then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? userType,
    String? status,
    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,
    String? profileImagePath,
    String? ciamUserId,
    String? chatExperience,
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer?
    influencer,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets>?
    imageAssets,
    String? fanId,
    String? influencerId,
    String? $__typename,
  });
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
    TRes
  >
  get influencer;
  TRes imageAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes> {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user _instance;

  final TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId$user)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? fullName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? userType = _undefined,
    Object? status = _undefined,
    Object? isEmailVerified = _undefined,
    Object? isPhoneNumberVerified = _undefined,
    Object? isTwoFactorEnabled = _undefined,
    Object? profileImagePath = _undefined,
    Object? ciamUserId = _undefined,
    Object? chatExperience = _undefined,
    Object? influencer = _undefined,
    Object? imageAssets = _undefined,
    Object? fanId = _undefined,
    Object? influencerId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      fullName: fullName == _undefined
          ? _instance.fullName
          : (fullName as String?),
      email: email == _undefined ? _instance.email : (email as String?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      userType: userType == _undefined
          ? _instance.userType
          : (userType as String?),
      status: status == _undefined ? _instance.status : (status as String?),
      isEmailVerified: isEmailVerified == _undefined
          ? _instance.isEmailVerified
          : (isEmailVerified as bool?),
      isPhoneNumberVerified: isPhoneNumberVerified == _undefined
          ? _instance.isPhoneNumberVerified
          : (isPhoneNumberVerified as bool?),
      isTwoFactorEnabled: isTwoFactorEnabled == _undefined
          ? _instance.isTwoFactorEnabled
          : (isTwoFactorEnabled as bool?),
      profileImagePath: profileImagePath == _undefined
          ? _instance.profileImagePath
          : (profileImagePath as String?),
      ciamUserId: ciamUserId == _undefined
          ? _instance.ciamUserId
          : (ciamUserId as String?),
      chatExperience: chatExperience == _undefined
          ? _instance.chatExperience
          : (chatExperience as String?),
      influencer: influencer == _undefined
          ? _instance.influencer
          : (influencer
                as Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer?),
      imageAssets: imageAssets == _undefined || imageAssets == null
          ? _instance.imageAssets
          : (imageAssets
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
                >),
      fanId: fanId == _undefined ? _instance.fanId : (fanId as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
    TRes
  >
  get influencer {
    final local$influencer = _instance.influencer;
    return local$influencer == null
        ? CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
            local$influencer,
            (e) => call(influencer: e),
          );
  }

  TRes imageAssets(
    Iterable<Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets>
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
        >
      >,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user<TRes> {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? userType,
    String? status,
    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,
    String? profileImagePath,
    String? ciamUserId,
    String? chatExperience,
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer?
    influencer,
    List<Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets>?
    imageAssets,
    String? fanId,
    String? influencerId,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
    TRes
  >
  get influencer =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer.stub(
        _res,
      );

  imageAssets(fn) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer({
    required this.id,
    required this.userId,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.displayName,
    this.bio,
    this.isVerified,
    this.status,
    this.is_liked,
    required this.socialMediaLinks,
    required this.imageAssets,
    required this.videoAssets,
    this.$__typename = 'Influencer',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$username = json['username'];
    final l$phoneNumber = json['phoneNumber'];
    final l$displayName = json['displayName'];
    final l$bio = json['bio'];
    final l$isVerified = json['isVerified'];
    final l$status = json['status'];
    final l$is_liked = json['is_liked'];
    final l$socialMediaLinks = json['socialMediaLinks'];
    final l$imageAssets = json['imageAssets'];
    final l$videoAssets = json['videoAssets'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
      id: l$id as String,
      userId: l$userId as String,
      firstName: l$firstName as String?,
      lastName: l$lastName as String?,
      username: l$username as String?,
      phoneNumber: l$phoneNumber as String?,
      displayName: l$displayName as String?,
      bio: l$bio as String?,
      isVerified: l$isVerified as bool?,
      status: l$status as String?,
      is_liked: l$is_liked as bool?,
      socialMediaLinks: (l$socialMediaLinks as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      imageAssets: (l$imageAssets as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      videoAssets: (l$videoAssets as List<dynamic>)
          .map(
            (e) =>
                Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String userId;

  final String? firstName;

  final String? lastName;

  final String? username;

  final String? phoneNumber;

  final String? displayName;

  final String? bio;

  final bool? isVerified;

  final String? status;

  final bool? is_liked;

  final List<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
  >
  socialMediaLinks;

  final List<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
  >
  imageAssets;

  final List<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
  >
  videoAssets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$username = username;
    resultData['username'] = l$username;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$isVerified = isVerified;
    resultData['isVerified'] = l$isVerified;
    final l$status = status;
    resultData['status'] = l$status;
    final l$is_liked = is_liked;
    resultData['is_liked'] = l$is_liked;
    final l$socialMediaLinks = socialMediaLinks;
    resultData['socialMediaLinks'] = l$socialMediaLinks
        .map((e) => e.toJson())
        .toList();
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets.map((e) => e.toJson()).toList();
    final l$videoAssets = videoAssets;
    resultData['videoAssets'] = l$videoAssets.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$username = username;
    final l$phoneNumber = phoneNumber;
    final l$displayName = displayName;
    final l$bio = bio;
    final l$isVerified = isVerified;
    final l$status = status;
    final l$is_liked = is_liked;
    final l$socialMediaLinks = socialMediaLinks;
    final l$imageAssets = imageAssets;
    final l$videoAssets = videoAssets;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$firstName,
      l$lastName,
      l$username,
      l$phoneNumber,
      l$displayName,
      l$bio,
      l$isVerified,
      l$status,
      l$is_liked,
      Object.hashAll(l$socialMediaLinks.map((v) => v)),
      Object.hashAll(l$imageAssets.map((v) => v)),
      Object.hashAll(l$videoAssets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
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
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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
    final l$isVerified = isVerified;
    final lOther$isVerified = other.isVerified;
    if (l$isVerified != lOther$isVerified) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
      return false;
    }
    final l$socialMediaLinks = socialMediaLinks;
    final lOther$socialMediaLinks = other.socialMediaLinks;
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
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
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
    final l$videoAssets = videoAssets;
    final lOther$videoAssets = other.videoAssets;
    if (l$videoAssets.length != lOther$videoAssets.length) {
      return false;
    }
    for (var i = 0; i < l$videoAssets.length; i++) {
      final l$videoAssets$entry = l$videoAssets[i];
      final lOther$videoAssets$entry = lOther$videoAssets[i];
      if (l$videoAssets$entry != lOther$videoAssets$entry) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer
    on Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer;

  TRes call({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    bool? is_liked,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    >?
    socialMediaLinks,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    >?
    imageAssets,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    >?
    videoAssets,
    String? $__typename,
  });
  TRes socialMediaLinks(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
        >
      >,
    )
    fn,
  );
  TRes imageAssets(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
        >
      >,
    )
    fn,
  );
  TRes videoAssets(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? username = _undefined,
    Object? phoneNumber = _undefined,
    Object? displayName = _undefined,
    Object? bio = _undefined,
    Object? isVerified = _undefined,
    Object? status = _undefined,
    Object? is_liked = _undefined,
    Object? socialMediaLinks = _undefined,
    Object? imageAssets = _undefined,
    Object? videoAssets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      isVerified: isVerified == _undefined
          ? _instance.isVerified
          : (isVerified as bool?),
      status: status == _undefined ? _instance.status : (status as String?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      socialMediaLinks:
          socialMediaLinks == _undefined || socialMediaLinks == null
          ? _instance.socialMediaLinks
          : (socialMediaLinks
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
                >),
      imageAssets: imageAssets == _undefined || imageAssets == null
          ? _instance.imageAssets
          : (imageAssets
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
                >),
      videoAssets: videoAssets == _undefined || videoAssets == null
          ? _instance.videoAssets
          : (videoAssets
                as List<
                  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes socialMediaLinks(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
        >
      >,
    )
    fn,
  ) => call(
    socialMediaLinks: fn(
      _instance.socialMediaLinks.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  TRes imageAssets(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
        >
      >,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  TRes videoAssets(
    Iterable<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
          Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
        >
      >,
    )
    fn,
  ) => call(
    videoAssets: fn(
      _instance.videoAssets.map(
        (e) =>
            CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    bool? is_liked,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    >?
    socialMediaLinks,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    >?
    imageAssets,
    List<
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    >?
    videoAssets,
    String? $__typename,
  }) => _res;

  socialMediaLinks(fn) => _res;

  imageAssets(fn) => _res;

  videoAssets(fn) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks({
    required this.id,
    required this.influencerId,
    this.platform,
    this.linkOrHandler,
    this.$__typename = 'SocialMediaLink',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$platform = json['platform'];
    final l$linkOrHandler = json['linkOrHandler'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
      id: l$id as String,
      influencerId: l$influencerId as String,
      platform: l$platform as String?,
      linkOrHandler: l$linkOrHandler as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String influencerId;

  final String? platform;

  final String? linkOrHandler;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$platform = platform;
    resultData['platform'] = l$platform;
    final l$linkOrHandler = linkOrHandler;
    resultData['linkOrHandler'] = l$linkOrHandler;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$platform = platform;
    final l$linkOrHandler = linkOrHandler;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$influencerId,
      l$platform,
      l$linkOrHandler,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks ||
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
    final l$platform = platform;
    final lOther$platform = other.platform;
    if (l$platform != lOther$platform) {
      return false;
    }
    final l$linkOrHandler = linkOrHandler;
    final lOther$linkOrHandler = other.linkOrHandler;
    if (l$linkOrHandler != lOther$linkOrHandler) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    on
        Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
    instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks;

  TRes call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? platform = _undefined,
    Object? linkOrHandler = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      platform: platform == _undefined
          ? _instance.platform
          : (platform as String?),
      linkOrHandler: linkOrHandler == _undefined
          ? _instance.linkOrHandler
          : (linkOrHandler as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$socialMediaLinks(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets({
    required this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.$__typename = 'ImageAsset',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
      id: l$id as String,
      userId: l$userId as String?,
      imageUrl: l$imageUrl as String?,
      imageType: l$imageType as String?,
      alt: l$alt as String?,
      originalFilename: l$originalFilename as String?,
      contentType: l$contentType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    resultData['imageType'] = l$imageType;
    final l$alt = alt;
    resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    resultData['contentType'] = l$contentType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$imageUrl = imageUrl;
    final l$imageType = imageType;
    final l$alt = alt;
    final l$originalFilename = originalFilename;
    final l$contentType = contentType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
      return false;
    }
    final l$imageType = imageType;
    final lOther$imageType = other.imageType;
    if (l$imageType != lOther$imageType) {
      return false;
    }
    final l$alt = alt;
    final lOther$alt = other.alt;
    if (l$alt != lOther$alt) {
      return false;
    }
    final l$originalFilename = originalFilename;
    final lOther$originalFilename = other.originalFilename;
    if (l$originalFilename != lOther$originalFilename) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    on Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
    instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      imageType: imageType == _undefined
          ? _instance.imageType
          : (imageType as String?),
      alt: alt == _undefined ? _instance.alt : (alt as String?),
      originalFilename: originalFilename == _undefined
          ? _instance.originalFilename
          : (originalFilename as String?),
      contentType: contentType == _undefined
          ? _instance.contentType
          : (contentType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$imageAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets({
    required this.id,
    this.userId,
    this.videoUrl,
    this.videoType,
    this.$__typename = 'VideoAsset',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$videoUrl = json['videoUrl'];
    final l$videoType = json['videoType'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
      id: l$id as String,
      userId: l$userId as String?,
      videoUrl: l$videoUrl as String?,
      videoType: l$videoType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? videoUrl;

  final String? videoType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$videoUrl = videoUrl;
    resultData['videoUrl'] = l$videoUrl;
    final l$videoType = videoType;
    resultData['videoType'] = l$videoType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$videoUrl = videoUrl;
    final l$videoType = videoType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$videoUrl,
      l$videoType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$videoUrl = videoUrl;
    final lOther$videoUrl = other.videoUrl;
    if (l$videoUrl != lOther$videoUrl) {
      return false;
    }
    final l$videoType = videoType;
    final lOther$videoType = other.videoType;
    if (l$videoType != lOther$videoType) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    on Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
    instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets;

  TRes call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? videoUrl = _undefined,
    Object? videoType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      videoUrl: videoUrl == _undefined
          ? _instance.videoUrl
          : (videoUrl as String?),
      videoType: videoType == _undefined
          ? _instance.videoType
          : (videoType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$influencer$videoAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets {
  Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets({
    required this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.$__typename = 'ImageAsset',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
      id: l$id as String,
      userId: l$userId as String?,
      imageUrl: l$imageUrl as String?,
      imageType: l$imageType as String?,
      alt: l$alt as String?,
      originalFilename: l$originalFilename as String?,
      contentType: l$contentType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    resultData['imageType'] = l$imageType;
    final l$alt = alt;
    resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    resultData['contentType'] = l$contentType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$imageUrl = imageUrl;
    final l$imageType = imageType;
    final l$alt = alt;
    final l$originalFilename = originalFilename;
    final l$contentType = contentType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
      return false;
    }
    final l$imageType = imageType;
    final lOther$imageType = other.imageType;
    if (l$imageType != lOther$imageType) {
      return false;
    }
    final l$alt = alt;
    final lOther$alt = other.alt;
    if (l$alt != lOther$alt) {
      return false;
    }
    final l$originalFilename = originalFilename;
    final lOther$originalFilename = other.originalFilename;
    if (l$originalFilename != lOther$originalFilename) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
    on Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      imageType: imageType == _undefined
          ? _instance.imageType
          : (imageType as String?),
      alt: alt == _undefined ? _instance.alt : (alt as String?),
      originalFilename: originalFilename == _undefined
          ? _instance.originalFilename
          : (originalFilename as String?),
      contentType: contentType == _undefined
          ? _instance.contentType
          : (contentType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$user$imageAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks {
  Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks({
    required this.id,
    required this.influencerId,
    this.platform,
    this.linkOrHandler,
    this.$__typename = 'SocialMediaLink',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$platform = json['platform'];
    final l$linkOrHandler = json['linkOrHandler'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
      id: l$id as String,
      influencerId: l$influencerId as String,
      platform: l$platform as String?,
      linkOrHandler: l$linkOrHandler as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String influencerId;

  final String? platform;

  final String? linkOrHandler;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$platform = platform;
    resultData['platform'] = l$platform;
    final l$linkOrHandler = linkOrHandler;
    resultData['linkOrHandler'] = l$linkOrHandler;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$platform = platform;
    final l$linkOrHandler = linkOrHandler;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$influencerId,
      l$platform,
      l$linkOrHandler,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks ||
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
    final l$platform = platform;
    final lOther$platform = other.platform;
    if (l$platform != lOther$platform) {
      return false;
    }
    final l$linkOrHandler = linkOrHandler;
    final lOther$linkOrHandler = other.linkOrHandler;
    if (l$linkOrHandler != lOther$linkOrHandler) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
    on Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
    Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
    Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks instance,
    TRes Function(
      Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks;

  TRes call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks
  _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? platform = _undefined,
    Object? linkOrHandler = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      influencerId: influencerId == _undefined || influencerId == null
          ? _instance.influencerId
          : (influencerId as String),
      platform: platform == _undefined
          ? _instance.platform
          : (platform as String?),
      linkOrHandler: linkOrHandler == _undefined
          ? _instance.linkOrHandler
          : (linkOrHandler as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$socialMediaLinks(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets {
  Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets({
    required this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.$__typename = 'ImageAsset',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
      id: l$id as String,
      userId: l$userId as String?,
      imageUrl: l$imageUrl as String?,
      imageType: l$imageType as String?,
      alt: l$alt as String?,
      originalFilename: l$originalFilename as String?,
      contentType: l$contentType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    resultData['imageType'] = l$imageType;
    final l$alt = alt;
    resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    resultData['contentType'] = l$contentType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$imageUrl = imageUrl;
    final l$imageType = imageType;
    final l$alt = alt;
    final l$originalFilename = originalFilename;
    final l$contentType = contentType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
      return false;
    }
    final l$imageType = imageType;
    final lOther$imageType = other.imageType;
    if (l$imageType != lOther$imageType) {
      return false;
    }
    final l$alt = alt;
    final lOther$alt = other.alt;
    if (l$alt != lOther$alt) {
      return false;
    }
    final l$originalFilename = originalFilename;
    final lOther$originalFilename = other.originalFilename;
    if (l$originalFilename != lOther$originalFilename) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets
    on Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
    Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
    Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets instance,
    TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets)
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      imageType: imageType == _undefined
          ? _instance.imageType
          : (imageType as String?),
      alt: alt == _undefined ? _instance.alt : (alt as String?),
      originalFilename: originalFilename == _undefined
          ? _instance.originalFilename
          : (originalFilename as String?),
      contentType: contentType == _undefined
          ? _instance.contentType
          : (contentType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$imageAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  }) => _res;
}

class Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets {
  Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets({
    required this.id,
    this.userId,
    this.videoUrl,
    this.videoType,
    this.$__typename = 'VideoAsset',
  });

  factory Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$videoUrl = json['videoUrl'];
    final l$videoType = json['videoType'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
      id: l$id as String,
      userId: l$userId as String?,
      videoUrl: l$videoUrl as String?,
      videoType: l$videoType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? videoUrl;

  final String? videoType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$videoUrl = videoUrl;
    resultData['videoUrl'] = l$videoUrl;
    final l$videoType = videoType;
    resultData['videoType'] = l$videoType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$videoUrl = videoUrl;
    final l$videoType = videoType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$videoUrl,
      l$videoType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$videoUrl = videoUrl;
    final lOther$videoUrl = other.videoUrl;
    if (l$videoUrl != lOther$videoUrl) {
      return false;
    }
    final l$videoType = videoType;
    final lOther$videoType = other.videoType;
    if (l$videoType != lOther$videoType) {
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

extension UtilityExtension$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets
    on Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets {
  CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
    Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
  TRes
> {
  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
    Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets instance,
    TRes Function(Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets)
    then,
  ) = _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets;

  factory CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets;

  TRes call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets _instance;

  final TRes Function(
    Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? videoUrl = _undefined,
    Object? videoType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      videoUrl: videoUrl == _undefined
          ? _instance.videoUrl
          : (videoUrl as String?),
      videoType: videoType == _undefined
          ? _instance.videoType
          : (videoType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerByUserId$getInfluencerByUserId$videoAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? $__typename,
  }) => _res;
}
