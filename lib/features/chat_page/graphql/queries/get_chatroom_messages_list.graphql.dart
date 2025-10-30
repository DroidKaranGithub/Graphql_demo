import 'dart:async';

import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetChatroomMessages {
  factory Variables$Query$GetChatroomMessages({
    String? before,
    List<Enum$ContentType>? contentTypes,
    required bool includeDeleted,
    required int limit,
    required String chatroomId,
    List<Enum$ChatroomMessageKind>? kinds,
  }) => Variables$Query$GetChatroomMessages._({
    if (before != null) 'before': before,
    if (contentTypes != null) 'contentTypes': contentTypes,
    'includeDeleted': includeDeleted,
    'limit': limit,
    'chatroomId': chatroomId,
    if (kinds != null) 'kinds': kinds,
  });

  Variables$Query$GetChatroomMessages._(this._$data);

  factory Variables$Query$GetChatroomMessages.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('before')) {
      final l$before = data['before'];
      result$data['before'] = l$before as String?;
    }
    if (data.containsKey('contentTypes')) {
      final l$contentTypes = data['contentTypes'];
      result$data['contentTypes'] = (l$contentTypes as List<dynamic>?)
          ?.map((e) => fromJson$Enum$ContentType(e as String))
          .toList();
    }
    final l$includeDeleted = data['includeDeleted'];
    result$data['includeDeleted'] = l$includeDeleted as bool;
    final l$limit = data['limit'];
    result$data['limit'] = l$limit as int;
    final l$chatroomId = data['chatroomId'];
    result$data['chatroomId'] = l$chatroomId as String;
    if (data.containsKey('kinds')) {
      final l$kinds = data['kinds'];
      result$data['kinds'] = (l$kinds as List<dynamic>?)
          ?.map((e) => fromJson$Enum$ChatroomMessageKind(e as String))
          .toList();
    }
    return Variables$Query$GetChatroomMessages._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get before => _$data['before'] as String?;

  List<Enum$ContentType>? get contentTypes =>
      _$data['contentTypes'] as List<Enum$ContentType>?;

  bool get includeDeleted => _$data['includeDeleted'] as bool;

  int get limit => _$data['limit'] as int;

  String get chatroomId => _$data['chatroomId'] as String;

  List<Enum$ChatroomMessageKind>? get kinds =>
      _$data['kinds'] as List<Enum$ChatroomMessageKind>?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('before')) {
      final l$before = before;
      result$data['before'] = l$before;
    }
    if (_$data.containsKey('contentTypes')) {
      final l$contentTypes = contentTypes;
      result$data['contentTypes'] = l$contentTypes
          ?.map(toJson$Enum$ContentType)
          .toList();
    }
    final l$includeDeleted = includeDeleted;
    result$data['includeDeleted'] = l$includeDeleted;
    final l$limit = limit;
    result$data['limit'] = l$limit;
    final l$chatroomId = chatroomId;
    result$data['chatroomId'] = l$chatroomId;
    if (_$data.containsKey('kinds')) {
      final l$kinds = kinds;
      result$data['kinds'] = l$kinds
          ?.map(toJson$Enum$ChatroomMessageKind)
          .toList();
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetChatroomMessages<
    Variables$Query$GetChatroomMessages
  >
  get copyWith => CopyWith$Variables$Query$GetChatroomMessages(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetChatroomMessages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$before = before;
    final lOther$before = other.before;
    if (_$data.containsKey('before') != other._$data.containsKey('before')) {
      return false;
    }
    if (l$before != lOther$before) {
      return false;
    }
    final l$contentTypes = contentTypes;
    final lOther$contentTypes = other.contentTypes;
    if (_$data.containsKey('contentTypes') !=
        other._$data.containsKey('contentTypes')) {
      return false;
    }
    if (l$contentTypes != null && lOther$contentTypes != null) {
      if (l$contentTypes.length != lOther$contentTypes.length) {
        return false;
      }
      for (var i = 0; i < l$contentTypes.length; i++) {
        final l$contentTypes$entry = l$contentTypes[i];
        final lOther$contentTypes$entry = lOther$contentTypes[i];
        if (l$contentTypes$entry != lOther$contentTypes$entry) {
          return false;
        }
      }
    } else if (l$contentTypes != lOther$contentTypes) {
      return false;
    }
    final l$includeDeleted = includeDeleted;
    final lOther$includeDeleted = other.includeDeleted;
    if (l$includeDeleted != lOther$includeDeleted) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$chatroomId = chatroomId;
    final lOther$chatroomId = other.chatroomId;
    if (l$chatroomId != lOther$chatroomId) {
      return false;
    }
    final l$kinds = kinds;
    final lOther$kinds = other.kinds;
    if (_$data.containsKey('kinds') != other._$data.containsKey('kinds')) {
      return false;
    }
    if (l$kinds != null && lOther$kinds != null) {
      if (l$kinds.length != lOther$kinds.length) {
        return false;
      }
      for (var i = 0; i < l$kinds.length; i++) {
        final l$kinds$entry = l$kinds[i];
        final lOther$kinds$entry = lOther$kinds[i];
        if (l$kinds$entry != lOther$kinds$entry) {
          return false;
        }
      }
    } else if (l$kinds != lOther$kinds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$before = before;
    final l$contentTypes = contentTypes;
    final l$includeDeleted = includeDeleted;
    final l$limit = limit;
    final l$chatroomId = chatroomId;
    final l$kinds = kinds;
    return Object.hashAll([
      if (_$data.containsKey('before')) l$before else const {},
      if (_$data.containsKey('contentTypes')) l$contentTypes == null
                ? null
                : Object.hashAll(l$contentTypes.map((v) => v)) else const {},
      l$includeDeleted,
      l$limit,
      l$chatroomId,
      if (_$data.containsKey('kinds')) l$kinds == null
                ? null
                : Object.hashAll(l$kinds.map((v) => v)) else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetChatroomMessages<TRes> {
  factory CopyWith$Variables$Query$GetChatroomMessages(
    Variables$Query$GetChatroomMessages instance,
    TRes Function(Variables$Query$GetChatroomMessages) then,
  ) = _CopyWithImpl$Variables$Query$GetChatroomMessages;

  factory CopyWith$Variables$Query$GetChatroomMessages.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetChatroomMessages;

  TRes call({
    String? before,
    List<Enum$ContentType>? contentTypes,
    bool? includeDeleted,
    int? limit,
    String? chatroomId,
    List<Enum$ChatroomMessageKind>? kinds,
  });
}

class _CopyWithImpl$Variables$Query$GetChatroomMessages<TRes>
    implements CopyWith$Variables$Query$GetChatroomMessages<TRes> {
  _CopyWithImpl$Variables$Query$GetChatroomMessages(this._instance, this._then);

  final Variables$Query$GetChatroomMessages _instance;

  final TRes Function(Variables$Query$GetChatroomMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? before = _undefined,
    Object? contentTypes = _undefined,
    Object? includeDeleted = _undefined,
    Object? limit = _undefined,
    Object? chatroomId = _undefined,
    Object? kinds = _undefined,
  }) => _then(
    Variables$Query$GetChatroomMessages._({
      ..._instance._$data,
      if (before != _undefined) 'before': (before as String?),
      if (contentTypes != _undefined)
        'contentTypes': (contentTypes as List<Enum$ContentType>?),
      if (includeDeleted != _undefined && includeDeleted != null)
        'includeDeleted': (includeDeleted as bool),
      if (limit != _undefined && limit != null) 'limit': (limit as int),
      if (chatroomId != _undefined && chatroomId != null)
        'chatroomId': (chatroomId as String),
      if (kinds != _undefined)
        'kinds': (kinds as List<Enum$ChatroomMessageKind>?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetChatroomMessages<TRes>
    implements CopyWith$Variables$Query$GetChatroomMessages<TRes> {
  _CopyWithStubImpl$Variables$Query$GetChatroomMessages(this._res);

  final TRes _res;

  call({
    String? before,
    List<Enum$ContentType>? contentTypes,
    bool? includeDeleted,
    int? limit,
    String? chatroomId,
    List<Enum$ChatroomMessageKind>? kinds,
  }) => _res;
}

class Query$GetChatroomMessages {
  Query$GetChatroomMessages({
    required this.getChatroomMessages,
    this.$__typename = 'Query',
  });

  factory Query$GetChatroomMessages.fromJson(Map<String, dynamic> json) {
    final l$getChatroomMessages = json['getChatroomMessages'];
    final l$$__typename = json['__typename'];
    return Query$GetChatroomMessages(
      getChatroomMessages: (l$getChatroomMessages as List<dynamic>)
          .map(
            (e) => Query$GetChatroomMessages$getChatroomMessages.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<Query$GetChatroomMessages$getChatroomMessages> getChatroomMessages;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getChatroomMessages = getChatroomMessages;
    resultData['getChatroomMessages'] = l$getChatroomMessages
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getChatroomMessages = getChatroomMessages;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getChatroomMessages.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetChatroomMessages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getChatroomMessages = getChatroomMessages;
    final lOther$getChatroomMessages = other.getChatroomMessages;
    if (l$getChatroomMessages.length != lOther$getChatroomMessages.length) {
      return false;
    }
    for (var i = 0; i < l$getChatroomMessages.length; i++) {
      final l$getChatroomMessages$entry = l$getChatroomMessages[i];
      final lOther$getChatroomMessages$entry = lOther$getChatroomMessages[i];
      if (l$getChatroomMessages$entry != lOther$getChatroomMessages$entry) {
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

extension UtilityExtension$Query$GetChatroomMessages
    on Query$GetChatroomMessages {
  CopyWith$Query$GetChatroomMessages<Query$GetChatroomMessages> get copyWith =>
      CopyWith$Query$GetChatroomMessages(this, (i) => i);
}

abstract class CopyWith$Query$GetChatroomMessages<TRes> {
  factory CopyWith$Query$GetChatroomMessages(
    Query$GetChatroomMessages instance,
    TRes Function(Query$GetChatroomMessages) then,
  ) = _CopyWithImpl$Query$GetChatroomMessages;

  factory CopyWith$Query$GetChatroomMessages.stub(TRes res) =
      _CopyWithStubImpl$Query$GetChatroomMessages;

  TRes call({
    List<Query$GetChatroomMessages$getChatroomMessages>? getChatroomMessages,
    String? $__typename,
  });
  TRes getChatroomMessages(
    Iterable<Query$GetChatroomMessages$getChatroomMessages> Function(
      Iterable<
        CopyWith$Query$GetChatroomMessages$getChatroomMessages<
          Query$GetChatroomMessages$getChatroomMessages
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetChatroomMessages<TRes>
    implements CopyWith$Query$GetChatroomMessages<TRes> {
  _CopyWithImpl$Query$GetChatroomMessages(this._instance, this._then);

  final Query$GetChatroomMessages _instance;

  final TRes Function(Query$GetChatroomMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getChatroomMessages = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetChatroomMessages(
      getChatroomMessages:
          getChatroomMessages == _undefined || getChatroomMessages == null
          ? _instance.getChatroomMessages
          : (getChatroomMessages
                as List<Query$GetChatroomMessages$getChatroomMessages>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getChatroomMessages(
    Iterable<Query$GetChatroomMessages$getChatroomMessages> Function(
      Iterable<
        CopyWith$Query$GetChatroomMessages$getChatroomMessages<
          Query$GetChatroomMessages$getChatroomMessages
        >
      >,
    )
    fn,
  ) => call(
    getChatroomMessages: fn(
      _instance.getChatroomMessages.map(
        (e) =>
            CopyWith$Query$GetChatroomMessages$getChatroomMessages(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetChatroomMessages<TRes>
    implements CopyWith$Query$GetChatroomMessages<TRes> {
  _CopyWithStubImpl$Query$GetChatroomMessages(this._res);

  final TRes _res;

  call({
    List<Query$GetChatroomMessages$getChatroomMessages>? getChatroomMessages,
    String? $__typename,
  }) => _res;

  getChatroomMessages(fn) => _res;
}

const documentNodeQueryGetChatroomMessages = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetChatroomMessages'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'before')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'contentTypes')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'ContentType'),
              isNonNull: true,
            ),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'includeDeleted')),
          type: NamedTypeNode(
            name: NameNode(value: 'Boolean'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'chatroomId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'kinds')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'ChatroomMessageKind'),
              isNonNull: true,
            ),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getChatroomMessages'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'before'),
                value: VariableNode(name: NameNode(value: 'before')),
              ),
              ArgumentNode(
                name: NameNode(value: 'contentTypes'),
                value: VariableNode(name: NameNode(value: 'contentTypes')),
              ),
              ArgumentNode(
                name: NameNode(value: 'includeDeleted'),
                value: VariableNode(name: NameNode(value: 'includeDeleted')),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'chatroomId'),
                value: VariableNode(name: NameNode(value: 'chatroomId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'kinds'),
                value: VariableNode(name: NameNode(value: 'kinds')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'audio'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'expiresAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'mimeType'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'url'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'chatroomId'),
                ),
                FieldNode(
                  name: NameNode(value: 'contentType'),
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'kind'),
                ),
                FieldNode(
                  name: NameNode(value: 'messageId'),
                ),
                FieldNode(
                  name: NameNode(value: 'relatedMessageId'),
                ),
                FieldNode(
                  name: NameNode(value: 'text'),
                ),
                FieldNode(
                  name: NameNode(value: 'video'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'expiresAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'subtitlesUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'thumbnailUrl'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'url'),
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
Query$GetChatroomMessages _parserFn$Query$GetChatroomMessages(
  Map<String, dynamic> data,
) => Query$GetChatroomMessages.fromJson(data);
typedef OnQueryComplete$Query$GetChatroomMessages =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetChatroomMessages?);

class Options$Query$GetChatroomMessages
    extends graphql.QueryOptions<Query$GetChatroomMessages> {
  Options$Query$GetChatroomMessages({
    String? operationName,
    required Variables$Query$GetChatroomMessages variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetChatroomMessages? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetChatroomMessages? onComplete,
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
                     : _parserFn$Query$GetChatroomMessages(data),
               ),
         onError: onError,
         document: documentNodeQueryGetChatroomMessages,
         parserFn: _parserFn$Query$GetChatroomMessages,
       );

  final OnQueryComplete$Query$GetChatroomMessages? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetChatroomMessages
    extends graphql.WatchQueryOptions<Query$GetChatroomMessages> {
  WatchOptions$Query$GetChatroomMessages({
    String? operationName,
    required Variables$Query$GetChatroomMessages variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetChatroomMessages? typedOptimisticResult,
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
         document: documentNodeQueryGetChatroomMessages,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetChatroomMessages,
       );
}

class FetchMoreOptions$Query$GetChatroomMessages
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetChatroomMessages({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetChatroomMessages variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetChatroomMessages,
       );
}

extension ClientExtension$Query$GetChatroomMessages on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetChatroomMessages>>
  query$GetChatroomMessages(Options$Query$GetChatroomMessages options) async =>
      query(options);

  graphql.ObservableQuery<Query$GetChatroomMessages>
  watchQuery$GetChatroomMessages(
    WatchOptions$Query$GetChatroomMessages options,
  ) => watchQuery(options);

  void writeQuery$GetChatroomMessages({
    required Query$GetChatroomMessages data,
    required Variables$Query$GetChatroomMessages variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetChatroomMessages,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetChatroomMessages? readQuery$GetChatroomMessages({
    required Variables$Query$GetChatroomMessages variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetChatroomMessages,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetChatroomMessages.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetChatroomMessages>
useQuery$GetChatroomMessages(Options$Query$GetChatroomMessages options) =>
    graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetChatroomMessages>
useWatchQuery$GetChatroomMessages(
  WatchOptions$Query$GetChatroomMessages options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetChatroomMessages$Widget
    extends graphql_flutter.Query<Query$GetChatroomMessages> {
  const Query$GetChatroomMessages$Widget({
    super.key,
    required Options$Query$GetChatroomMessages super.options,
    required super.builder,
  });
}

class Query$GetChatroomMessages$getChatroomMessages {
  Query$GetChatroomMessages$getChatroomMessages({
    this.audio,
    required this.chatroomId,
    this.contentType,
    this.createdAt,
    this.kind,
    required this.messageId,
    this.relatedMessageId,
    this.text,
    this.video,
    this.$__typename = 'ChatroomMessage',
  });

  factory Query$GetChatroomMessages$getChatroomMessages.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$audio = json['audio'];
    final l$chatroomId = json['chatroomId'];
    final l$contentType = json['contentType'];
    final l$createdAt = json['createdAt'];
    final l$kind = json['kind'];
    final l$messageId = json['messageId'];
    final l$relatedMessageId = json['relatedMessageId'];
    final l$text = json['text'];
    final l$video = json['video'];
    final l$$__typename = json['__typename'];
    return Query$GetChatroomMessages$getChatroomMessages(
      audio: l$audio == null
          ? null
          : Query$GetChatroomMessages$getChatroomMessages$audio.fromJson(
              l$audio as Map<String, dynamic>,
            ),
      chatroomId: l$chatroomId as String,
      contentType: l$contentType == null
          ? null
          : fromJson$Enum$ContentType(l$contentType as String),
      createdAt: l$createdAt as String?,
      kind: l$kind == null
          ? null
          : fromJson$Enum$ChatroomMessageKind(l$kind as String),
      messageId: l$messageId as String,
      relatedMessageId: l$relatedMessageId as String?,
      text: l$text as String?,
      video: l$video == null
          ? null
          : Query$GetChatroomMessages$getChatroomMessages$video.fromJson(
              l$video as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetChatroomMessages$getChatroomMessages$audio? audio;

  final String chatroomId;

  final Enum$ContentType? contentType;

  final String? createdAt;

  final Enum$ChatroomMessageKind? kind;

  final String messageId;

  final String? relatedMessageId;

  final String? text;

  final Query$GetChatroomMessages$getChatroomMessages$video? video;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$audio = audio;
    resultData['audio'] = l$audio?.toJson();
    final l$chatroomId = chatroomId;
    resultData['chatroomId'] = l$chatroomId;
    final l$contentType = contentType;
    resultData['contentType'] = l$contentType == null
        ? null
        : toJson$Enum$ContentType(l$contentType);
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$kind = kind;
    resultData['kind'] = l$kind == null
        ? null
        : toJson$Enum$ChatroomMessageKind(l$kind);
    final l$messageId = messageId;
    resultData['messageId'] = l$messageId;
    final l$relatedMessageId = relatedMessageId;
    resultData['relatedMessageId'] = l$relatedMessageId;
    final l$text = text;
    resultData['text'] = l$text;
    final l$video = video;
    resultData['video'] = l$video?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$audio = audio;
    final l$chatroomId = chatroomId;
    final l$contentType = contentType;
    final l$createdAt = createdAt;
    final l$kind = kind;
    final l$messageId = messageId;
    final l$relatedMessageId = relatedMessageId;
    final l$text = text;
    final l$video = video;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$audio,
      l$chatroomId,
      l$contentType,
      l$createdAt,
      l$kind,
      l$messageId,
      l$relatedMessageId,
      l$text,
      l$video,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetChatroomMessages$getChatroomMessages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$audio = audio;
    final lOther$audio = other.audio;
    if (l$audio != lOther$audio) {
      return false;
    }
    final l$chatroomId = chatroomId;
    final lOther$chatroomId = other.chatroomId;
    if (l$chatroomId != lOther$chatroomId) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$kind = kind;
    final lOther$kind = other.kind;
    if (l$kind != lOther$kind) {
      return false;
    }
    final l$messageId = messageId;
    final lOther$messageId = other.messageId;
    if (l$messageId != lOther$messageId) {
      return false;
    }
    final l$relatedMessageId = relatedMessageId;
    final lOther$relatedMessageId = other.relatedMessageId;
    if (l$relatedMessageId != lOther$relatedMessageId) {
      return false;
    }
    final l$text = text;
    final lOther$text = other.text;
    if (l$text != lOther$text) {
      return false;
    }
    final l$video = video;
    final lOther$video = other.video;
    if (l$video != lOther$video) {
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

extension UtilityExtension$Query$GetChatroomMessages$getChatroomMessages
    on Query$GetChatroomMessages$getChatroomMessages {
  CopyWith$Query$GetChatroomMessages$getChatroomMessages<
    Query$GetChatroomMessages$getChatroomMessages
  >
  get copyWith =>
      CopyWith$Query$GetChatroomMessages$getChatroomMessages(this, (i) => i);
}

abstract class CopyWith$Query$GetChatroomMessages$getChatroomMessages<TRes> {
  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages(
    Query$GetChatroomMessages$getChatroomMessages instance,
    TRes Function(Query$GetChatroomMessages$getChatroomMessages) then,
  ) = _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages;

  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages;

  TRes call({
    Query$GetChatroomMessages$getChatroomMessages$audio? audio,
    String? chatroomId,
    Enum$ContentType? contentType,
    String? createdAt,
    Enum$ChatroomMessageKind? kind,
    String? messageId,
    String? relatedMessageId,
    String? text,
    Query$GetChatroomMessages$getChatroomMessages$video? video,
    String? $__typename,
  });
  CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<TRes> get audio;
  CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<TRes> get video;
}

class _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages<TRes>
    implements CopyWith$Query$GetChatroomMessages$getChatroomMessages<TRes> {
  _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages(
    this._instance,
    this._then,
  );

  final Query$GetChatroomMessages$getChatroomMessages _instance;

  final TRes Function(Query$GetChatroomMessages$getChatroomMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? audio = _undefined,
    Object? chatroomId = _undefined,
    Object? contentType = _undefined,
    Object? createdAt = _undefined,
    Object? kind = _undefined,
    Object? messageId = _undefined,
    Object? relatedMessageId = _undefined,
    Object? text = _undefined,
    Object? video = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetChatroomMessages$getChatroomMessages(
      audio: audio == _undefined
          ? _instance.audio
          : (audio as Query$GetChatroomMessages$getChatroomMessages$audio?),
      chatroomId: chatroomId == _undefined || chatroomId == null
          ? _instance.chatroomId
          : (chatroomId as String),
      contentType: contentType == _undefined
          ? _instance.contentType
          : (contentType as Enum$ContentType?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      kind: kind == _undefined
          ? _instance.kind
          : (kind as Enum$ChatroomMessageKind?),
      messageId: messageId == _undefined || messageId == null
          ? _instance.messageId
          : (messageId as String),
      relatedMessageId: relatedMessageId == _undefined
          ? _instance.relatedMessageId
          : (relatedMessageId as String?),
      text: text == _undefined ? _instance.text : (text as String?),
      video: video == _undefined
          ? _instance.video
          : (video as Query$GetChatroomMessages$getChatroomMessages$video?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<TRes> get audio {
    final local$audio = _instance.audio;
    return local$audio == null
        ? CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio(
            local$audio,
            (e) => call(audio: e),
          );
  }

  CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<TRes> get video {
    final local$video = _instance.video;
    return local$video == null
        ? CopyWith$Query$GetChatroomMessages$getChatroomMessages$video.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetChatroomMessages$getChatroomMessages$video(
            local$video,
            (e) => call(video: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages<TRes>
    implements CopyWith$Query$GetChatroomMessages$getChatroomMessages<TRes> {
  _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages(this._res);

  final TRes _res;

  call({
    Query$GetChatroomMessages$getChatroomMessages$audio? audio,
    String? chatroomId,
    Enum$ContentType? contentType,
    String? createdAt,
    Enum$ChatroomMessageKind? kind,
    String? messageId,
    String? relatedMessageId,
    String? text,
    Query$GetChatroomMessages$getChatroomMessages$video? video,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<TRes>
  get audio =>
      CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio.stub(_res);

  CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<TRes>
  get video =>
      CopyWith$Query$GetChatroomMessages$getChatroomMessages$video.stub(_res);
}

class Query$GetChatroomMessages$getChatroomMessages$audio {
  Query$GetChatroomMessages$getChatroomMessages$audio({
    this.expiresAt,
    this.mimeType,
    this.url,
    this.$__typename = 'Audio',
  });

  factory Query$GetChatroomMessages$getChatroomMessages$audio.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$expiresAt = json['expiresAt'];
    final l$mimeType = json['mimeType'];
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$GetChatroomMessages$getChatroomMessages$audio(
      expiresAt: l$expiresAt as String?,
      mimeType: l$mimeType as String?,
      url: l$url as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? expiresAt;

  final String? mimeType;

  final String? url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$expiresAt = expiresAt;
    resultData['expiresAt'] = l$expiresAt;
    final l$mimeType = mimeType;
    resultData['mimeType'] = l$mimeType;
    final l$url = url;
    resultData['url'] = l$url;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$expiresAt = expiresAt;
    final l$mimeType = mimeType;
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([l$expiresAt, l$mimeType, l$url, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetChatroomMessages$getChatroomMessages$audio ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$expiresAt = expiresAt;
    final lOther$expiresAt = other.expiresAt;
    if (l$expiresAt != lOther$expiresAt) {
      return false;
    }
    final l$mimeType = mimeType;
    final lOther$mimeType = other.mimeType;
    if (l$mimeType != lOther$mimeType) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$GetChatroomMessages$getChatroomMessages$audio
    on Query$GetChatroomMessages$getChatroomMessages$audio {
  CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<
    Query$GetChatroomMessages$getChatroomMessages$audio
  >
  get copyWith => CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<
  TRes
> {
  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio(
    Query$GetChatroomMessages$getChatroomMessages$audio instance,
    TRes Function(Query$GetChatroomMessages$getChatroomMessages$audio) then,
  ) = _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$audio;

  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$audio;

  TRes call({
    String? expiresAt,
    String? mimeType,
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$audio<TRes>
    implements
        CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<TRes> {
  _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$audio(
    this._instance,
    this._then,
  );

  final Query$GetChatroomMessages$getChatroomMessages$audio _instance;

  final TRes Function(Query$GetChatroomMessages$getChatroomMessages$audio)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? expiresAt = _undefined,
    Object? mimeType = _undefined,
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetChatroomMessages$getChatroomMessages$audio(
      expiresAt: expiresAt == _undefined
          ? _instance.expiresAt
          : (expiresAt as String?),
      mimeType: mimeType == _undefined
          ? _instance.mimeType
          : (mimeType as String?),
      url: url == _undefined ? _instance.url : (url as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$audio<
  TRes
>
    implements
        CopyWith$Query$GetChatroomMessages$getChatroomMessages$audio<TRes> {
  _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$audio(
    this._res,
  );

  final TRes _res;

  call({
    String? expiresAt,
    String? mimeType,
    String? url,
    String? $__typename,
  }) => _res;
}

class Query$GetChatroomMessages$getChatroomMessages$video {
  Query$GetChatroomMessages$getChatroomMessages$video({
    this.expiresAt,
    this.subtitlesUrl,
    this.thumbnailUrl,
    this.url,
    this.$__typename = 'Video',
  });

  factory Query$GetChatroomMessages$getChatroomMessages$video.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$expiresAt = json['expiresAt'];
    final l$subtitlesUrl = json['subtitlesUrl'];
    final l$thumbnailUrl = json['thumbnailUrl'];
    final l$url = json['url'];
    final l$$__typename = json['__typename'];
    return Query$GetChatroomMessages$getChatroomMessages$video(
      expiresAt: l$expiresAt as String?,
      subtitlesUrl: l$subtitlesUrl as String?,
      thumbnailUrl: l$thumbnailUrl as String?,
      url: l$url as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? expiresAt;

  final String? subtitlesUrl;

  final String? thumbnailUrl;

  final String? url;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$expiresAt = expiresAt;
    resultData['expiresAt'] = l$expiresAt;
    final l$subtitlesUrl = subtitlesUrl;
    resultData['subtitlesUrl'] = l$subtitlesUrl;
    final l$thumbnailUrl = thumbnailUrl;
    resultData['thumbnailUrl'] = l$thumbnailUrl;
    final l$url = url;
    resultData['url'] = l$url;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$expiresAt = expiresAt;
    final l$subtitlesUrl = subtitlesUrl;
    final l$thumbnailUrl = thumbnailUrl;
    final l$url = url;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$expiresAt,
      l$subtitlesUrl,
      l$thumbnailUrl,
      l$url,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetChatroomMessages$getChatroomMessages$video ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$expiresAt = expiresAt;
    final lOther$expiresAt = other.expiresAt;
    if (l$expiresAt != lOther$expiresAt) {
      return false;
    }
    final l$subtitlesUrl = subtitlesUrl;
    final lOther$subtitlesUrl = other.subtitlesUrl;
    if (l$subtitlesUrl != lOther$subtitlesUrl) {
      return false;
    }
    final l$thumbnailUrl = thumbnailUrl;
    final lOther$thumbnailUrl = other.thumbnailUrl;
    if (l$thumbnailUrl != lOther$thumbnailUrl) {
      return false;
    }
    final l$url = url;
    final lOther$url = other.url;
    if (l$url != lOther$url) {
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

extension UtilityExtension$Query$GetChatroomMessages$getChatroomMessages$video
    on Query$GetChatroomMessages$getChatroomMessages$video {
  CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<
    Query$GetChatroomMessages$getChatroomMessages$video
  >
  get copyWith => CopyWith$Query$GetChatroomMessages$getChatroomMessages$video(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<
  TRes
> {
  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages$video(
    Query$GetChatroomMessages$getChatroomMessages$video instance,
    TRes Function(Query$GetChatroomMessages$getChatroomMessages$video) then,
  ) = _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$video;

  factory CopyWith$Query$GetChatroomMessages$getChatroomMessages$video.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$video;

  TRes call({
    String? expiresAt,
    String? subtitlesUrl,
    String? thumbnailUrl,
    String? url,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$video<TRes>
    implements
        CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<TRes> {
  _CopyWithImpl$Query$GetChatroomMessages$getChatroomMessages$video(
    this._instance,
    this._then,
  );

  final Query$GetChatroomMessages$getChatroomMessages$video _instance;

  final TRes Function(Query$GetChatroomMessages$getChatroomMessages$video)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? expiresAt = _undefined,
    Object? subtitlesUrl = _undefined,
    Object? thumbnailUrl = _undefined,
    Object? url = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetChatroomMessages$getChatroomMessages$video(
      expiresAt: expiresAt == _undefined
          ? _instance.expiresAt
          : (expiresAt as String?),
      subtitlesUrl: subtitlesUrl == _undefined
          ? _instance.subtitlesUrl
          : (subtitlesUrl as String?),
      thumbnailUrl: thumbnailUrl == _undefined
          ? _instance.thumbnailUrl
          : (thumbnailUrl as String?),
      url: url == _undefined ? _instance.url : (url as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$video<
  TRes
>
    implements
        CopyWith$Query$GetChatroomMessages$getChatroomMessages$video<TRes> {
  _CopyWithStubImpl$Query$GetChatroomMessages$getChatroomMessages$video(
    this._res,
  );

  final TRes _res;

  call({
    String? expiresAt,
    String? subtitlesUrl,
    String? thumbnailUrl,
    String? url,
    String? $__typename,
  }) => _res;
}
