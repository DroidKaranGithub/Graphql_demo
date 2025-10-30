import 'dart:async';

import 'package:flutter_avatar_connex/features/subscribe_chat/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$Query {
  factory Variables$Query$Query({
    required List<Input$ChatroomMemberInput> members,
  }) => Variables$Query$Query._({'members': members});

  Variables$Query$Query._(this._$data);

  factory Variables$Query$Query.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$members = data['members'];
    result$data['members'] = (l$members as List<dynamic>)
        .map(
          (e) =>
              Input$ChatroomMemberInput.fromJson(e as Map<String, dynamic>),
        )
        .toList();
    return Variables$Query$Query._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$ChatroomMemberInput> get members =>
      _$data['members'] as List<Input$ChatroomMemberInput>;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$members = members;
    result$data['members'] = l$members.map((e) => e.toJson()).toList();
    return result$data;
  }

  CopyWith$Variables$Query$Query<Variables$Query$Query> get copyWith =>
      CopyWith$Variables$Query$Query(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$Query || runtimeType != other.runtimeType) {
      return false;
    }
    final l$members = members;
    final lOther$members = other.members;
    if (l$members.length != lOther$members.length) {
      return false;
    }
    for (var i = 0; i < l$members.length; i++) {
      final l$members$entry = l$members[i];
      final lOther$members$entry = lOther$members[i];
      if (l$members$entry != lOther$members$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$members = members;
    return Object.hashAll([Object.hashAll(l$members.map((v) => v))]);
  }
}

abstract class CopyWith$Variables$Query$Query<TRes> {
  factory CopyWith$Variables$Query$Query(
    Variables$Query$Query instance,
    TRes Function(Variables$Query$Query) then,
  ) = _CopyWithImpl$Variables$Query$Query;

  factory CopyWith$Variables$Query$Query.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$Query;

  TRes call({List<Input$ChatroomMemberInput>? members});
}

class _CopyWithImpl$Variables$Query$Query<TRes>
    implements CopyWith$Variables$Query$Query<TRes> {
  _CopyWithImpl$Variables$Query$Query(this._instance, this._then);

  final Variables$Query$Query _instance;

  final TRes Function(Variables$Query$Query) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? members = _undefined}) => _then(
    Variables$Query$Query._({
      ..._instance._$data,
      if (members != _undefined && members != null)
        'members': (members as List<Input$ChatroomMemberInput>),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$Query<TRes>
    implements CopyWith$Variables$Query$Query<TRes> {
  _CopyWithStubImpl$Variables$Query$Query(this._res);

  final TRes _res;

  call({List<Input$ChatroomMemberInput>? members}) => _res;
}

class Query$Query {
  Query$Query({this.getChatroomIdWithMembers, this.$__typename = 'Query'});

  factory Query$Query.fromJson(Map<String, dynamic> json) {
    final l$getChatroomIdWithMembers = json['getChatroomIdWithMembers'];
    final l$$__typename = json['__typename'];
    return Query$Query(
      getChatroomIdWithMembers: l$getChatroomIdWithMembers as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? getChatroomIdWithMembers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getChatroomIdWithMembers = getChatroomIdWithMembers;
    resultData['getChatroomIdWithMembers'] = l$getChatroomIdWithMembers;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getChatroomIdWithMembers = getChatroomIdWithMembers;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getChatroomIdWithMembers, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$Query || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getChatroomIdWithMembers = getChatroomIdWithMembers;
    final lOther$getChatroomIdWithMembers = other.getChatroomIdWithMembers;
    if (l$getChatroomIdWithMembers != lOther$getChatroomIdWithMembers) {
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

extension UtilityExtension$Query$Query on Query$Query {
  CopyWith$Query$Query<Query$Query> get copyWith =>
      CopyWith$Query$Query(this, (i) => i);
}

abstract class CopyWith$Query$Query<TRes> {
  factory CopyWith$Query$Query(
    Query$Query instance,
    TRes Function(Query$Query) then,
  ) = _CopyWithImpl$Query$Query;

  factory CopyWith$Query$Query.stub(TRes res) = _CopyWithStubImpl$Query$Query;

  TRes call({String? getChatroomIdWithMembers, String? $__typename});
}

class _CopyWithImpl$Query$Query<TRes> implements CopyWith$Query$Query<TRes> {
  _CopyWithImpl$Query$Query(this._instance, this._then);

  final Query$Query _instance;

  final TRes Function(Query$Query) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getChatroomIdWithMembers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$Query(
      getChatroomIdWithMembers: getChatroomIdWithMembers == _undefined
          ? _instance.getChatroomIdWithMembers
          : (getChatroomIdWithMembers as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$Query<TRes>
    implements CopyWith$Query$Query<TRes> {
  _CopyWithStubImpl$Query$Query(this._res);

  final TRes _res;

  call({String? getChatroomIdWithMembers, String? $__typename}) => _res;
}

const documentNodeQueryQuery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'Query'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'members')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'ChatroomMemberInput'),
              isNonNull: true,
            ),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getChatroomIdWithMembers'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'members'),
                value: VariableNode(name: NameNode(value: 'members')),
              ),
            ],
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Query$Query _parserFn$Query$Query(Map<String, dynamic> data) =>
    Query$Query.fromJson(data);
typedef OnQueryComplete$Query$Query =
    FutureOr<void> Function(Map<String, dynamic>?, Query$Query?);

class Options$Query$Query extends graphql.QueryOptions<Query$Query> {
  Options$Query$Query({
    String? operationName,
    required Variables$Query$Query variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Query? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$Query? onComplete,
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
                 data == null ? null : _parserFn$Query$Query(data),
               ),
         onError: onError,
         document: documentNodeQueryQuery,
         parserFn: _parserFn$Query$Query,
       );

  final OnQueryComplete$Query$Query? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$Query extends graphql.WatchQueryOptions<Query$Query> {
  WatchOptions$Query$Query({
    String? operationName,
    required Variables$Query$Query variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$Query? typedOptimisticResult,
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
         document: documentNodeQueryQuery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$Query,
       );
}

class FetchMoreOptions$Query$Query extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$Query({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$Query variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryQuery,
       );
}

extension ClientExtension$Query$Query on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$Query>> query$Query(
    Options$Query$Query options,
  ) async => query(options);

  graphql.ObservableQuery<Query$Query> watchQuery$Query(
    WatchOptions$Query$Query options,
  ) => watchQuery(options);

  void writeQuery$Query({
    required Query$Query data,
    required Variables$Query$Query variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryQuery),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$Query? readQuery$Query({
    required Variables$Query$Query variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryQuery),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$Query.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$Query> useQuery$Query(
  Options$Query$Query options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$Query> useWatchQuery$Query(
  WatchOptions$Query$Query options,
) => graphql_flutter.useWatchQuery(options);

class Query$Query$Widget extends graphql_flutter.Query<Query$Query> {
  const Query$Query$Widget({
    super.key,
    required Options$Query$Query super.options,
    required super.builder,
  });
}
