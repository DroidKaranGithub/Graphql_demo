import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$Me {
  Query$Me({this.me, this.$__typename = 'Query'});

  factory Query$Me.fromJson(Map<String, dynamic> json) {
    final l$me = json['me'];
    final l$$__typename = json['__typename'];
    return Query$Me(
      me: l$me == null
          ? null
          : Query$Me$me.fromJson((l$me as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$Me$me? me;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$me = me;
    _resultData['me'] = l$me?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$me = me;
    final l$$__typename = $__typename;
    return Object.hashAll([l$me, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me || runtimeType != other.runtimeType) {
      return false;
    }
    final l$me = me;
    final lOther$me = other.me;
    if (l$me != lOther$me) {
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

extension UtilityExtension$Query$Me on Query$Me {
  CopyWith$Query$Me<Query$Me> get copyWith => CopyWith$Query$Me(this, (i) => i);
}

abstract class CopyWith$Query$Me<TRes> {
  factory CopyWith$Query$Me(Query$Me instance, TRes Function(Query$Me) then) =
      _CopyWithImpl$Query$Me;

  factory CopyWith$Query$Me.stub(TRes res) = _CopyWithStubImpl$Query$Me;

  TRes call({Query$Me$me? me, String? $__typename});
  CopyWith$Query$Me$me<TRes> get me;
}

class _CopyWithImpl$Query$Me<TRes> implements CopyWith$Query$Me<TRes> {
  _CopyWithImpl$Query$Me(this._instance, this._then);

  final Query$Me _instance;

  final TRes Function(Query$Me) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? me = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$Me(
          me: me == _undefined ? _instance.me : (me as Query$Me$me?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$Me$me<TRes> get me {
    final local$me = _instance.me;
    return local$me == null
        ? CopyWith$Query$Me$me.stub(_then(_instance))
        : CopyWith$Query$Me$me(local$me, (e) => call(me: e));
  }
}

class _CopyWithStubImpl$Query$Me<TRes> implements CopyWith$Query$Me<TRes> {
  _CopyWithStubImpl$Query$Me(this._res);

  TRes _res;

  call({Query$Me$me? me, String? $__typename}) => _res;

  CopyWith$Query$Me$me<TRes> get me => CopyWith$Query$Me$me.stub(_res);
}

const documentNodeQueryMe = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'Me'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'me'),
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
                  name: NameNode(value: 'firstName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'lastName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'fullName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'email'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'phoneNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'userType'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'status'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isEmailVerified'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isPhoneNumberVerified'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isTwoFactorEnabled'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'profileImagePath'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'profileImageTimestamp'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'ciamUserId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'influencerId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'fanId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'chatExperience'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'interests'),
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
                  name: NameNode(value: 'chatExperience'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'fan'),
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
                        name: NameNode(value: 'userId'),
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
                        name: NameNode(value: 'username'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageAssets'),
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
                              name: NameNode(value: 'userId'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageUrl'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageType'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'alt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'originalFilename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'contentType'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'uploadedAt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'updatedAt'),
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
                        name: NameNode(value: 'createdAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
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
                  name: NameNode(value: 'influencer'),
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
                        name: NameNode(value: 'userId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'username'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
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
                        name: NameNode(value: 'bio'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'isVerified'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'is_liked'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'socialMediaLinks'),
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
                              name: NameNode(value: 'influencerId'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'platform'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'linkOrHandler'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'createdAt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'updatedAt'),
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
                        name: NameNode(value: 'imageAssets'),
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
                              name: NameNode(value: 'userId'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageUrl'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageType'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'alt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'originalFilename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'contentType'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'uploadedAt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'updatedAt'),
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
                        name: NameNode(value: 'videoAssets'),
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
                              name: NameNode(value: 'userId'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'videoUrl'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'videoType'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'createdAt'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'updatedAt'),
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
                FieldNode(
                  name: NameNode(value: 'imageAssets'),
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
                        name: NameNode(value: 'userId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageUrl'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'imageType'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'alt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'originalFilename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'contentType'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'uploadedAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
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
Query$Me _parserFn$Query$Me(Map<String, dynamic> data) =>
    Query$Me.fromJson(data);
typedef OnQueryComplete$Query$Me =
    FutureOr<void> Function(Map<String, dynamic>?, Query$Me?);

class Options$Query$Me extends graphql.QueryOptions<Query$Me> {
  Options$Query$Me({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Me? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Me? onComplete,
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
                 data == null ? null : _parserFn$Query$Me(data),
               ),
         onError: onError,
         document: documentNodeQueryMe,
         parserFn: _parserFn$Query$Me,
       );

  final OnQueryComplete$Query$Me? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$Me extends graphql.WatchQueryOptions<Query$Me> {
  WatchOptions$Query$Me({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Me? typedOptimisticResult,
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
         document: documentNodeQueryMe,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$Me,
       );
}

class FetchMoreOptions$Query$Me extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Me({required graphql.UpdateQuery updateQuery})
    : super(updateQuery: updateQuery, document: documentNodeQueryMe);
}

extension ClientExtension$Query$Me on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Me>> query$Me([
    Options$Query$Me? options,
  ]) async => await this.query(options ?? Options$Query$Me());

  graphql.ObservableQuery<Query$Me> watchQuery$Me([
    WatchOptions$Query$Me? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$Me());

  void writeQuery$Me({required Query$Me data, bool broadcast = true}) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryMe),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$Me? readQuery$Me({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryMe),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Me.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Me> useQuery$Me([
  Options$Query$Me? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$Me());
graphql.ObservableQuery<Query$Me> useWatchQuery$Me([
  WatchOptions$Query$Me? options,
]) => graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$Me());

class Query$Me$Widget extends graphql_flutter.Query<Query$Me> {
  Query$Me$Widget({
    widgets.Key? key,
    Options$Query$Me? options,
    required graphql_flutter.QueryBuilder<Query$Me> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$Me(),
         builder: builder,
       );
}

class Query$Me$me {
  Query$Me$me({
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
    this.profileImageTimestamp,
    this.ciamUserId,
    this.influencerId,
    this.fanId,
    this.chatExperience,
    this.interests,
    this.createdAt,
    this.updatedAt,
    this.fan,
    this.influencer,
    this.imageAssets,
    this.$__typename = 'User',
  });

  factory Query$Me$me.fromJson(Map<String, dynamic> json) {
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
    final l$profileImageTimestamp = json['profileImageTimestamp'];
    final l$ciamUserId = json['ciamUserId'];
    final l$influencerId = json['influencerId'];
    final l$fanId = json['fanId'];
    final l$chatExperience = json['chatExperience'];
    final l$interests = json['interests'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$fan = json['fan'];
    final l$influencer = json['influencer'];
    final l$imageAssets = json['imageAssets'];
    final l$$__typename = json['__typename'];
    return Query$Me$me(
      id: (l$id as String),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      fullName: (l$fullName as String?),
      email: (l$email as String?),
      phoneNumber: (l$phoneNumber as String?),
      userType: (l$userType as String?),
      status: (l$status as String?),
      isEmailVerified: (l$isEmailVerified as bool?),
      isPhoneNumberVerified: (l$isPhoneNumberVerified as bool?),
      isTwoFactorEnabled: (l$isTwoFactorEnabled as bool?),
      profileImagePath: (l$profileImagePath as String?),
      profileImageTimestamp: (l$profileImageTimestamp as String?),
      ciamUserId: (l$ciamUserId as String?),
      influencerId: (l$influencerId as String?),
      fanId: (l$fanId as String?),
      chatExperience: (l$chatExperience as String?),
      interests: (l$interests as List<dynamic>?)
          ?.map(
            (e) => Query$Me$me$interests.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      createdAt: (l$createdAt as String?),
      updatedAt: (l$updatedAt as String?),
      fan: l$fan == null
          ? null
          : Query$Me$me$fan.fromJson((l$fan as Map<String, dynamic>)),
      influencer: l$influencer == null
          ? null
          : Query$Me$me$influencer.fromJson(
              (l$influencer as Map<String, dynamic>),
            ),
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) =>
                Query$Me$me$imageAssets.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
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

  final String? profileImageTimestamp;

  final String? ciamUserId;

  final String? influencerId;

  final String? fanId;

  final String? chatExperience;

  final List<Query$Me$me$interests>? interests;

  final String? createdAt;

  final String? updatedAt;

  final Query$Me$me$fan? fan;

  final Query$Me$me$influencer? influencer;

  final List<Query$Me$me$imageAssets>? imageAssets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$fullName = fullName;
    _resultData['fullName'] = l$fullName;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$userType = userType;
    _resultData['userType'] = l$userType;
    final l$status = status;
    _resultData['status'] = l$status;
    final l$isEmailVerified = isEmailVerified;
    _resultData['isEmailVerified'] = l$isEmailVerified;
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    _resultData['isPhoneNumberVerified'] = l$isPhoneNumberVerified;
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    _resultData['isTwoFactorEnabled'] = l$isTwoFactorEnabled;
    final l$profileImagePath = profileImagePath;
    _resultData['profileImagePath'] = l$profileImagePath;
    final l$profileImageTimestamp = profileImageTimestamp;
    _resultData['profileImageTimestamp'] = l$profileImageTimestamp;
    final l$ciamUserId = ciamUserId;
    _resultData['ciamUserId'] = l$ciamUserId;
    final l$influencerId = influencerId;
    _resultData['influencerId'] = l$influencerId;
    final l$fanId = fanId;
    _resultData['fanId'] = l$fanId;
    final l$chatExperience = chatExperience;
    _resultData['chatExperience'] = l$chatExperience;
    final l$interests = interests;
    _resultData['interests'] = l$interests?.map((e) => e.toJson()).toList();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$fan = fan;
    _resultData['fan'] = l$fan?.toJson();
    final l$influencer = influencer;
    _resultData['influencer'] = l$influencer?.toJson();
    final l$imageAssets = imageAssets;
    _resultData['imageAssets'] = l$imageAssets?.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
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
    final l$profileImageTimestamp = profileImageTimestamp;
    final l$ciamUserId = ciamUserId;
    final l$influencerId = influencerId;
    final l$fanId = fanId;
    final l$chatExperience = chatExperience;
    final l$interests = interests;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$fan = fan;
    final l$influencer = influencer;
    final l$imageAssets = imageAssets;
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
      l$profileImageTimestamp,
      l$ciamUserId,
      l$influencerId,
      l$fanId,
      l$chatExperience,
      l$interests == null ? null : Object.hashAll(l$interests.map((v) => v)),
      l$createdAt,
      l$updatedAt,
      l$fan,
      l$influencer,
      l$imageAssets == null
          ? null
          : Object.hashAll(l$imageAssets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me || runtimeType != other.runtimeType) {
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
    final l$profileImageTimestamp = profileImageTimestamp;
    final lOther$profileImageTimestamp = other.profileImageTimestamp;
    if (l$profileImageTimestamp != lOther$profileImageTimestamp) {
      return false;
    }
    final l$ciamUserId = ciamUserId;
    final lOther$ciamUserId = other.ciamUserId;
    if (l$ciamUserId != lOther$ciamUserId) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
      return false;
    }
    final l$fanId = fanId;
    final lOther$fanId = other.fanId;
    if (l$fanId != lOther$fanId) {
      return false;
    }
    final l$chatExperience = chatExperience;
    final lOther$chatExperience = other.chatExperience;
    if (l$chatExperience != lOther$chatExperience) {
      return false;
    }
    final l$interests = interests;
    final lOther$interests = other.interests;
    if (l$interests != null && lOther$interests != null) {
      if (l$interests.length != lOther$interests.length) {
        return false;
      }
      for (int i = 0; i < l$interests.length; i++) {
        final l$interests$entry = l$interests[i];
        final lOther$interests$entry = lOther$interests[i];
        if (l$interests$entry != lOther$interests$entry) {
          return false;
        }
      }
    } else if (l$interests != lOther$interests) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$fan = fan;
    final lOther$fan = other.fan;
    if (l$fan != lOther$fan) {
      return false;
    }
    final l$influencer = influencer;
    final lOther$influencer = other.influencer;
    if (l$influencer != lOther$influencer) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets != null && lOther$imageAssets != null) {
      if (l$imageAssets.length != lOther$imageAssets.length) {
        return false;
      }
      for (int i = 0; i < l$imageAssets.length; i++) {
        final l$imageAssets$entry = l$imageAssets[i];
        final lOther$imageAssets$entry = lOther$imageAssets[i];
        if (l$imageAssets$entry != lOther$imageAssets$entry) {
          return false;
        }
      }
    } else if (l$imageAssets != lOther$imageAssets) {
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

extension UtilityExtension$Query$Me$me on Query$Me$me {
  CopyWith$Query$Me$me<Query$Me$me> get copyWith =>
      CopyWith$Query$Me$me(this, (i) => i);
}

abstract class CopyWith$Query$Me$me<TRes> {
  factory CopyWith$Query$Me$me(
    Query$Me$me instance,
    TRes Function(Query$Me$me) then,
  ) = _CopyWithImpl$Query$Me$me;

  factory CopyWith$Query$Me$me.stub(TRes res) = _CopyWithStubImpl$Query$Me$me;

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
    String? profileImageTimestamp,
    String? ciamUserId,
    String? influencerId,
    String? fanId,
    String? chatExperience,
    List<Query$Me$me$interests>? interests,
    String? createdAt,
    String? updatedAt,
    Query$Me$me$fan? fan,
    Query$Me$me$influencer? influencer,
    List<Query$Me$me$imageAssets>? imageAssets,
    String? $__typename,
  });
  TRes interests(
    Iterable<Query$Me$me$interests>? Function(
      Iterable<CopyWith$Query$Me$me$interests<Query$Me$me$interests>>?,
    )
    _fn,
  );
  CopyWith$Query$Me$me$fan<TRes> get fan;
  CopyWith$Query$Me$me$influencer<TRes> get influencer;
  TRes imageAssets(
    Iterable<Query$Me$me$imageAssets>? Function(
      Iterable<CopyWith$Query$Me$me$imageAssets<Query$Me$me$imageAssets>>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$Me$me<TRes> implements CopyWith$Query$Me$me<TRes> {
  _CopyWithImpl$Query$Me$me(this._instance, this._then);

  final Query$Me$me _instance;

  final TRes Function(Query$Me$me) _then;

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
    Object? profileImageTimestamp = _undefined,
    Object? ciamUserId = _undefined,
    Object? influencerId = _undefined,
    Object? fanId = _undefined,
    Object? chatExperience = _undefined,
    Object? interests = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? fan = _undefined,
    Object? influencer = _undefined,
    Object? imageAssets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me(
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
      profileImageTimestamp: profileImageTimestamp == _undefined
          ? _instance.profileImageTimestamp
          : (profileImageTimestamp as String?),
      ciamUserId: ciamUserId == _undefined
          ? _instance.ciamUserId
          : (ciamUserId as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      fanId: fanId == _undefined ? _instance.fanId : (fanId as String?),
      chatExperience: chatExperience == _undefined
          ? _instance.chatExperience
          : (chatExperience as String?),
      interests: interests == _undefined
          ? _instance.interests
          : (interests as List<Query$Me$me$interests>?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      fan: fan == _undefined ? _instance.fan : (fan as Query$Me$me$fan?),
      influencer: influencer == _undefined
          ? _instance.influencer
          : (influencer as Query$Me$me$influencer?),
      imageAssets: imageAssets == _undefined
          ? _instance.imageAssets
          : (imageAssets as List<Query$Me$me$imageAssets>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes interests(
    Iterable<Query$Me$me$interests>? Function(
      Iterable<CopyWith$Query$Me$me$interests<Query$Me$me$interests>>?,
    )
    _fn,
  ) => call(
    interests: _fn(
      _instance.interests?.map(
        (e) => CopyWith$Query$Me$me$interests(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Query$Me$me$fan<TRes> get fan {
    final local$fan = _instance.fan;
    return local$fan == null
        ? CopyWith$Query$Me$me$fan.stub(_then(_instance))
        : CopyWith$Query$Me$me$fan(local$fan, (e) => call(fan: e));
  }

  CopyWith$Query$Me$me$influencer<TRes> get influencer {
    final local$influencer = _instance.influencer;
    return local$influencer == null
        ? CopyWith$Query$Me$me$influencer.stub(_then(_instance))
        : CopyWith$Query$Me$me$influencer(
            local$influencer,
            (e) => call(influencer: e),
          );
  }

  TRes imageAssets(
    Iterable<Query$Me$me$imageAssets>? Function(
      Iterable<CopyWith$Query$Me$me$imageAssets<Query$Me$me$imageAssets>>?,
    )
    _fn,
  ) => call(
    imageAssets: _fn(
      _instance.imageAssets?.map(
        (e) => CopyWith$Query$Me$me$imageAssets(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$Me$me<TRes>
    implements CopyWith$Query$Me$me<TRes> {
  _CopyWithStubImpl$Query$Me$me(this._res);

  TRes _res;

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
    String? profileImageTimestamp,
    String? ciamUserId,
    String? influencerId,
    String? fanId,
    String? chatExperience,
    List<Query$Me$me$interests>? interests,
    String? createdAt,
    String? updatedAt,
    Query$Me$me$fan? fan,
    Query$Me$me$influencer? influencer,
    List<Query$Me$me$imageAssets>? imageAssets,
    String? $__typename,
  }) => _res;

  interests(_fn) => _res;

  CopyWith$Query$Me$me$fan<TRes> get fan => CopyWith$Query$Me$me$fan.stub(_res);

  CopyWith$Query$Me$me$influencer<TRes> get influencer =>
      CopyWith$Query$Me$me$influencer.stub(_res);

  imageAssets(_fn) => _res;
}

class Query$Me$me$interests {
  Query$Me$me$interests({
    this.id,
    this.name,
    this.displayName,
    this.description,
    this.cms_category_id,
    this.base64Icon,
    this.icon,
    this.active,
    this.$__typename = 'Interest',
  });

  factory Query$Me$me$interests.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$displayName = json['displayName'];
    final l$description = json['description'];
    final l$cms_category_id = json['cms_category_id'];
    final l$base64Icon = json['base64Icon'];
    final l$icon = json['icon'];
    final l$active = json['active'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$interests(
      id: (l$id as String?),
      name: (l$name as String?),
      displayName: (l$displayName as String?),
      description: (l$description as String?),
      cms_category_id: (l$cms_category_id as String?),
      base64Icon: (l$base64Icon as String?),
      icon: (l$icon as String?),
      active: (l$active as bool?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? name;

  final String? displayName;

  final String? description;

  final String? cms_category_id;

  final String? base64Icon;

  final String? icon;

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
    _resultData['icon'] = l$icon;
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
    if (other is! Query$Me$me$interests || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$Me$me$interests on Query$Me$me$interests {
  CopyWith$Query$Me$me$interests<Query$Me$me$interests> get copyWith =>
      CopyWith$Query$Me$me$interests(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$interests<TRes> {
  factory CopyWith$Query$Me$me$interests(
    Query$Me$me$interests instance,
    TRes Function(Query$Me$me$interests) then,
  ) = _CopyWithImpl$Query$Me$me$interests;

  factory CopyWith$Query$Me$me$interests.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$interests;

  TRes call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    String? icon,
    bool? active,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$interests<TRes>
    implements CopyWith$Query$Me$me$interests<TRes> {
  _CopyWithImpl$Query$Me$me$interests(this._instance, this._then);

  final Query$Me$me$interests _instance;

  final TRes Function(Query$Me$me$interests) _then;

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
    Query$Me$me$interests(
      id: id == _undefined ? _instance.id : (id as String?),
      name: name == _undefined ? _instance.name : (name as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      description: description == _undefined
          ? _instance.description
          : (description as String?),
      cms_category_id: cms_category_id == _undefined
          ? _instance.cms_category_id
          : (cms_category_id as String?),
      base64Icon: base64Icon == _undefined
          ? _instance.base64Icon
          : (base64Icon as String?),
      icon: icon == _undefined ? _instance.icon : (icon as String?),
      active: active == _undefined ? _instance.active : (active as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$interests<TRes>
    implements CopyWith$Query$Me$me$interests<TRes> {
  _CopyWithStubImpl$Query$Me$me$interests(this._res);

  TRes _res;

  call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    String? icon,
    bool? active,
    String? $__typename,
  }) => _res;
}

class Query$Me$me$fan {
  Query$Me$me$fan({
    this.id,
    this.userId,
    this.name,
    this.username,
    this.status,
    this.profileImage,
    this.imageAssets,
    this.createdAt,
    this.updatedAt,
    this.$__typename = 'Fan',
  });

  factory Query$Me$me$fan.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$name = json['name'];
    final l$username = json['username'];
    final l$status = json['status'];
    final l$profileImage = json['profileImage'];
    final l$imageAssets = json['imageAssets'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$fan(
      id: (l$id as String?),
      userId: (l$userId as String?),
      name: (l$name as String?),
      username: (l$username as String?),
      status: (l$status as String?),
      profileImage: (l$profileImage as String?),
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) => Query$Me$me$fan$imageAssets.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      createdAt: (l$createdAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? name;

  final String? username;

  final String? status;

  final String? profileImage;

  final List<Query$Me$me$fan$imageAssets>? imageAssets;

  final String? createdAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$name = name;
    _resultData['name'] = l$name;
    final l$username = username;
    _resultData['username'] = l$username;
    final l$status = status;
    _resultData['status'] = l$status;
    final l$profileImage = profileImage;
    _resultData['profileImage'] = l$profileImage;
    final l$imageAssets = imageAssets;
    _resultData['imageAssets'] = l$imageAssets?.map((e) => e.toJson()).toList();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$name = name;
    final l$username = username;
    final l$status = status;
    final l$profileImage = profileImage;
    final l$imageAssets = imageAssets;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$name,
      l$username,
      l$status,
      l$profileImage,
      l$imageAssets == null
          ? null
          : Object.hashAll(l$imageAssets.map((v) => v)),
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$fan || runtimeType != other.runtimeType) {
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
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$profileImage = profileImage;
    final lOther$profileImage = other.profileImage;
    if (l$profileImage != lOther$profileImage) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets != null && lOther$imageAssets != null) {
      if (l$imageAssets.length != lOther$imageAssets.length) {
        return false;
      }
      for (int i = 0; i < l$imageAssets.length; i++) {
        final l$imageAssets$entry = l$imageAssets[i];
        final lOther$imageAssets$entry = lOther$imageAssets[i];
        if (l$imageAssets$entry != lOther$imageAssets$entry) {
          return false;
        }
      }
    } else if (l$imageAssets != lOther$imageAssets) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$fan on Query$Me$me$fan {
  CopyWith$Query$Me$me$fan<Query$Me$me$fan> get copyWith =>
      CopyWith$Query$Me$me$fan(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$fan<TRes> {
  factory CopyWith$Query$Me$me$fan(
    Query$Me$me$fan instance,
    TRes Function(Query$Me$me$fan) then,
  ) = _CopyWithImpl$Query$Me$me$fan;

  factory CopyWith$Query$Me$me$fan.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$fan;

  TRes call({
    String? id,
    String? userId,
    String? name,
    String? username,
    String? status,
    String? profileImage,
    List<Query$Me$me$fan$imageAssets>? imageAssets,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
  TRes imageAssets(
    Iterable<Query$Me$me$fan$imageAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$fan$imageAssets<Query$Me$me$fan$imageAssets>
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$Me$me$fan<TRes>
    implements CopyWith$Query$Me$me$fan<TRes> {
  _CopyWithImpl$Query$Me$me$fan(this._instance, this._then);

  final Query$Me$me$fan _instance;

  final TRes Function(Query$Me$me$fan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? name = _undefined,
    Object? username = _undefined,
    Object? status = _undefined,
    Object? profileImage = _undefined,
    Object? imageAssets = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$fan(
      id: id == _undefined ? _instance.id : (id as String?),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      name: name == _undefined ? _instance.name : (name as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      status: status == _undefined ? _instance.status : (status as String?),
      profileImage: profileImage == _undefined
          ? _instance.profileImage
          : (profileImage as String?),
      imageAssets: imageAssets == _undefined
          ? _instance.imageAssets
          : (imageAssets as List<Query$Me$me$fan$imageAssets>?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes imageAssets(
    Iterable<Query$Me$me$fan$imageAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$fan$imageAssets<Query$Me$me$fan$imageAssets>
      >?,
    )
    _fn,
  ) => call(
    imageAssets: _fn(
      _instance.imageAssets?.map(
        (e) => CopyWith$Query$Me$me$fan$imageAssets(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$Me$me$fan<TRes>
    implements CopyWith$Query$Me$me$fan<TRes> {
  _CopyWithStubImpl$Query$Me$me$fan(this._res);

  TRes _res;

  call({
    String? id,
    String? userId,
    String? name,
    String? username,
    String? status,
    String? profileImage,
    List<Query$Me$me$fan$imageAssets>? imageAssets,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;

  imageAssets(_fn) => _res;
}

class Query$Me$me$fan$imageAssets {
  Query$Me$me$fan$imageAssets({
    this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.uploadedAt,
    this.updatedAt,
    this.$__typename = 'ImageAsset',
  });

  factory Query$Me$me$fan$imageAssets.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$uploadedAt = json['uploadedAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$fan$imageAssets(
      id: (l$id as String?),
      userId: (l$userId as String?),
      imageUrl: (l$imageUrl as String?),
      imageType: (l$imageType as String?),
      alt: (l$alt as String?),
      originalFilename: (l$originalFilename as String?),
      contentType: (l$contentType as String?),
      uploadedAt: (l$uploadedAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String? uploadedAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    _resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    _resultData['imageType'] = l$imageType;
    final l$alt = alt;
    _resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    _resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    _resultData['contentType'] = l$contentType;
    final l$uploadedAt = uploadedAt;
    _resultData['uploadedAt'] = l$uploadedAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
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
    final l$uploadedAt = uploadedAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$uploadedAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$fan$imageAssets ||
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
    final l$uploadedAt = uploadedAt;
    final lOther$uploadedAt = other.uploadedAt;
    if (l$uploadedAt != lOther$uploadedAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$fan$imageAssets
    on Query$Me$me$fan$imageAssets {
  CopyWith$Query$Me$me$fan$imageAssets<Query$Me$me$fan$imageAssets>
  get copyWith => CopyWith$Query$Me$me$fan$imageAssets(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$fan$imageAssets<TRes> {
  factory CopyWith$Query$Me$me$fan$imageAssets(
    Query$Me$me$fan$imageAssets instance,
    TRes Function(Query$Me$me$fan$imageAssets) then,
  ) = _CopyWithImpl$Query$Me$me$fan$imageAssets;

  factory CopyWith$Query$Me$me$fan$imageAssets.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$fan$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$fan$imageAssets<TRes>
    implements CopyWith$Query$Me$me$fan$imageAssets<TRes> {
  _CopyWithImpl$Query$Me$me$fan$imageAssets(this._instance, this._then);

  final Query$Me$me$fan$imageAssets _instance;

  final TRes Function(Query$Me$me$fan$imageAssets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? uploadedAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$fan$imageAssets(
      id: id == _undefined ? _instance.id : (id as String?),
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
      uploadedAt: uploadedAt == _undefined
          ? _instance.uploadedAt
          : (uploadedAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$fan$imageAssets<TRes>
    implements CopyWith$Query$Me$me$fan$imageAssets<TRes> {
  _CopyWithStubImpl$Query$Me$me$fan$imageAssets(this._res);

  TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Query$Me$me$influencer {
  Query$Me$me$influencer({
    this.id,
    this.userId,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.displayName,
    this.bio,
    this.isVerified,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.is_liked,
    this.socialMediaLinks,
    this.imageAssets,
    this.videoAssets,
    this.$__typename = 'Influencer',
  });

  factory Query$Me$me$influencer.fromJson(Map<String, dynamic> json) {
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
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$is_liked = json['is_liked'];
    final l$socialMediaLinks = json['socialMediaLinks'];
    final l$imageAssets = json['imageAssets'];
    final l$videoAssets = json['videoAssets'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$influencer(
      id: (l$id as String?),
      userId: (l$userId as String?),
      firstName: (l$firstName as String?),
      lastName: (l$lastName as String?),
      username: (l$username as String?),
      phoneNumber: (l$phoneNumber as String?),
      displayName: (l$displayName as String?),
      bio: (l$bio as String?),
      isVerified: (l$isVerified as bool?),
      status: (l$status as String?),
      createdAt: (l$createdAt as String?),
      updatedAt: (l$updatedAt as String?),
      is_liked: (l$is_liked as bool?),
      socialMediaLinks: (l$socialMediaLinks as List<dynamic>?)
          ?.map(
            (e) => Query$Me$me$influencer$socialMediaLinks.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      imageAssets: (l$imageAssets as List<dynamic>?)
          ?.map(
            (e) => Query$Me$me$influencer$imageAssets.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      videoAssets: (l$videoAssets as List<dynamic>?)
          ?.map(
            (e) => Query$Me$me$influencer$videoAssets.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? firstName;

  final String? lastName;

  final String? username;

  final String? phoneNumber;

  final String? displayName;

  final String? bio;

  final bool? isVerified;

  final String? status;

  final String? createdAt;

  final String? updatedAt;

  final bool? is_liked;

  final List<Query$Me$me$influencer$socialMediaLinks>? socialMediaLinks;

  final List<Query$Me$me$influencer$imageAssets>? imageAssets;

  final List<Query$Me$me$influencer$videoAssets>? videoAssets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$username = username;
    _resultData['username'] = l$username;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$displayName = displayName;
    _resultData['displayName'] = l$displayName;
    final l$bio = bio;
    _resultData['bio'] = l$bio;
    final l$isVerified = isVerified;
    _resultData['isVerified'] = l$isVerified;
    final l$status = status;
    _resultData['status'] = l$status;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$is_liked = is_liked;
    _resultData['is_liked'] = l$is_liked;
    final l$socialMediaLinks = socialMediaLinks;
    _resultData['socialMediaLinks'] = l$socialMediaLinks
        ?.map((e) => e.toJson())
        .toList();
    final l$imageAssets = imageAssets;
    _resultData['imageAssets'] = l$imageAssets?.map((e) => e.toJson()).toList();
    final l$videoAssets = videoAssets;
    _resultData['videoAssets'] = l$videoAssets?.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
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
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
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
      l$createdAt,
      l$updatedAt,
      l$is_liked,
      l$socialMediaLinks == null
          ? null
          : Object.hashAll(l$socialMediaLinks.map((v) => v)),
      l$imageAssets == null
          ? null
          : Object.hashAll(l$imageAssets.map((v) => v)),
      l$videoAssets == null
          ? null
          : Object.hashAll(l$videoAssets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$influencer || runtimeType != other.runtimeType) {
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
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
      return false;
    }
    final l$socialMediaLinks = socialMediaLinks;
    final lOther$socialMediaLinks = other.socialMediaLinks;
    if (l$socialMediaLinks != null && lOther$socialMediaLinks != null) {
      if (l$socialMediaLinks.length != lOther$socialMediaLinks.length) {
        return false;
      }
      for (int i = 0; i < l$socialMediaLinks.length; i++) {
        final l$socialMediaLinks$entry = l$socialMediaLinks[i];
        final lOther$socialMediaLinks$entry = lOther$socialMediaLinks[i];
        if (l$socialMediaLinks$entry != lOther$socialMediaLinks$entry) {
          return false;
        }
      }
    } else if (l$socialMediaLinks != lOther$socialMediaLinks) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets != null && lOther$imageAssets != null) {
      if (l$imageAssets.length != lOther$imageAssets.length) {
        return false;
      }
      for (int i = 0; i < l$imageAssets.length; i++) {
        final l$imageAssets$entry = l$imageAssets[i];
        final lOther$imageAssets$entry = lOther$imageAssets[i];
        if (l$imageAssets$entry != lOther$imageAssets$entry) {
          return false;
        }
      }
    } else if (l$imageAssets != lOther$imageAssets) {
      return false;
    }
    final l$videoAssets = videoAssets;
    final lOther$videoAssets = other.videoAssets;
    if (l$videoAssets != null && lOther$videoAssets != null) {
      if (l$videoAssets.length != lOther$videoAssets.length) {
        return false;
      }
      for (int i = 0; i < l$videoAssets.length; i++) {
        final l$videoAssets$entry = l$videoAssets[i];
        final lOther$videoAssets$entry = lOther$videoAssets[i];
        if (l$videoAssets$entry != lOther$videoAssets$entry) {
          return false;
        }
      }
    } else if (l$videoAssets != lOther$videoAssets) {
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

extension UtilityExtension$Query$Me$me$influencer on Query$Me$me$influencer {
  CopyWith$Query$Me$me$influencer<Query$Me$me$influencer> get copyWith =>
      CopyWith$Query$Me$me$influencer(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$influencer<TRes> {
  factory CopyWith$Query$Me$me$influencer(
    Query$Me$me$influencer instance,
    TRes Function(Query$Me$me$influencer) then,
  ) = _CopyWithImpl$Query$Me$me$influencer;

  factory CopyWith$Query$Me$me$influencer.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$influencer;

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
    String? createdAt,
    String? updatedAt,
    bool? is_liked,
    List<Query$Me$me$influencer$socialMediaLinks>? socialMediaLinks,
    List<Query$Me$me$influencer$imageAssets>? imageAssets,
    List<Query$Me$me$influencer$videoAssets>? videoAssets,
    String? $__typename,
  });
  TRes socialMediaLinks(
    Iterable<Query$Me$me$influencer$socialMediaLinks>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$socialMediaLinks<
          Query$Me$me$influencer$socialMediaLinks
        >
      >?,
    )
    _fn,
  );
  TRes imageAssets(
    Iterable<Query$Me$me$influencer$imageAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$imageAssets<
          Query$Me$me$influencer$imageAssets
        >
      >?,
    )
    _fn,
  );
  TRes videoAssets(
    Iterable<Query$Me$me$influencer$videoAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$videoAssets<
          Query$Me$me$influencer$videoAssets
        >
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$Me$me$influencer<TRes>
    implements CopyWith$Query$Me$me$influencer<TRes> {
  _CopyWithImpl$Query$Me$me$influencer(this._instance, this._then);

  final Query$Me$me$influencer _instance;

  final TRes Function(Query$Me$me$influencer) _then;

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
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? is_liked = _undefined,
    Object? socialMediaLinks = _undefined,
    Object? imageAssets = _undefined,
    Object? videoAssets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$influencer(
      id: id == _undefined ? _instance.id : (id as String?),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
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
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      socialMediaLinks: socialMediaLinks == _undefined
          ? _instance.socialMediaLinks
          : (socialMediaLinks
                as List<Query$Me$me$influencer$socialMediaLinks>?),
      imageAssets: imageAssets == _undefined
          ? _instance.imageAssets
          : (imageAssets as List<Query$Me$me$influencer$imageAssets>?),
      videoAssets: videoAssets == _undefined
          ? _instance.videoAssets
          : (videoAssets as List<Query$Me$me$influencer$videoAssets>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes socialMediaLinks(
    Iterable<Query$Me$me$influencer$socialMediaLinks>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$socialMediaLinks<
          Query$Me$me$influencer$socialMediaLinks
        >
      >?,
    )
    _fn,
  ) => call(
    socialMediaLinks: _fn(
      _instance.socialMediaLinks?.map(
        (e) => CopyWith$Query$Me$me$influencer$socialMediaLinks(e, (i) => i),
      ),
    )?.toList(),
  );

  TRes imageAssets(
    Iterable<Query$Me$me$influencer$imageAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$imageAssets<
          Query$Me$me$influencer$imageAssets
        >
      >?,
    )
    _fn,
  ) => call(
    imageAssets: _fn(
      _instance.imageAssets?.map(
        (e) => CopyWith$Query$Me$me$influencer$imageAssets(e, (i) => i),
      ),
    )?.toList(),
  );

  TRes videoAssets(
    Iterable<Query$Me$me$influencer$videoAssets>? Function(
      Iterable<
        CopyWith$Query$Me$me$influencer$videoAssets<
          Query$Me$me$influencer$videoAssets
        >
      >?,
    )
    _fn,
  ) => call(
    videoAssets: _fn(
      _instance.videoAssets?.map(
        (e) => CopyWith$Query$Me$me$influencer$videoAssets(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$Me$me$influencer<TRes>
    implements CopyWith$Query$Me$me$influencer<TRes> {
  _CopyWithStubImpl$Query$Me$me$influencer(this._res);

  TRes _res;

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
    String? createdAt,
    String? updatedAt,
    bool? is_liked,
    List<Query$Me$me$influencer$socialMediaLinks>? socialMediaLinks,
    List<Query$Me$me$influencer$imageAssets>? imageAssets,
    List<Query$Me$me$influencer$videoAssets>? videoAssets,
    String? $__typename,
  }) => _res;

  socialMediaLinks(_fn) => _res;

  imageAssets(_fn) => _res;

  videoAssets(_fn) => _res;
}

class Query$Me$me$influencer$socialMediaLinks {
  Query$Me$me$influencer$socialMediaLinks({
    this.id,
    this.influencerId,
    this.platform,
    this.linkOrHandler,
    this.createdAt,
    this.updatedAt,
    this.$__typename = 'SocialMediaLink',
  });

  factory Query$Me$me$influencer$socialMediaLinks.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$platform = json['platform'];
    final l$linkOrHandler = json['linkOrHandler'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$influencer$socialMediaLinks(
      id: (l$id as String?),
      influencerId: (l$influencerId as String?),
      platform: (l$platform as String?),
      linkOrHandler: (l$linkOrHandler as String?),
      createdAt: (l$createdAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? influencerId;

  final String? platform;

  final String? linkOrHandler;

  final String? createdAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$influencerId = influencerId;
    _resultData['influencerId'] = l$influencerId;
    final l$platform = platform;
    _resultData['platform'] = l$platform;
    final l$linkOrHandler = linkOrHandler;
    _resultData['linkOrHandler'] = l$linkOrHandler;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$influencerId = influencerId;
    final l$platform = platform;
    final l$linkOrHandler = linkOrHandler;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$influencerId,
      l$platform,
      l$linkOrHandler,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$influencer$socialMediaLinks ||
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
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$influencer$socialMediaLinks
    on Query$Me$me$influencer$socialMediaLinks {
  CopyWith$Query$Me$me$influencer$socialMediaLinks<
    Query$Me$me$influencer$socialMediaLinks
  >
  get copyWith =>
      CopyWith$Query$Me$me$influencer$socialMediaLinks(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$influencer$socialMediaLinks<TRes> {
  factory CopyWith$Query$Me$me$influencer$socialMediaLinks(
    Query$Me$me$influencer$socialMediaLinks instance,
    TRes Function(Query$Me$me$influencer$socialMediaLinks) then,
  ) = _CopyWithImpl$Query$Me$me$influencer$socialMediaLinks;

  factory CopyWith$Query$Me$me$influencer$socialMediaLinks.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$influencer$socialMediaLinks;

  TRes call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$influencer$socialMediaLinks<TRes>
    implements CopyWith$Query$Me$me$influencer$socialMediaLinks<TRes> {
  _CopyWithImpl$Query$Me$me$influencer$socialMediaLinks(
    this._instance,
    this._then,
  );

  final Query$Me$me$influencer$socialMediaLinks _instance;

  final TRes Function(Query$Me$me$influencer$socialMediaLinks) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? platform = _undefined,
    Object? linkOrHandler = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$influencer$socialMediaLinks(
      id: id == _undefined ? _instance.id : (id as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      platform: platform == _undefined
          ? _instance.platform
          : (platform as String?),
      linkOrHandler: linkOrHandler == _undefined
          ? _instance.linkOrHandler
          : (linkOrHandler as String?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$influencer$socialMediaLinks<TRes>
    implements CopyWith$Query$Me$me$influencer$socialMediaLinks<TRes> {
  _CopyWithStubImpl$Query$Me$me$influencer$socialMediaLinks(this._res);

  TRes _res;

  call({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Query$Me$me$influencer$imageAssets {
  Query$Me$me$influencer$imageAssets({
    this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.uploadedAt,
    this.updatedAt,
    this.$__typename = 'ImageAsset',
  });

  factory Query$Me$me$influencer$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$uploadedAt = json['uploadedAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$influencer$imageAssets(
      id: (l$id as String?),
      userId: (l$userId as String?),
      imageUrl: (l$imageUrl as String?),
      imageType: (l$imageType as String?),
      alt: (l$alt as String?),
      originalFilename: (l$originalFilename as String?),
      contentType: (l$contentType as String?),
      uploadedAt: (l$uploadedAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String? uploadedAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    _resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    _resultData['imageType'] = l$imageType;
    final l$alt = alt;
    _resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    _resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    _resultData['contentType'] = l$contentType;
    final l$uploadedAt = uploadedAt;
    _resultData['uploadedAt'] = l$uploadedAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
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
    final l$uploadedAt = uploadedAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$uploadedAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$influencer$imageAssets ||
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
    final l$uploadedAt = uploadedAt;
    final lOther$uploadedAt = other.uploadedAt;
    if (l$uploadedAt != lOther$uploadedAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$influencer$imageAssets
    on Query$Me$me$influencer$imageAssets {
  CopyWith$Query$Me$me$influencer$imageAssets<
    Query$Me$me$influencer$imageAssets
  >
  get copyWith => CopyWith$Query$Me$me$influencer$imageAssets(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$influencer$imageAssets<TRes> {
  factory CopyWith$Query$Me$me$influencer$imageAssets(
    Query$Me$me$influencer$imageAssets instance,
    TRes Function(Query$Me$me$influencer$imageAssets) then,
  ) = _CopyWithImpl$Query$Me$me$influencer$imageAssets;

  factory CopyWith$Query$Me$me$influencer$imageAssets.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$influencer$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$influencer$imageAssets<TRes>
    implements CopyWith$Query$Me$me$influencer$imageAssets<TRes> {
  _CopyWithImpl$Query$Me$me$influencer$imageAssets(this._instance, this._then);

  final Query$Me$me$influencer$imageAssets _instance;

  final TRes Function(Query$Me$me$influencer$imageAssets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? uploadedAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$influencer$imageAssets(
      id: id == _undefined ? _instance.id : (id as String?),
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
      uploadedAt: uploadedAt == _undefined
          ? _instance.uploadedAt
          : (uploadedAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$influencer$imageAssets<TRes>
    implements CopyWith$Query$Me$me$influencer$imageAssets<TRes> {
  _CopyWithStubImpl$Query$Me$me$influencer$imageAssets(this._res);

  TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Query$Me$me$influencer$videoAssets {
  Query$Me$me$influencer$videoAssets({
    this.id,
    this.userId,
    this.videoUrl,
    this.videoType,
    this.createdAt,
    this.updatedAt,
    this.$__typename = 'VideoAsset',
  });

  factory Query$Me$me$influencer$videoAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$videoUrl = json['videoUrl'];
    final l$videoType = json['videoType'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$influencer$videoAssets(
      id: (l$id as String?),
      userId: (l$userId as String?),
      videoUrl: (l$videoUrl as String?),
      videoType: (l$videoType as String?),
      createdAt: (l$createdAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? videoUrl;

  final String? videoType;

  final String? createdAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$videoUrl = videoUrl;
    _resultData['videoUrl'] = l$videoUrl;
    final l$videoType = videoType;
    _resultData['videoType'] = l$videoType;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$videoUrl = videoUrl;
    final l$videoType = videoType;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$videoUrl,
      l$videoType,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$influencer$videoAssets ||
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
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$influencer$videoAssets
    on Query$Me$me$influencer$videoAssets {
  CopyWith$Query$Me$me$influencer$videoAssets<
    Query$Me$me$influencer$videoAssets
  >
  get copyWith => CopyWith$Query$Me$me$influencer$videoAssets(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$influencer$videoAssets<TRes> {
  factory CopyWith$Query$Me$me$influencer$videoAssets(
    Query$Me$me$influencer$videoAssets instance,
    TRes Function(Query$Me$me$influencer$videoAssets) then,
  ) = _CopyWithImpl$Query$Me$me$influencer$videoAssets;

  factory CopyWith$Query$Me$me$influencer$videoAssets.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$influencer$videoAssets;

  TRes call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$influencer$videoAssets<TRes>
    implements CopyWith$Query$Me$me$influencer$videoAssets<TRes> {
  _CopyWithImpl$Query$Me$me$influencer$videoAssets(this._instance, this._then);

  final Query$Me$me$influencer$videoAssets _instance;

  final TRes Function(Query$Me$me$influencer$videoAssets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? videoUrl = _undefined,
    Object? videoType = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$influencer$videoAssets(
      id: id == _undefined ? _instance.id : (id as String?),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      videoUrl: videoUrl == _undefined
          ? _instance.videoUrl
          : (videoUrl as String?),
      videoType: videoType == _undefined
          ? _instance.videoType
          : (videoType as String?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$influencer$videoAssets<TRes>
    implements CopyWith$Query$Me$me$influencer$videoAssets<TRes> {
  _CopyWithStubImpl$Query$Me$me$influencer$videoAssets(this._res);

  TRes _res;

  call({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}

class Query$Me$me$imageAssets {
  Query$Me$me$imageAssets({
    this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.uploadedAt,
    this.updatedAt,
    this.$__typename = 'ImageAsset',
  });

  factory Query$Me$me$imageAssets.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$uploadedAt = json['uploadedAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$Me$me$imageAssets(
      id: (l$id as String?),
      userId: (l$userId as String?),
      imageUrl: (l$imageUrl as String?),
      imageType: (l$imageType as String?),
      alt: (l$alt as String?),
      originalFilename: (l$originalFilename as String?),
      contentType: (l$contentType as String?),
      uploadedAt: (l$uploadedAt as String?),
      updatedAt: (l$updatedAt as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String? uploadedAt;

  final String? updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    _resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    _resultData['imageType'] = l$imageType;
    final l$alt = alt;
    _resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    _resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    _resultData['contentType'] = l$contentType;
    final l$uploadedAt = uploadedAt;
    _resultData['uploadedAt'] = l$uploadedAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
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
    final l$uploadedAt = uploadedAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$uploadedAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Me$me$imageAssets || runtimeType != other.runtimeType) {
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
    final l$uploadedAt = uploadedAt;
    final lOther$uploadedAt = other.uploadedAt;
    if (l$uploadedAt != lOther$uploadedAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$Me$me$imageAssets on Query$Me$me$imageAssets {
  CopyWith$Query$Me$me$imageAssets<Query$Me$me$imageAssets> get copyWith =>
      CopyWith$Query$Me$me$imageAssets(this, (i) => i);
}

abstract class CopyWith$Query$Me$me$imageAssets<TRes> {
  factory CopyWith$Query$Me$me$imageAssets(
    Query$Me$me$imageAssets instance,
    TRes Function(Query$Me$me$imageAssets) then,
  ) = _CopyWithImpl$Query$Me$me$imageAssets;

  factory CopyWith$Query$Me$me$imageAssets.stub(TRes res) =
      _CopyWithStubImpl$Query$Me$me$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$Me$me$imageAssets<TRes>
    implements CopyWith$Query$Me$me$imageAssets<TRes> {
  _CopyWithImpl$Query$Me$me$imageAssets(this._instance, this._then);

  final Query$Me$me$imageAssets _instance;

  final TRes Function(Query$Me$me$imageAssets) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? uploadedAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Me$me$imageAssets(
      id: id == _undefined ? _instance.id : (id as String?),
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
      uploadedAt: uploadedAt == _undefined
          ? _instance.uploadedAt
          : (uploadedAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Me$me$imageAssets<TRes>
    implements CopyWith$Query$Me$me$imageAssets<TRes> {
  _CopyWithStubImpl$Query$Me$me$imageAssets(this._res);

  TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? uploadedAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
