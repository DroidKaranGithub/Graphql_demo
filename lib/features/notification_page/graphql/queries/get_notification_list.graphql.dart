import '../../graphql_schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetNotificationList {
  factory Variables$Query$GetNotificationList({
    List<String>? notificationType,
    double? limit,
    double? offset,
  }) => Variables$Query$GetNotificationList._({
    if (notificationType != null) r'notificationType': notificationType,
    if (limit != null) r'limit': limit,
    if (offset != null) r'offset': offset,
  });

  Variables$Query$GetNotificationList._(this._$data);

  factory Variables$Query$GetNotificationList.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('notificationType')) {
      final l$notificationType = data['notificationType'];
      result$data['notificationType'] = (l$notificationType as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = (l$limit as num?)?.toDouble();
    }
    if (data.containsKey('offset')) {
      final l$offset = data['offset'];
      result$data['offset'] = (l$offset as num?)?.toDouble();
    }
    return Variables$Query$GetNotificationList._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String>? get notificationType =>
      (_$data['notificationType'] as List<String>?);

  double? get limit => (_$data['limit'] as double?);

  double? get offset => (_$data['offset'] as double?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('notificationType')) {
      final l$notificationType = notificationType;
      result$data['notificationType'] = l$notificationType
          ?.map((e) => e)
          .toList();
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('offset')) {
      final l$offset = offset;
      result$data['offset'] = l$offset;
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetNotificationList<
    Variables$Query$GetNotificationList
  >
  get copyWith => CopyWith$Variables$Query$GetNotificationList(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetNotificationList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$notificationType = notificationType;
    final lOther$notificationType = other.notificationType;
    if (_$data.containsKey('notificationType') !=
        other._$data.containsKey('notificationType')) {
      return false;
    }
    if (l$notificationType != null && lOther$notificationType != null) {
      if (l$notificationType.length != lOther$notificationType.length) {
        return false;
      }
      for (int i = 0; i < l$notificationType.length; i++) {
        final l$notificationType$entry = l$notificationType[i];
        final lOther$notificationType$entry = lOther$notificationType[i];
        if (l$notificationType$entry != lOther$notificationType$entry) {
          return false;
        }
      }
    } else if (l$notificationType != lOther$notificationType) {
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
    final l$offset = offset;
    final lOther$offset = other.offset;
    if (_$data.containsKey('offset') != other._$data.containsKey('offset')) {
      return false;
    }
    if (l$offset != lOther$offset) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$notificationType = notificationType;
    final l$limit = limit;
    final l$offset = offset;
    return Object.hashAll([
      _$data.containsKey('notificationType')
          ? l$notificationType == null
                ? null
                : Object.hashAll(l$notificationType.map((v) => v))
          : const {},
      _$data.containsKey('limit') ? l$limit : const {},
      _$data.containsKey('offset') ? l$offset : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetNotificationList<TRes> {
  factory CopyWith$Variables$Query$GetNotificationList(
    Variables$Query$GetNotificationList instance,
    TRes Function(Variables$Query$GetNotificationList) then,
  ) = _CopyWithImpl$Variables$Query$GetNotificationList;

  factory CopyWith$Variables$Query$GetNotificationList.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetNotificationList;

  TRes call({List<String>? notificationType, double? limit, double? offset});
}

class _CopyWithImpl$Variables$Query$GetNotificationList<TRes>
    implements CopyWith$Variables$Query$GetNotificationList<TRes> {
  _CopyWithImpl$Variables$Query$GetNotificationList(this._instance, this._then);

  final Variables$Query$GetNotificationList _instance;

  final TRes Function(Variables$Query$GetNotificationList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? notificationType = _undefined,
    Object? limit = _undefined,
    Object? offset = _undefined,
  }) => _then(
    Variables$Query$GetNotificationList._({
      ..._instance._$data,
      if (notificationType != _undefined)
        'notificationType': (notificationType as List<String>?),
      if (limit != _undefined) 'limit': (limit as double?),
      if (offset != _undefined) 'offset': (offset as double?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetNotificationList<TRes>
    implements CopyWith$Variables$Query$GetNotificationList<TRes> {
  _CopyWithStubImpl$Variables$Query$GetNotificationList(this._res);

  TRes _res;

  call({List<String>? notificationType, double? limit, double? offset}) => _res;
}

class Query$GetNotificationList {
  Query$GetNotificationList({
    required this.getNotificationList,
    this.$__typename = 'Query',
  });

  factory Query$GetNotificationList.fromJson(Map<String, dynamic> json) {
    final l$getNotificationList = json['getNotificationList'];
    final l$$__typename = json['__typename'];
    return Query$GetNotificationList(
      getNotificationList:
          Query$GetNotificationList$getNotificationList.fromJson(
            (l$getNotificationList as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetNotificationList$getNotificationList getNotificationList;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getNotificationList = getNotificationList;
    _resultData['getNotificationList'] = l$getNotificationList.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getNotificationList = getNotificationList;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getNotificationList, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetNotificationList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getNotificationList = getNotificationList;
    final lOther$getNotificationList = other.getNotificationList;
    if (l$getNotificationList != lOther$getNotificationList) {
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

extension UtilityExtension$Query$GetNotificationList
    on Query$GetNotificationList {
  CopyWith$Query$GetNotificationList<Query$GetNotificationList> get copyWith =>
      CopyWith$Query$GetNotificationList(this, (i) => i);
}

abstract class CopyWith$Query$GetNotificationList<TRes> {
  factory CopyWith$Query$GetNotificationList(
    Query$GetNotificationList instance,
    TRes Function(Query$GetNotificationList) then,
  ) = _CopyWithImpl$Query$GetNotificationList;

  factory CopyWith$Query$GetNotificationList.stub(TRes res) =
      _CopyWithStubImpl$Query$GetNotificationList;

  TRes call({
    Query$GetNotificationList$getNotificationList? getNotificationList,
    String? $__typename,
  });
  CopyWith$Query$GetNotificationList$getNotificationList<TRes>
  get getNotificationList;
}

class _CopyWithImpl$Query$GetNotificationList<TRes>
    implements CopyWith$Query$GetNotificationList<TRes> {
  _CopyWithImpl$Query$GetNotificationList(this._instance, this._then);

  final Query$GetNotificationList _instance;

  final TRes Function(Query$GetNotificationList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getNotificationList = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetNotificationList(
      getNotificationList:
          getNotificationList == _undefined || getNotificationList == null
          ? _instance.getNotificationList
          : (getNotificationList
                as Query$GetNotificationList$getNotificationList),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetNotificationList$getNotificationList<TRes>
  get getNotificationList {
    final local$getNotificationList = _instance.getNotificationList;
    return CopyWith$Query$GetNotificationList$getNotificationList(
      local$getNotificationList,
      (e) => call(getNotificationList: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetNotificationList<TRes>
    implements CopyWith$Query$GetNotificationList<TRes> {
  _CopyWithStubImpl$Query$GetNotificationList(this._res);

  TRes _res;

  call({
    Query$GetNotificationList$getNotificationList? getNotificationList,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetNotificationList$getNotificationList<TRes>
  get getNotificationList =>
      CopyWith$Query$GetNotificationList$getNotificationList.stub(_res);
}

const documentNodeQueryGetNotificationList = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetNotificationList'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'notificationType')),
          type: ListTypeNode(
            type: NamedTypeNode(
              name: NameNode(value: 'String'),
              isNonNull: true,
            ),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Float'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'offset')),
          type: NamedTypeNode(name: NameNode(value: 'Float'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getNotificationList'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'notificationType'),
                value: VariableNode(name: NameNode(value: 'notificationType')),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'offset'),
                value: VariableNode(name: NameNode(value: 'offset')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'notifications'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'eventId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'eventName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'eventType'),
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
                        name: NameNode(value: 'message'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'readStatus'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'timePeriod'),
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
Query$GetNotificationList _parserFn$Query$GetNotificationList(
  Map<String, dynamic> data,
) => Query$GetNotificationList.fromJson(data);
typedef OnQueryComplete$Query$GetNotificationList =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetNotificationList?);

class Options$Query$GetNotificationList
    extends graphql.QueryOptions<Query$GetNotificationList> {
  Options$Query$GetNotificationList({
    String? operationName,
    Variables$Query$GetNotificationList? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetNotificationList? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetNotificationList? onComplete,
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
                 data == null
                     ? null
                     : _parserFn$Query$GetNotificationList(data),
               ),
         onError: onError,
         document: documentNodeQueryGetNotificationList,
         parserFn: _parserFn$Query$GetNotificationList,
       );

  final OnQueryComplete$Query$GetNotificationList? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetNotificationList
    extends graphql.WatchQueryOptions<Query$GetNotificationList> {
  WatchOptions$Query$GetNotificationList({
    String? operationName,
    Variables$Query$GetNotificationList? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetNotificationList? typedOptimisticResult,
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
         document: documentNodeQueryGetNotificationList,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetNotificationList,
       );
}

class FetchMoreOptions$Query$GetNotificationList
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetNotificationList({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetNotificationList? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetNotificationList,
       );
}

extension ClientExtension$Query$GetNotificationList on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetNotificationList>>
  query$GetNotificationList([
    Options$Query$GetNotificationList? options,
  ]) async => await this.query(options ?? Options$Query$GetNotificationList());

  graphql.ObservableQuery<Query$GetNotificationList>
  watchQuery$GetNotificationList([
    WatchOptions$Query$GetNotificationList? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetNotificationList());

  void writeQuery$GetNotificationList({
    required Query$GetNotificationList data,
    Variables$Query$GetNotificationList? variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetNotificationList,
      ),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetNotificationList? readQuery$GetNotificationList({
    Variables$Query$GetNotificationList? variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetNotificationList,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetNotificationList.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetNotificationList>
useQuery$GetNotificationList([Options$Query$GetNotificationList? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetNotificationList());
graphql.ObservableQuery<Query$GetNotificationList>
useWatchQuery$GetNotificationList([
  WatchOptions$Query$GetNotificationList? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetNotificationList(),
);

class Query$GetNotificationList$Widget
    extends graphql_flutter.Query<Query$GetNotificationList> {
  Query$GetNotificationList$Widget({
    widgets.Key? key,
    Options$Query$GetNotificationList? options,
    required graphql_flutter.QueryBuilder<Query$GetNotificationList> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetNotificationList(),
         builder: builder,
       );
}

class Query$GetNotificationList$getNotificationList {
  Query$GetNotificationList$getNotificationList({
    required this.notifications,
    this.$__typename = 'NotificationListResponse',
  });

  factory Query$GetNotificationList$getNotificationList.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$notifications = json['notifications'];
    final l$$__typename = json['__typename'];
    return Query$GetNotificationList$getNotificationList(
      notifications: (l$notifications as List<dynamic>)
          .map(
            (e) =>
                Query$GetNotificationList$getNotificationList$notifications.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetNotificationList$getNotificationList$notifications>
  notifications;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$notifications = notifications;
    _resultData['notifications'] = l$notifications
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$notifications = notifications;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$notifications.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetNotificationList$getNotificationList ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$notifications = notifications;
    final lOther$notifications = other.notifications;
    if (l$notifications.length != lOther$notifications.length) {
      return false;
    }
    for (int i = 0; i < l$notifications.length; i++) {
      final l$notifications$entry = l$notifications[i];
      final lOther$notifications$entry = lOther$notifications[i];
      if (l$notifications$entry != lOther$notifications$entry) {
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

extension UtilityExtension$Query$GetNotificationList$getNotificationList
    on Query$GetNotificationList$getNotificationList {
  CopyWith$Query$GetNotificationList$getNotificationList<
    Query$GetNotificationList$getNotificationList
  >
  get copyWith =>
      CopyWith$Query$GetNotificationList$getNotificationList(this, (i) => i);
}

abstract class CopyWith$Query$GetNotificationList$getNotificationList<TRes> {
  factory CopyWith$Query$GetNotificationList$getNotificationList(
    Query$GetNotificationList$getNotificationList instance,
    TRes Function(Query$GetNotificationList$getNotificationList) then,
  ) = _CopyWithImpl$Query$GetNotificationList$getNotificationList;

  factory CopyWith$Query$GetNotificationList$getNotificationList.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetNotificationList$getNotificationList;

  TRes call({
    List<Query$GetNotificationList$getNotificationList$notifications>?
    notifications,
    String? $__typename,
  });
  TRes notifications(
    Iterable<Query$GetNotificationList$getNotificationList$notifications>
    Function(
      Iterable<
        CopyWith$Query$GetNotificationList$getNotificationList$notifications<
          Query$GetNotificationList$getNotificationList$notifications
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetNotificationList$getNotificationList<TRes>
    implements CopyWith$Query$GetNotificationList$getNotificationList<TRes> {
  _CopyWithImpl$Query$GetNotificationList$getNotificationList(
    this._instance,
    this._then,
  );

  final Query$GetNotificationList$getNotificationList _instance;

  final TRes Function(Query$GetNotificationList$getNotificationList) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? notifications = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetNotificationList$getNotificationList(
      notifications: notifications == _undefined || notifications == null
          ? _instance.notifications
          : (notifications
                as List<
                  Query$GetNotificationList$getNotificationList$notifications
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes notifications(
    Iterable<Query$GetNotificationList$getNotificationList$notifications>
    Function(
      Iterable<
        CopyWith$Query$GetNotificationList$getNotificationList$notifications<
          Query$GetNotificationList$getNotificationList$notifications
        >
      >,
    )
    _fn,
  ) => call(
    notifications: _fn(
      _instance.notifications.map(
        (e) =>
            CopyWith$Query$GetNotificationList$getNotificationList$notifications(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetNotificationList$getNotificationList<TRes>
    implements CopyWith$Query$GetNotificationList$getNotificationList<TRes> {
  _CopyWithStubImpl$Query$GetNotificationList$getNotificationList(this._res);

  TRes _res;

  call({
    List<Query$GetNotificationList$getNotificationList$notifications>?
    notifications,
    String? $__typename,
  }) => _res;

  notifications(_fn) => _res;
}

class Query$GetNotificationList$getNotificationList$notifications {
  Query$GetNotificationList$getNotificationList$notifications({
    required this.createdAt,
    required this.eventId,
    required this.eventName,
    required this.eventType,
    required this.id,
    required this.message,
    required this.readStatus,
    required this.timePeriod,
    required this.title,
    this.$__typename = 'Notification',
  });

  factory Query$GetNotificationList$getNotificationList$notifications.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$createdAt = json['createdAt'];
    final l$eventId = json['eventId'];
    final l$eventName = json['eventName'];
    final l$eventType = json['eventType'];
    final l$id = json['id'];
    final l$message = json['message'];
    final l$readStatus = json['readStatus'];
    final l$timePeriod = json['timePeriod'];
    final l$title = json['title'];
    final l$$__typename = json['__typename'];
    return Query$GetNotificationList$getNotificationList$notifications(
      createdAt: (l$createdAt as String),
      eventId: (l$eventId as String),
      eventName: (l$eventName as String),
      eventType: (l$eventType as String),
      id: (l$id as String),
      message: (l$message as String),
      readStatus: fromJson$Enum$ReadStatus((l$readStatus as String)),
      timePeriod: (l$timePeriod as String),
      title: (l$title as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String createdAt;

  final String eventId;

  final String eventName;

  final String eventType;

  final String id;

  final String message;

  final Enum$ReadStatus readStatus;

  final String timePeriod;

  final String title;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$eventId = eventId;
    _resultData['eventId'] = l$eventId;
    final l$eventName = eventName;
    _resultData['eventName'] = l$eventName;
    final l$eventType = eventType;
    _resultData['eventType'] = l$eventType;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$readStatus = readStatus;
    _resultData['readStatus'] = toJson$Enum$ReadStatus(l$readStatus);
    final l$timePeriod = timePeriod;
    _resultData['timePeriod'] = l$timePeriod;
    final l$title = title;
    _resultData['title'] = l$title;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createdAt = createdAt;
    final l$eventId = eventId;
    final l$eventName = eventName;
    final l$eventType = eventType;
    final l$id = id;
    final l$message = message;
    final l$readStatus = readStatus;
    final l$timePeriod = timePeriod;
    final l$title = title;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$createdAt,
      l$eventId,
      l$eventName,
      l$eventType,
      l$id,
      l$message,
      l$readStatus,
      l$timePeriod,
      l$title,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetNotificationList$getNotificationList$notifications ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$eventId = eventId;
    final lOther$eventId = other.eventId;
    if (l$eventId != lOther$eventId) {
      return false;
    }
    final l$eventName = eventName;
    final lOther$eventName = other.eventName;
    if (l$eventName != lOther$eventName) {
      return false;
    }
    final l$eventType = eventType;
    final lOther$eventType = other.eventType;
    if (l$eventType != lOther$eventType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$readStatus = readStatus;
    final lOther$readStatus = other.readStatus;
    if (l$readStatus != lOther$readStatus) {
      return false;
    }
    final l$timePeriod = timePeriod;
    final lOther$timePeriod = other.timePeriod;
    if (l$timePeriod != lOther$timePeriod) {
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

extension UtilityExtension$Query$GetNotificationList$getNotificationList$notifications
    on Query$GetNotificationList$getNotificationList$notifications {
  CopyWith$Query$GetNotificationList$getNotificationList$notifications<
    Query$GetNotificationList$getNotificationList$notifications
  >
  get copyWith =>
      CopyWith$Query$GetNotificationList$getNotificationList$notifications(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetNotificationList$getNotificationList$notifications<
  TRes
> {
  factory CopyWith$Query$GetNotificationList$getNotificationList$notifications(
    Query$GetNotificationList$getNotificationList$notifications instance,
    TRes Function(Query$GetNotificationList$getNotificationList$notifications)
    then,
  ) = _CopyWithImpl$Query$GetNotificationList$getNotificationList$notifications;

  factory CopyWith$Query$GetNotificationList$getNotificationList$notifications.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetNotificationList$getNotificationList$notifications;

  TRes call({
    String? createdAt,
    String? eventId,
    String? eventName,
    String? eventType,
    String? id,
    String? message,
    Enum$ReadStatus? readStatus,
    String? timePeriod,
    String? title,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetNotificationList$getNotificationList$notifications<
  TRes
>
    implements
        CopyWith$Query$GetNotificationList$getNotificationList$notifications<
          TRes
        > {
  _CopyWithImpl$Query$GetNotificationList$getNotificationList$notifications(
    this._instance,
    this._then,
  );

  final Query$GetNotificationList$getNotificationList$notifications _instance;

  final TRes Function(
    Query$GetNotificationList$getNotificationList$notifications,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createdAt = _undefined,
    Object? eventId = _undefined,
    Object? eventName = _undefined,
    Object? eventType = _undefined,
    Object? id = _undefined,
    Object? message = _undefined,
    Object? readStatus = _undefined,
    Object? timePeriod = _undefined,
    Object? title = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetNotificationList$getNotificationList$notifications(
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      eventId: eventId == _undefined || eventId == null
          ? _instance.eventId
          : (eventId as String),
      eventName: eventName == _undefined || eventName == null
          ? _instance.eventName
          : (eventName as String),
      eventType: eventType == _undefined || eventType == null
          ? _instance.eventType
          : (eventType as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      readStatus: readStatus == _undefined || readStatus == null
          ? _instance.readStatus
          : (readStatus as Enum$ReadStatus),
      timePeriod: timePeriod == _undefined || timePeriod == null
          ? _instance.timePeriod
          : (timePeriod as String),
      title: title == _undefined || title == null
          ? _instance.title
          : (title as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetNotificationList$getNotificationList$notifications<
  TRes
>
    implements
        CopyWith$Query$GetNotificationList$getNotificationList$notifications<
          TRes
        > {
  _CopyWithStubImpl$Query$GetNotificationList$getNotificationList$notifications(
    this._res,
  );

  TRes _res;

  call({
    String? createdAt,
    String? eventId,
    String? eventName,
    String? eventType,
    String? id,
    String? message,
    Enum$ReadStatus? readStatus,
    String? timePeriod,
    String? title,
    String? $__typename,
  }) => _res;
}
