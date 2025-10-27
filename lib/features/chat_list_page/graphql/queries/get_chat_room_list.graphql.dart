import '../../graphql_schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetMyChatrooms {
  factory Variables$Query$GetMyChatrooms({
    required List<Enum$ChatroomMemberRole> roles,
  }) => Variables$Query$GetMyChatrooms._({r'roles': roles});

  Variables$Query$GetMyChatrooms._(this._$data);

  factory Variables$Query$GetMyChatrooms.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$roles = data['roles'];
    result$data['roles'] = (l$roles as List<dynamic>)
        .map((e) => fromJson$Enum$ChatroomMemberRole((e as String)))
        .toList();
    return Variables$Query$GetMyChatrooms._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Enum$ChatroomMemberRole> get roles =>
      (_$data['roles'] as List<Enum$ChatroomMemberRole>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$roles = roles;
    result$data['roles'] = l$roles
        .map((e) => toJson$Enum$ChatroomMemberRole(e))
        .toList();
    return result$data;
  }

  CopyWith$Variables$Query$GetMyChatrooms<Variables$Query$GetMyChatrooms>
  get copyWith => CopyWith$Variables$Query$GetMyChatrooms(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMyChatrooms ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$roles = roles;
    final lOther$roles = other.roles;
    if (l$roles.length != lOther$roles.length) {
      return false;
    }
    for (int i = 0; i < l$roles.length; i++) {
      final l$roles$entry = l$roles[i];
      final lOther$roles$entry = lOther$roles[i];
      if (l$roles$entry != lOther$roles$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$roles = roles;
    return Object.hashAll([Object.hashAll(l$roles.map((v) => v))]);
  }
}

abstract class CopyWith$Variables$Query$GetMyChatrooms<TRes> {
  factory CopyWith$Variables$Query$GetMyChatrooms(
    Variables$Query$GetMyChatrooms instance,
    TRes Function(Variables$Query$GetMyChatrooms) then,
  ) = _CopyWithImpl$Variables$Query$GetMyChatrooms;

  factory CopyWith$Variables$Query$GetMyChatrooms.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetMyChatrooms;

  TRes call({List<Enum$ChatroomMemberRole>? roles});
}

class _CopyWithImpl$Variables$Query$GetMyChatrooms<TRes>
    implements CopyWith$Variables$Query$GetMyChatrooms<TRes> {
  _CopyWithImpl$Variables$Query$GetMyChatrooms(this._instance, this._then);

  final Variables$Query$GetMyChatrooms _instance;

  final TRes Function(Variables$Query$GetMyChatrooms) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? roles = _undefined}) => _then(
    Variables$Query$GetMyChatrooms._({
      ..._instance._$data,
      if (roles != _undefined && roles != null)
        'roles': (roles as List<Enum$ChatroomMemberRole>),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetMyChatrooms<TRes>
    implements CopyWith$Variables$Query$GetMyChatrooms<TRes> {
  _CopyWithStubImpl$Variables$Query$GetMyChatrooms(this._res);

  TRes _res;

  call({List<Enum$ChatroomMemberRole>? roles}) => _res;
}

class Query$GetMyChatrooms {
  Query$GetMyChatrooms({
    required this.getMyChatrooms,
    this.$__typename = 'Query',
  });

  factory Query$GetMyChatrooms.fromJson(Map<String, dynamic> json) {
    final l$getMyChatrooms = json['getMyChatrooms'];
    final l$$__typename = json['__typename'];
    return Query$GetMyChatrooms(
      getMyChatrooms: (l$getMyChatrooms as List<dynamic>)
          .map(
            (e) => Query$GetMyChatrooms$getMyChatrooms.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetMyChatrooms$getMyChatrooms> getMyChatrooms;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getMyChatrooms = getMyChatrooms;
    _resultData['getMyChatrooms'] = l$getMyChatrooms
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getMyChatrooms = getMyChatrooms;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getMyChatrooms.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyChatrooms || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getMyChatrooms = getMyChatrooms;
    final lOther$getMyChatrooms = other.getMyChatrooms;
    if (l$getMyChatrooms.length != lOther$getMyChatrooms.length) {
      return false;
    }
    for (int i = 0; i < l$getMyChatrooms.length; i++) {
      final l$getMyChatrooms$entry = l$getMyChatrooms[i];
      final lOther$getMyChatrooms$entry = lOther$getMyChatrooms[i];
      if (l$getMyChatrooms$entry != lOther$getMyChatrooms$entry) {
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

extension UtilityExtension$Query$GetMyChatrooms on Query$GetMyChatrooms {
  CopyWith$Query$GetMyChatrooms<Query$GetMyChatrooms> get copyWith =>
      CopyWith$Query$GetMyChatrooms(this, (i) => i);
}

abstract class CopyWith$Query$GetMyChatrooms<TRes> {
  factory CopyWith$Query$GetMyChatrooms(
    Query$GetMyChatrooms instance,
    TRes Function(Query$GetMyChatrooms) then,
  ) = _CopyWithImpl$Query$GetMyChatrooms;

  factory CopyWith$Query$GetMyChatrooms.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyChatrooms;

  TRes call({
    List<Query$GetMyChatrooms$getMyChatrooms>? getMyChatrooms,
    String? $__typename,
  });
  TRes getMyChatrooms(
    Iterable<Query$GetMyChatrooms$getMyChatrooms> Function(
      Iterable<
        CopyWith$Query$GetMyChatrooms$getMyChatrooms<
          Query$GetMyChatrooms$getMyChatrooms
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetMyChatrooms<TRes>
    implements CopyWith$Query$GetMyChatrooms<TRes> {
  _CopyWithImpl$Query$GetMyChatrooms(this._instance, this._then);

  final Query$GetMyChatrooms _instance;

  final TRes Function(Query$GetMyChatrooms) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getMyChatrooms = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyChatrooms(
      getMyChatrooms: getMyChatrooms == _undefined || getMyChatrooms == null
          ? _instance.getMyChatrooms
          : (getMyChatrooms as List<Query$GetMyChatrooms$getMyChatrooms>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getMyChatrooms(
    Iterable<Query$GetMyChatrooms$getMyChatrooms> Function(
      Iterable<
        CopyWith$Query$GetMyChatrooms$getMyChatrooms<
          Query$GetMyChatrooms$getMyChatrooms
        >
      >,
    )
    _fn,
  ) => call(
    getMyChatrooms: _fn(
      _instance.getMyChatrooms.map(
        (e) => CopyWith$Query$GetMyChatrooms$getMyChatrooms(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetMyChatrooms<TRes>
    implements CopyWith$Query$GetMyChatrooms<TRes> {
  _CopyWithStubImpl$Query$GetMyChatrooms(this._res);

  TRes _res;

  call({
    List<Query$GetMyChatrooms$getMyChatrooms>? getMyChatrooms,
    String? $__typename,
  }) => _res;

  getMyChatrooms(_fn) => _res;
}

const documentNodeQueryGetMyChatrooms = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMyChatrooms'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'roles')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'ChatroomMemberRole'),
              isNonNull: true,
            ),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getMyChatrooms'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'roles'),
                value: VariableNode(name: NameNode(value: 'roles')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'displayPictureBlobPath'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'displayPictureUrl'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'organizerId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'subtitle'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'title'),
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
Query$GetMyChatrooms _parserFn$Query$GetMyChatrooms(
  Map<String, dynamic> data,
) => Query$GetMyChatrooms.fromJson(data);
typedef OnQueryComplete$Query$GetMyChatrooms =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetMyChatrooms?);

class Options$Query$GetMyChatrooms
    extends graphql.QueryOptions<Query$GetMyChatrooms> {
  Options$Query$GetMyChatrooms({
    String? operationName,
    required Variables$Query$GetMyChatrooms variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMyChatrooms? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetMyChatrooms? onComplete,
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
                 data == null ? null : _parserFn$Query$GetMyChatrooms(data),
               ),
         onError: onError,
         document: documentNodeQueryGetMyChatrooms,
         parserFn: _parserFn$Query$GetMyChatrooms,
       );

  final OnQueryComplete$Query$GetMyChatrooms? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetMyChatrooms
    extends graphql.WatchQueryOptions<Query$GetMyChatrooms> {
  WatchOptions$Query$GetMyChatrooms({
    String? operationName,
    required Variables$Query$GetMyChatrooms variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMyChatrooms? typedOptimisticResult,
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
         document: documentNodeQueryGetMyChatrooms,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetMyChatrooms,
       );
}

class FetchMoreOptions$Query$GetMyChatrooms extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetMyChatrooms({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetMyChatrooms variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetMyChatrooms,
       );
}

extension ClientExtension$Query$GetMyChatrooms on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetMyChatrooms>> query$GetMyChatrooms(
    Options$Query$GetMyChatrooms options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$GetMyChatrooms> watchQuery$GetMyChatrooms(
    WatchOptions$Query$GetMyChatrooms options,
  ) => this.watchQuery(options);

  void writeQuery$GetMyChatrooms({
    required Query$GetMyChatrooms data,
    required Variables$Query$GetMyChatrooms variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetMyChatrooms),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetMyChatrooms? readQuery$GetMyChatrooms({
    required Variables$Query$GetMyChatrooms variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetMyChatrooms),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetMyChatrooms.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetMyChatrooms> useQuery$GetMyChatrooms(
  Options$Query$GetMyChatrooms options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetMyChatrooms> useWatchQuery$GetMyChatrooms(
  WatchOptions$Query$GetMyChatrooms options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetMyChatrooms$Widget
    extends graphql_flutter.Query<Query$GetMyChatrooms> {
  Query$GetMyChatrooms$Widget({
    widgets.Key? key,
    required Options$Query$GetMyChatrooms options,
    required graphql_flutter.QueryBuilder<Query$GetMyChatrooms> builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetMyChatrooms$getMyChatrooms {
  Query$GetMyChatrooms$getMyChatrooms({
    this.displayPictureBlobPath,
    this.displayPictureUrl,
    required this.id,
    this.organizerId,
    this.subtitle,
    this.title,
    this.$__typename = 'Chatroom',
  });

  factory Query$GetMyChatrooms$getMyChatrooms.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$displayPictureBlobPath = json['displayPictureBlobPath'];
    final l$displayPictureUrl = json['displayPictureUrl'];
    final l$id = json['id'];
    final l$organizerId = json['organizerId'];
    final l$subtitle = json['subtitle'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$GetMyChatrooms$getMyChatrooms(
      displayPictureBlobPath: (l$displayPictureBlobPath as String?),
      displayPictureUrl: (l$displayPictureUrl as String?),
      id: (l$id as String),
      organizerId: (l$organizerId as String?),
      subtitle: (l$subtitle as String?),
      title: (l$title as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? displayPictureBlobPath;

  final String? displayPictureUrl;

  final String id;

  final String? organizerId;

  final String? subtitle;

  final String? title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$displayPictureBlobPath = displayPictureBlobPath;
    _resultData['displayPictureBlobPath'] = l$displayPictureBlobPath;
    final l$displayPictureUrl = displayPictureUrl;
    _resultData['displayPictureUrl'] = l$displayPictureUrl;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$organizerId = organizerId;
    _resultData['organizerId'] = l$organizerId;
    final l$subtitle = subtitle;
    _resultData['subtitle'] = l$subtitle;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$displayPictureBlobPath = displayPictureBlobPath;
    final l$displayPictureUrl = displayPictureUrl;
    final l$id = id;
    final l$organizerId = organizerId;
    final l$subtitle = subtitle;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$displayPictureBlobPath,
      l$displayPictureUrl,
      l$id,
      l$organizerId,
      l$subtitle,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMyChatrooms$getMyChatrooms ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$displayPictureBlobPath = displayPictureBlobPath;
    final lOther$displayPictureBlobPath = other.displayPictureBlobPath;
    if (l$displayPictureBlobPath != lOther$displayPictureBlobPath) {
      return false;
    }
    final l$displayPictureUrl = displayPictureUrl;
    final lOther$displayPictureUrl = other.displayPictureUrl;
    if (l$displayPictureUrl != lOther$displayPictureUrl) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$organizerId = organizerId;
    final lOther$organizerId = other.organizerId;
    if (l$organizerId != lOther$organizerId) {
      return false;
    }
    final l$subtitle = subtitle;
    final lOther$subtitle = other.subtitle;
    if (l$subtitle != lOther$subtitle) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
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

extension UtilityExtension$Query$GetMyChatrooms$getMyChatrooms
    on Query$GetMyChatrooms$getMyChatrooms {
  CopyWith$Query$GetMyChatrooms$getMyChatrooms<
    Query$GetMyChatrooms$getMyChatrooms
  >
  get copyWith => CopyWith$Query$GetMyChatrooms$getMyChatrooms(this, (i) => i);
}

abstract class CopyWith$Query$GetMyChatrooms$getMyChatrooms<TRes> {
  factory CopyWith$Query$GetMyChatrooms$getMyChatrooms(
    Query$GetMyChatrooms$getMyChatrooms instance,
    TRes Function(Query$GetMyChatrooms$getMyChatrooms) then,
  ) = _CopyWithImpl$Query$GetMyChatrooms$getMyChatrooms;

  factory CopyWith$Query$GetMyChatrooms$getMyChatrooms.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMyChatrooms$getMyChatrooms;

  TRes call({
    String? displayPictureBlobPath,
    String? displayPictureUrl,
    String? id,
    String? organizerId,
    String? subtitle,
    String? title,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMyChatrooms$getMyChatrooms<TRes>
    implements CopyWith$Query$GetMyChatrooms$getMyChatrooms<TRes> {
  _CopyWithImpl$Query$GetMyChatrooms$getMyChatrooms(this._instance, this._then);

  final Query$GetMyChatrooms$getMyChatrooms _instance;

  final TRes Function(Query$GetMyChatrooms$getMyChatrooms) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? displayPictureBlobPath = _undefined,
    Object? displayPictureUrl = _undefined,
    Object? id = _undefined,
    Object? organizerId = _undefined,
    Object? subtitle = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMyChatrooms$getMyChatrooms(
      displayPictureBlobPath: displayPictureBlobPath == _undefined
          ? _instance.displayPictureBlobPath
          : (displayPictureBlobPath as String?),
      displayPictureUrl: displayPictureUrl == _undefined
          ? _instance.displayPictureUrl
          : (displayPictureUrl as String?),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      organizerId: organizerId == _undefined
          ? _instance.organizerId
          : (organizerId as String?),
      subtitle: subtitle == _undefined
          ? _instance.subtitle
          : (subtitle as String?),
      title: title == _undefined ? _instance.title : (title as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetMyChatrooms$getMyChatrooms<TRes>
    implements CopyWith$Query$GetMyChatrooms$getMyChatrooms<TRes> {
  _CopyWithStubImpl$Query$GetMyChatrooms$getMyChatrooms(this._res);

  TRes _res;

  call({
    String? displayPictureBlobPath,
    String? displayPictureUrl,
    String? id,
    String? organizerId,
    String? subtitle,
    String? title,
    String? $__typename,
  }) => _res;
}
