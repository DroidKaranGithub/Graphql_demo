import '../../graphql_schema/schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetCreditLogHistory {
  Query$GetCreditLogHistory({
    required this.getCreditLogHistory,
    this.$__typename = 'Query',
  });

  factory Query$GetCreditLogHistory.fromJson(Map<String, dynamic> json) {
    final l$getCreditLogHistory = json['getCreditLogHistory'];
    final l$$__typename = json['__typename'];
    return Query$GetCreditLogHistory(
      getCreditLogHistory:
          Query$GetCreditLogHistory$getCreditLogHistory.fromJson(
            (l$getCreditLogHistory as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetCreditLogHistory$getCreditLogHistory getCreditLogHistory;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getCreditLogHistory = getCreditLogHistory;
    _resultData['getCreditLogHistory'] = l$getCreditLogHistory.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getCreditLogHistory = getCreditLogHistory;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getCreditLogHistory, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCreditLogHistory ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getCreditLogHistory = getCreditLogHistory;
    final lOther$getCreditLogHistory = other.getCreditLogHistory;
    if (l$getCreditLogHistory != lOther$getCreditLogHistory) {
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

extension UtilityExtension$Query$GetCreditLogHistory
    on Query$GetCreditLogHistory {
  CopyWith$Query$GetCreditLogHistory<Query$GetCreditLogHistory> get copyWith =>
      CopyWith$Query$GetCreditLogHistory(this, (i) => i);
}

abstract class CopyWith$Query$GetCreditLogHistory<TRes> {
  factory CopyWith$Query$GetCreditLogHistory(
    Query$GetCreditLogHistory instance,
    TRes Function(Query$GetCreditLogHistory) then,
  ) = _CopyWithImpl$Query$GetCreditLogHistory;

  factory CopyWith$Query$GetCreditLogHistory.stub(TRes res) =
      _CopyWithStubImpl$Query$GetCreditLogHistory;

  TRes call({
    Query$GetCreditLogHistory$getCreditLogHistory? getCreditLogHistory,
    String? $__typename,
  });
  CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes>
  get getCreditLogHistory;
}

class _CopyWithImpl$Query$GetCreditLogHistory<TRes>
    implements CopyWith$Query$GetCreditLogHistory<TRes> {
  _CopyWithImpl$Query$GetCreditLogHistory(this._instance, this._then);

  final Query$GetCreditLogHistory _instance;

  final TRes Function(Query$GetCreditLogHistory) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getCreditLogHistory = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetCreditLogHistory(
      getCreditLogHistory:
          getCreditLogHistory == _undefined || getCreditLogHistory == null
          ? _instance.getCreditLogHistory
          : (getCreditLogHistory
                as Query$GetCreditLogHistory$getCreditLogHistory),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes>
  get getCreditLogHistory {
    final local$getCreditLogHistory = _instance.getCreditLogHistory;
    return CopyWith$Query$GetCreditLogHistory$getCreditLogHistory(
      local$getCreditLogHistory,
      (e) => call(getCreditLogHistory: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetCreditLogHistory<TRes>
    implements CopyWith$Query$GetCreditLogHistory<TRes> {
  _CopyWithStubImpl$Query$GetCreditLogHistory(this._res);

  TRes _res;

  call({
    Query$GetCreditLogHistory$getCreditLogHistory? getCreditLogHistory,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes>
  get getCreditLogHistory =>
      CopyWith$Query$GetCreditLogHistory$getCreditLogHistory.stub(_res);
}

const documentNodeQueryGetCreditLogHistory = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetCreditLogHistory'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getCreditLogHistory'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'logs'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'chatSessionId'),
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
                        name: NameNode(value: 'creditsChanged'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'currency'),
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
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'logType'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'remainingCredits'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'transactionId'),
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
                  name: NameNode(value: 'remainingCredits'),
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
Query$GetCreditLogHistory _parserFn$Query$GetCreditLogHistory(
  Map<String, dynamic> data,
) => Query$GetCreditLogHistory.fromJson(data);
typedef OnQueryComplete$Query$GetCreditLogHistory =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetCreditLogHistory?);

class Options$Query$GetCreditLogHistory
    extends graphql.QueryOptions<Query$GetCreditLogHistory> {
  Options$Query$GetCreditLogHistory({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCreditLogHistory? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetCreditLogHistory? onComplete,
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
                     : _parserFn$Query$GetCreditLogHistory(data),
               ),
         onError: onError,
         document: documentNodeQueryGetCreditLogHistory,
         parserFn: _parserFn$Query$GetCreditLogHistory,
       );

  final OnQueryComplete$Query$GetCreditLogHistory? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetCreditLogHistory
    extends graphql.WatchQueryOptions<Query$GetCreditLogHistory> {
  WatchOptions$Query$GetCreditLogHistory({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetCreditLogHistory? typedOptimisticResult,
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
         document: documentNodeQueryGetCreditLogHistory,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetCreditLogHistory,
       );
}

class FetchMoreOptions$Query$GetCreditLogHistory
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetCreditLogHistory({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetCreditLogHistory,
       );
}

extension ClientExtension$Query$GetCreditLogHistory on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetCreditLogHistory>>
  query$GetCreditLogHistory([
    Options$Query$GetCreditLogHistory? options,
  ]) async => await this.query(options ?? Options$Query$GetCreditLogHistory());

  graphql.ObservableQuery<Query$GetCreditLogHistory>
  watchQuery$GetCreditLogHistory([
    WatchOptions$Query$GetCreditLogHistory? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetCreditLogHistory());

  void writeQuery$GetCreditLogHistory({
    required Query$GetCreditLogHistory data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetCreditLogHistory,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetCreditLogHistory? readQuery$GetCreditLogHistory({
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetCreditLogHistory,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetCreditLogHistory.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetCreditLogHistory>
useQuery$GetCreditLogHistory([Options$Query$GetCreditLogHistory? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetCreditLogHistory());
graphql.ObservableQuery<Query$GetCreditLogHistory>
useWatchQuery$GetCreditLogHistory([
  WatchOptions$Query$GetCreditLogHistory? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetCreditLogHistory(),
);

class Query$GetCreditLogHistory$Widget
    extends graphql_flutter.Query<Query$GetCreditLogHistory> {
  Query$GetCreditLogHistory$Widget({
    widgets.Key? key,
    Options$Query$GetCreditLogHistory? options,
    required graphql_flutter.QueryBuilder<Query$GetCreditLogHistory> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetCreditLogHistory(),
         builder: builder,
       );
}

class Query$GetCreditLogHistory$getCreditLogHistory {
  Query$GetCreditLogHistory$getCreditLogHistory({
    required this.logs,
    required this.remainingCredits,
    this.$__typename = 'CreditLogHistory',
  });

  factory Query$GetCreditLogHistory$getCreditLogHistory.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$logs = json['logs'];
    final l$remainingCredits = json['remainingCredits'];
    final l$$__typename = json['__typename'];
    return Query$GetCreditLogHistory$getCreditLogHistory(
      logs: (l$logs as List<dynamic>)
          .map(
            (e) => Query$GetCreditLogHistory$getCreditLogHistory$logs.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      remainingCredits: (l$remainingCredits as int),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetCreditLogHistory$getCreditLogHistory$logs> logs;

  final int remainingCredits;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$logs = logs;
    _resultData['logs'] = l$logs.map((e) => e.toJson()).toList();
    final l$remainingCredits = remainingCredits;
    _resultData['remainingCredits'] = l$remainingCredits;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$logs = logs;
    final l$remainingCredits = remainingCredits;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$logs.map((v) => v)),
      l$remainingCredits,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCreditLogHistory$getCreditLogHistory ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$logs = logs;
    final lOther$logs = other.logs;
    if (l$logs.length != lOther$logs.length) {
      return false;
    }
    for (int i = 0; i < l$logs.length; i++) {
      final l$logs$entry = l$logs[i];
      final lOther$logs$entry = lOther$logs[i];
      if (l$logs$entry != lOther$logs$entry) {
        return false;
      }
    }
    final l$remainingCredits = remainingCredits;
    final lOther$remainingCredits = other.remainingCredits;
    if (l$remainingCredits != lOther$remainingCredits) {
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

extension UtilityExtension$Query$GetCreditLogHistory$getCreditLogHistory
    on Query$GetCreditLogHistory$getCreditLogHistory {
  CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<
    Query$GetCreditLogHistory$getCreditLogHistory
  >
  get copyWith =>
      CopyWith$Query$GetCreditLogHistory$getCreditLogHistory(this, (i) => i);
}

abstract class CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes> {
  factory CopyWith$Query$GetCreditLogHistory$getCreditLogHistory(
    Query$GetCreditLogHistory$getCreditLogHistory instance,
    TRes Function(Query$GetCreditLogHistory$getCreditLogHistory) then,
  ) = _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory;

  factory CopyWith$Query$GetCreditLogHistory$getCreditLogHistory.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory;

  TRes call({
    List<Query$GetCreditLogHistory$getCreditLogHistory$logs>? logs,
    int? remainingCredits,
    String? $__typename,
  });
  TRes logs(
    Iterable<Query$GetCreditLogHistory$getCreditLogHistory$logs> Function(
      Iterable<
        CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<
          Query$GetCreditLogHistory$getCreditLogHistory$logs
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory<TRes>
    implements CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes> {
  _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory(
    this._instance,
    this._then,
  );

  final Query$GetCreditLogHistory$getCreditLogHistory _instance;

  final TRes Function(Query$GetCreditLogHistory$getCreditLogHistory) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? logs = _undefined,
    Object? remainingCredits = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetCreditLogHistory$getCreditLogHistory(
      logs: logs == _undefined || logs == null
          ? _instance.logs
          : (logs as List<Query$GetCreditLogHistory$getCreditLogHistory$logs>),
      remainingCredits:
          remainingCredits == _undefined || remainingCredits == null
          ? _instance.remainingCredits
          : (remainingCredits as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes logs(
    Iterable<Query$GetCreditLogHistory$getCreditLogHistory$logs> Function(
      Iterable<
        CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<
          Query$GetCreditLogHistory$getCreditLogHistory$logs
        >
      >,
    )
    _fn,
  ) => call(
    logs: _fn(
      _instance.logs.map(
        (e) => CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory<TRes>
    implements CopyWith$Query$GetCreditLogHistory$getCreditLogHistory<TRes> {
  _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory(this._res);

  TRes _res;

  call({
    List<Query$GetCreditLogHistory$getCreditLogHistory$logs>? logs,
    int? remainingCredits,
    String? $__typename,
  }) => _res;

  logs(_fn) => _res;
}

class Query$GetCreditLogHistory$getCreditLogHistory$logs {
  Query$GetCreditLogHistory$getCreditLogHistory$logs({
    required this.amount,
    this.chatSessionId,
    required this.createdAt,
    required this.creditsChanged,
    required this.currency,
    required this.description,
    required this.id,
    required this.logType,
    required this.remainingCredits,
    required this.transactionId,
    required this.userId,
    this.$__typename = 'CreditLog',
  });

  factory Query$GetCreditLogHistory$getCreditLogHistory$logs.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$chatSessionId = json['chatSessionId'];
    final l$createdAt = json['createdAt'];
    final l$creditsChanged = json['creditsChanged'];
    final l$currency = json['currency'];
    final l$description = json['description'];
    final l$id = json['id'];
    final l$logType = json['logType'];
    final l$remainingCredits = json['remainingCredits'];
    final l$transactionId = json['transactionId'];
    final l$userId = json['userId'];
    final l$$__typename = json['__typename'];
    return Query$GetCreditLogHistory$getCreditLogHistory$logs(
      amount: (l$amount as num).toDouble(),
      chatSessionId: (l$chatSessionId as String?),
      createdAt: (l$createdAt as String),
      creditsChanged: (l$creditsChanged as int),
      currency: (l$currency as String),
      description: (l$description as String),
      id: (l$id as String),
      logType: fromJson$Enum$CreditLogType((l$logType as String)),
      remainingCredits: (l$remainingCredits as int),
      transactionId: (l$transactionId as String),
      userId: (l$userId as String),
      $__typename: (l$$__typename as String),
    );
  }

  final double amount;

  final String? chatSessionId;

  final String createdAt;

  final int creditsChanged;

  final String currency;

  final String description;

  final String id;

  final Enum$CreditLogType logType;

  final int remainingCredits;

  final String transactionId;

  final String userId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$chatSessionId = chatSessionId;
    _resultData['chatSessionId'] = l$chatSessionId;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$creditsChanged = creditsChanged;
    _resultData['creditsChanged'] = l$creditsChanged;
    final l$currency = currency;
    _resultData['currency'] = l$currency;
    final l$description = description;
    _resultData['description'] = l$description;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$logType = logType;
    _resultData['logType'] = toJson$Enum$CreditLogType(l$logType);
    final l$remainingCredits = remainingCredits;
    _resultData['remainingCredits'] = l$remainingCredits;
    final l$transactionId = transactionId;
    _resultData['transactionId'] = l$transactionId;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$chatSessionId = chatSessionId;
    final l$createdAt = createdAt;
    final l$creditsChanged = creditsChanged;
    final l$currency = currency;
    final l$description = description;
    final l$id = id;
    final l$logType = logType;
    final l$remainingCredits = remainingCredits;
    final l$transactionId = transactionId;
    final l$userId = userId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$chatSessionId,
      l$createdAt,
      l$creditsChanged,
      l$currency,
      l$description,
      l$id,
      l$logType,
      l$remainingCredits,
      l$transactionId,
      l$userId,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetCreditLogHistory$getCreditLogHistory$logs ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$chatSessionId = chatSessionId;
    final lOther$chatSessionId = other.chatSessionId;
    if (l$chatSessionId != lOther$chatSessionId) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$creditsChanged = creditsChanged;
    final lOther$creditsChanged = other.creditsChanged;
    if (l$creditsChanged != lOther$creditsChanged) {
      return false;
    }
    final l$currency = currency;
    final lOther$currency = other.currency;
    if (l$currency != lOther$currency) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$logType = logType;
    final lOther$logType = other.logType;
    if (l$logType != lOther$logType) {
      return false;
    }
    final l$remainingCredits = remainingCredits;
    final lOther$remainingCredits = other.remainingCredits;
    if (l$remainingCredits != lOther$remainingCredits) {
      return false;
    }
    final l$transactionId = transactionId;
    final lOther$transactionId = other.transactionId;
    if (l$transactionId != lOther$transactionId) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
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

extension UtilityExtension$Query$GetCreditLogHistory$getCreditLogHistory$logs
    on Query$GetCreditLogHistory$getCreditLogHistory$logs {
  CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<
    Query$GetCreditLogHistory$getCreditLogHistory$logs
  >
  get copyWith => CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<
  TRes
> {
  factory CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs(
    Query$GetCreditLogHistory$getCreditLogHistory$logs instance,
    TRes Function(Query$GetCreditLogHistory$getCreditLogHistory$logs) then,
  ) = _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs;

  factory CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs;

  TRes call({
    double? amount,
    String? chatSessionId,
    String? createdAt,
    int? creditsChanged,
    String? currency,
    String? description,
    String? id,
    Enum$CreditLogType? logType,
    int? remainingCredits,
    String? transactionId,
    String? userId,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs<TRes>
    implements
        CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<TRes> {
  _CopyWithImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs(
    this._instance,
    this._then,
  );

  final Query$GetCreditLogHistory$getCreditLogHistory$logs _instance;

  final TRes Function(Query$GetCreditLogHistory$getCreditLogHistory$logs) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? chatSessionId = _undefined,
    Object? createdAt = _undefined,
    Object? creditsChanged = _undefined,
    Object? currency = _undefined,
    Object? description = _undefined,
    Object? id = _undefined,
    Object? logType = _undefined,
    Object? remainingCredits = _undefined,
    Object? transactionId = _undefined,
    Object? userId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetCreditLogHistory$getCreditLogHistory$logs(
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as double),
      chatSessionId: chatSessionId == _undefined
          ? _instance.chatSessionId
          : (chatSessionId as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      creditsChanged: creditsChanged == _undefined || creditsChanged == null
          ? _instance.creditsChanged
          : (creditsChanged as int),
      currency: currency == _undefined || currency == null
          ? _instance.currency
          : (currency as String),
      description: description == _undefined || description == null
          ? _instance.description
          : (description as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      logType: logType == _undefined || logType == null
          ? _instance.logType
          : (logType as Enum$CreditLogType),
      remainingCredits:
          remainingCredits == _undefined || remainingCredits == null
          ? _instance.remainingCredits
          : (remainingCredits as int),
      transactionId: transactionId == _undefined || transactionId == null
          ? _instance.transactionId
          : (transactionId as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs<TRes>
    implements
        CopyWith$Query$GetCreditLogHistory$getCreditLogHistory$logs<TRes> {
  _CopyWithStubImpl$Query$GetCreditLogHistory$getCreditLogHistory$logs(
    this._res,
  );

  TRes _res;

  call({
    double? amount,
    String? chatSessionId,
    String? createdAt,
    int? creditsChanged,
    String? currency,
    String? description,
    String? id,
    Enum$CreditLogType? logType,
    int? remainingCredits,
    String? transactionId,
    String? userId,
    String? $__typename,
  }) => _res;
}
