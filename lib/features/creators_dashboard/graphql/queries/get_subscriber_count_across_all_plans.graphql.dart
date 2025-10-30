import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetSubscriberCountAcrossAllPlans {
  factory Variables$Query$GetSubscriberCountAcrossAllPlans({
    required String influencerId,
  }) => Variables$Query$GetSubscriberCountAcrossAllPlans._({
    'influencerId': influencerId,
  });

  Variables$Query$GetSubscriberCountAcrossAllPlans._(this._$data);

  factory Variables$Query$GetSubscriberCountAcrossAllPlans.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$influencerId = data['influencerId'];
    result$data['influencerId'] = l$influencerId as String;
    return Variables$Query$GetSubscriberCountAcrossAllPlans._(result$data);
  }

  Map<String, dynamic> _$data;

  String get influencerId => _$data['influencerId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$influencerId = influencerId;
    result$data['influencerId'] = l$influencerId;
    return result$data;
  }

  CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans<
    Variables$Query$GetSubscriberCountAcrossAllPlans
  >
  get copyWith =>
      CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetSubscriberCountAcrossAllPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$influencerId = influencerId;
    return Object.hashAll([l$influencerId]);
  }
}

abstract class CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  factory CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans(
    Variables$Query$GetSubscriberCountAcrossAllPlans instance,
    TRes Function(Variables$Query$GetSubscriberCountAcrossAllPlans) then,
  ) = _CopyWithImpl$Variables$Query$GetSubscriberCountAcrossAllPlans;

  factory CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Query$GetSubscriberCountAcrossAllPlans;

  TRes call({String? influencerId});
}

class _CopyWithImpl$Variables$Query$GetSubscriberCountAcrossAllPlans<TRes>
    implements CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  _CopyWithImpl$Variables$Query$GetSubscriberCountAcrossAllPlans(
    this._instance,
    this._then,
  );

  final Variables$Query$GetSubscriberCountAcrossAllPlans _instance;

  final TRes Function(Variables$Query$GetSubscriberCountAcrossAllPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? influencerId = _undefined}) => _then(
    Variables$Query$GetSubscriberCountAcrossAllPlans._({
      ..._instance._$data,
      if (influencerId != _undefined && influencerId != null)
        'influencerId': (influencerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetSubscriberCountAcrossAllPlans<TRes>
    implements CopyWith$Variables$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  _CopyWithStubImpl$Variables$Query$GetSubscriberCountAcrossAllPlans(this._res);

  final TRes _res;

  call({String? influencerId}) => _res;
}

class Query$GetSubscriberCountAcrossAllPlans {
  Query$GetSubscriberCountAcrossAllPlans({
    this.getSubscriberCountAcrossAllPlans,
    this.$__typename = 'Query',
  });

  factory Query$GetSubscriberCountAcrossAllPlans.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$getSubscriberCountAcrossAllPlans =
        json['getSubscriberCountAcrossAllPlans'];
    final l$$__typename = json['__typename'];
    return Query$GetSubscriberCountAcrossAllPlans(
      getSubscriberCountAcrossAllPlans:
          l$getSubscriberCountAcrossAllPlans == null
          ? null
          : Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans.fromJson(
              l$getSubscriberCountAcrossAllPlans as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans?
  getSubscriberCountAcrossAllPlans;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getSubscriberCountAcrossAllPlans = getSubscriberCountAcrossAllPlans;
    resultData['getSubscriberCountAcrossAllPlans'] =
        l$getSubscriberCountAcrossAllPlans?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getSubscriberCountAcrossAllPlans = getSubscriberCountAcrossAllPlans;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getSubscriberCountAcrossAllPlans, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetSubscriberCountAcrossAllPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getSubscriberCountAcrossAllPlans = getSubscriberCountAcrossAllPlans;
    final lOther$getSubscriberCountAcrossAllPlans =
        other.getSubscriberCountAcrossAllPlans;
    if (l$getSubscriberCountAcrossAllPlans !=
        lOther$getSubscriberCountAcrossAllPlans) {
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

extension UtilityExtension$Query$GetSubscriberCountAcrossAllPlans
    on Query$GetSubscriberCountAcrossAllPlans {
  CopyWith$Query$GetSubscriberCountAcrossAllPlans<
    Query$GetSubscriberCountAcrossAllPlans
  >
  get copyWith =>
      CopyWith$Query$GetSubscriberCountAcrossAllPlans(this, (i) => i);
}

abstract class CopyWith$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  factory CopyWith$Query$GetSubscriberCountAcrossAllPlans(
    Query$GetSubscriberCountAcrossAllPlans instance,
    TRes Function(Query$GetSubscriberCountAcrossAllPlans) then,
  ) = _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans;

  factory CopyWith$Query$GetSubscriberCountAcrossAllPlans.stub(TRes res) =
      _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans;

  TRes call({
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans?
    getSubscriberCountAcrossAllPlans,
    String? $__typename,
  });
  CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
    TRes
  >
  get getSubscriberCountAcrossAllPlans;
}

class _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans<TRes>
    implements CopyWith$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans(
    this._instance,
    this._then,
  );

  final Query$GetSubscriberCountAcrossAllPlans _instance;

  final TRes Function(Query$GetSubscriberCountAcrossAllPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getSubscriberCountAcrossAllPlans = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetSubscriberCountAcrossAllPlans(
      getSubscriberCountAcrossAllPlans:
          getSubscriberCountAcrossAllPlans == _undefined
          ? _instance.getSubscriberCountAcrossAllPlans
          : (getSubscriberCountAcrossAllPlans
                as Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
    TRes
  >
  get getSubscriberCountAcrossAllPlans {
    final local$getSubscriberCountAcrossAllPlans =
        _instance.getSubscriberCountAcrossAllPlans;
    return local$getSubscriberCountAcrossAllPlans == null
        ? CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
            local$getSubscriberCountAcrossAllPlans,
            (e) => call(getSubscriberCountAcrossAllPlans: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans<TRes>
    implements CopyWith$Query$GetSubscriberCountAcrossAllPlans<TRes> {
  _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans(this._res);

  final TRes _res;

  call({
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans?
    getSubscriberCountAcrossAllPlans,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
    TRes
  >
  get getSubscriberCountAcrossAllPlans =>
      CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans.stub(
        _res,
      );
}

const documentNodeQueryGetSubscriberCountAcrossAllPlans = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetSubscriberCountAcrossAllPlans'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'influencerId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getSubscriberCountAcrossAllPlans'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'influencerId'),
                value: VariableNode(name: NameNode(value: 'influencerId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'totalSubscribers'),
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
Query$GetSubscriberCountAcrossAllPlans
_parserFn$Query$GetSubscriberCountAcrossAllPlans(Map<String, dynamic> data) =>
    Query$GetSubscriberCountAcrossAllPlans.fromJson(data);
typedef OnQueryComplete$Query$GetSubscriberCountAcrossAllPlans =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetSubscriberCountAcrossAllPlans?,
    );

class Options$Query$GetSubscriberCountAcrossAllPlans
    extends graphql.QueryOptions<Query$GetSubscriberCountAcrossAllPlans> {
  Options$Query$GetSubscriberCountAcrossAllPlans({
    String? operationName,
    required Variables$Query$GetSubscriberCountAcrossAllPlans variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetSubscriberCountAcrossAllPlans? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetSubscriberCountAcrossAllPlans? onComplete,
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
                     : _parserFn$Query$GetSubscriberCountAcrossAllPlans(data),
               ),
         onError: onError,
         document: documentNodeQueryGetSubscriberCountAcrossAllPlans,
         parserFn: _parserFn$Query$GetSubscriberCountAcrossAllPlans,
       );

  final OnQueryComplete$Query$GetSubscriberCountAcrossAllPlans?
  onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetSubscriberCountAcrossAllPlans
    extends graphql.WatchQueryOptions<Query$GetSubscriberCountAcrossAllPlans> {
  WatchOptions$Query$GetSubscriberCountAcrossAllPlans({
    String? operationName,
    required Variables$Query$GetSubscriberCountAcrossAllPlans variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetSubscriberCountAcrossAllPlans? typedOptimisticResult,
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
         document: documentNodeQueryGetSubscriberCountAcrossAllPlans,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetSubscriberCountAcrossAllPlans,
       );
}

class FetchMoreOptions$Query$GetSubscriberCountAcrossAllPlans
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetSubscriberCountAcrossAllPlans({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetSubscriberCountAcrossAllPlans variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetSubscriberCountAcrossAllPlans,
       );
}

extension ClientExtension$Query$GetSubscriberCountAcrossAllPlans
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetSubscriberCountAcrossAllPlans>>
  query$GetSubscriberCountAcrossAllPlans(
    Options$Query$GetSubscriberCountAcrossAllPlans options,
  ) async => query(options);

  graphql.ObservableQuery<Query$GetSubscriberCountAcrossAllPlans>
  watchQuery$GetSubscriberCountAcrossAllPlans(
    WatchOptions$Query$GetSubscriberCountAcrossAllPlans options,
  ) => watchQuery(options);

  void writeQuery$GetSubscriberCountAcrossAllPlans({
    required Query$GetSubscriberCountAcrossAllPlans data,
    required Variables$Query$GetSubscriberCountAcrossAllPlans variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetSubscriberCountAcrossAllPlans,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetSubscriberCountAcrossAllPlans?
  readQuery$GetSubscriberCountAcrossAllPlans({
    required Variables$Query$GetSubscriberCountAcrossAllPlans variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetSubscriberCountAcrossAllPlans,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$GetSubscriberCountAcrossAllPlans.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetSubscriberCountAcrossAllPlans>
useQuery$GetSubscriberCountAcrossAllPlans(
  Options$Query$GetSubscriberCountAcrossAllPlans options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetSubscriberCountAcrossAllPlans>
useWatchQuery$GetSubscriberCountAcrossAllPlans(
  WatchOptions$Query$GetSubscriberCountAcrossAllPlans options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetSubscriberCountAcrossAllPlans$Widget
    extends graphql_flutter.Query<Query$GetSubscriberCountAcrossAllPlans> {
  Query$GetSubscriberCountAcrossAllPlans$Widget({
    widgets.Key? key,
    required Options$Query$GetSubscriberCountAcrossAllPlans options,
    required graphql_flutter.QueryBuilder<
      Query$GetSubscriberCountAcrossAllPlans
    >
    builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans {
  Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans({
    this.totalSubscribers,
    this.$__typename = 'SubscriberCountAcrossAllPlans',
  });

  factory Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$totalSubscribers = json['totalSubscribers'];
    final l$$__typename = json['__typename'];
    return Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
      totalSubscribers: l$totalSubscribers as int?,
      $__typename: l$$__typename as String,
    );
  }

  final int? totalSubscribers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$totalSubscribers = totalSubscribers;
    resultData['totalSubscribers'] = l$totalSubscribers;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$totalSubscribers = totalSubscribers;
    final l$$__typename = $__typename;
    return Object.hashAll([l$totalSubscribers, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$totalSubscribers = totalSubscribers;
    final lOther$totalSubscribers = other.totalSubscribers;
    if (l$totalSubscribers != lOther$totalSubscribers) {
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

extension UtilityExtension$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans
    on Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans {
  CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans
  >
  get copyWith =>
      CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
  TRes
> {
  factory CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans
    instance,
    TRes Function(
      Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans,
    )
    then,
  ) = _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans;

  factory CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans;

  TRes call({int? totalSubscribers, String? $__typename});
}

class _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
  TRes
>
    implements
        CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
          TRes
        > {
  _CopyWithImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
    this._instance,
    this._then,
  );

  final Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans
  _instance;

  final TRes Function(
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? totalSubscribers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
      totalSubscribers: totalSubscribers == _undefined
          ? _instance.totalSubscribers
          : (totalSubscribers as int?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
  TRes
>
    implements
        CopyWith$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans<
          TRes
        > {
  _CopyWithStubImpl$Query$GetSubscriberCountAcrossAllPlans$getSubscriberCountAcrossAllPlans(
    this._res,
  );

  final TRes _res;

  call({int? totalSubscribers, String? $__typename}) => _res;
}
