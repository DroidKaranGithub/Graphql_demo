import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetInfluencerSubscriptionPlans {
  factory Variables$Query$GetInfluencerSubscriptionPlans({
    required String influencerId,
  }) => Variables$Query$GetInfluencerSubscriptionPlans._({
    'influencerId': influencerId,
  });

  Variables$Query$GetInfluencerSubscriptionPlans._(this._$data);

  factory Variables$Query$GetInfluencerSubscriptionPlans.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$influencerId = data['influencerId'];
    result$data['influencerId'] = l$influencerId as String;
    return Variables$Query$GetInfluencerSubscriptionPlans._(result$data);
  }

  Map<String, dynamic> _$data;

  String get influencerId => _$data['influencerId'] as String;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$influencerId = influencerId;
    result$data['influencerId'] = l$influencerId;
    return result$data;
  }

  CopyWith$Variables$Query$GetInfluencerSubscriptionPlans<
    Variables$Query$GetInfluencerSubscriptionPlans
  >
  get copyWith =>
      CopyWith$Variables$Query$GetInfluencerSubscriptionPlans(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetInfluencerSubscriptionPlans ||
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

abstract class CopyWith$Variables$Query$GetInfluencerSubscriptionPlans<TRes> {
  factory CopyWith$Variables$Query$GetInfluencerSubscriptionPlans(
    Variables$Query$GetInfluencerSubscriptionPlans instance,
    TRes Function(Variables$Query$GetInfluencerSubscriptionPlans) then,
  ) = _CopyWithImpl$Variables$Query$GetInfluencerSubscriptionPlans;

  factory CopyWith$Variables$Query$GetInfluencerSubscriptionPlans.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Query$GetInfluencerSubscriptionPlans;

  TRes call({String? influencerId});
}

class _CopyWithImpl$Variables$Query$GetInfluencerSubscriptionPlans<TRes>
    implements CopyWith$Variables$Query$GetInfluencerSubscriptionPlans<TRes> {
  _CopyWithImpl$Variables$Query$GetInfluencerSubscriptionPlans(
    this._instance,
    this._then,
  );

  final Variables$Query$GetInfluencerSubscriptionPlans _instance;

  final TRes Function(Variables$Query$GetInfluencerSubscriptionPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? influencerId = _undefined}) => _then(
    Variables$Query$GetInfluencerSubscriptionPlans._({
      ..._instance._$data,
      if (influencerId != _undefined && influencerId != null)
        'influencerId': (influencerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetInfluencerSubscriptionPlans<TRes>
    implements CopyWith$Variables$Query$GetInfluencerSubscriptionPlans<TRes> {
  _CopyWithStubImpl$Variables$Query$GetInfluencerSubscriptionPlans(this._res);

  final TRes _res;

  call({String? influencerId}) => _res;
}

class Query$GetInfluencerSubscriptionPlans {
  Query$GetInfluencerSubscriptionPlans({
    required this.getInfluencerSubscriptionPlans,
    this.$__typename = 'Query',
  });

  factory Query$GetInfluencerSubscriptionPlans.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$getInfluencerSubscriptionPlans =
        json['getInfluencerSubscriptionPlans'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerSubscriptionPlans(
      getInfluencerSubscriptionPlans:
          (l$getInfluencerSubscriptionPlans as List<dynamic>)
              .map(
                (e) =>
                    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans.fromJson(
                      e as Map<String, dynamic>,
                    ),
              )
              .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
  >
  getInfluencerSubscriptionPlans;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getInfluencerSubscriptionPlans = getInfluencerSubscriptionPlans;
    resultData['getInfluencerSubscriptionPlans'] =
        l$getInfluencerSubscriptionPlans.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getInfluencerSubscriptionPlans = getInfluencerSubscriptionPlans;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getInfluencerSubscriptionPlans.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetInfluencerSubscriptionPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getInfluencerSubscriptionPlans = getInfluencerSubscriptionPlans;
    final lOther$getInfluencerSubscriptionPlans =
        other.getInfluencerSubscriptionPlans;
    if (l$getInfluencerSubscriptionPlans.length !=
        lOther$getInfluencerSubscriptionPlans.length) {
      return false;
    }
    for (var i = 0; i < l$getInfluencerSubscriptionPlans.length; i++) {
      final l$getInfluencerSubscriptionPlans$entry =
          l$getInfluencerSubscriptionPlans[i];
      final lOther$getInfluencerSubscriptionPlans$entry =
          lOther$getInfluencerSubscriptionPlans[i];
      if (l$getInfluencerSubscriptionPlans$entry !=
          lOther$getInfluencerSubscriptionPlans$entry) {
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

extension UtilityExtension$Query$GetInfluencerSubscriptionPlans
    on Query$GetInfluencerSubscriptionPlans {
  CopyWith$Query$GetInfluencerSubscriptionPlans<
    Query$GetInfluencerSubscriptionPlans
  >
  get copyWith => CopyWith$Query$GetInfluencerSubscriptionPlans(this, (i) => i);
}

abstract class CopyWith$Query$GetInfluencerSubscriptionPlans<TRes> {
  factory CopyWith$Query$GetInfluencerSubscriptionPlans(
    Query$GetInfluencerSubscriptionPlans instance,
    TRes Function(Query$GetInfluencerSubscriptionPlans) then,
  ) = _CopyWithImpl$Query$GetInfluencerSubscriptionPlans;

  factory CopyWith$Query$GetInfluencerSubscriptionPlans.stub(TRes res) =
      _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans;

  TRes call({
    List<Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans>?
    getInfluencerSubscriptionPlans,
    String? $__typename,
  });
  TRes getInfluencerSubscriptionPlans(
    Iterable<
      Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
          Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$GetInfluencerSubscriptionPlans<TRes>
    implements CopyWith$Query$GetInfluencerSubscriptionPlans<TRes> {
  _CopyWithImpl$Query$GetInfluencerSubscriptionPlans(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerSubscriptionPlans _instance;

  final TRes Function(Query$GetInfluencerSubscriptionPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getInfluencerSubscriptionPlans = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerSubscriptionPlans(
      getInfluencerSubscriptionPlans:
          getInfluencerSubscriptionPlans == _undefined ||
              getInfluencerSubscriptionPlans == null
          ? _instance.getInfluencerSubscriptionPlans
          : (getInfluencerSubscriptionPlans
                as List<
                  Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getInfluencerSubscriptionPlans(
    Iterable<
      Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
    >
    Function(
      Iterable<
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
          Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
        >
      >,
    )
    fn,
  ) => call(
    getInfluencerSubscriptionPlans: fn(
      _instance.getInfluencerSubscriptionPlans.map(
        (e) =>
            CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans<TRes>
    implements CopyWith$Query$GetInfluencerSubscriptionPlans<TRes> {
  _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans(this._res);

  final TRes _res;

  call({
    List<Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans>?
    getInfluencerSubscriptionPlans,
    String? $__typename,
  }) => _res;

  getInfluencerSubscriptionPlans(fn) => _res;
}

const documentNodeQueryGetInfluencerSubscriptionPlans = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetInfluencerSubscriptionPlans'),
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
            name: NameNode(value: 'getInfluencerSubscriptionPlans'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'influencerId'),
                value: VariableNode(name: NameNode(value: 'influencerId')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'active'),
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'influencerId'),
                ),
                FieldNode(
                  name: NameNode(value: 'planAmount'),
                ),
                FieldNode(
                  name: NameNode(value: 'planCurrency'),
                ),
                FieldNode(
                  name: NameNode(value: 'planFrequency'),
                ),
                FieldNode(
                  name: NameNode(value: 'planName'),
                ),
                FieldNode(
                  name: NameNode(value: 'stripePriceId'),
                ),
                FieldNode(
                  name: NameNode(value: 'subscriptionPlanId'),
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'planTemplate'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'name'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planAmount'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planCurrency'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'planFrequency'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'strapiDocumentId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'active'),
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
Query$GetInfluencerSubscriptionPlans
_parserFn$Query$GetInfluencerSubscriptionPlans(Map<String, dynamic> data) =>
    Query$GetInfluencerSubscriptionPlans.fromJson(data);
typedef OnQueryComplete$Query$GetInfluencerSubscriptionPlans =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetInfluencerSubscriptionPlans?,
    );

class Options$Query$GetInfluencerSubscriptionPlans
    extends graphql.QueryOptions<Query$GetInfluencerSubscriptionPlans> {
  Options$Query$GetInfluencerSubscriptionPlans({
    String? operationName,
    required Variables$Query$GetInfluencerSubscriptionPlans variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencerSubscriptionPlans? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetInfluencerSubscriptionPlans? onComplete,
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
                     : _parserFn$Query$GetInfluencerSubscriptionPlans(data),
               ),
         onError: onError,
         document: documentNodeQueryGetInfluencerSubscriptionPlans,
         parserFn: _parserFn$Query$GetInfluencerSubscriptionPlans,
       );

  final OnQueryComplete$Query$GetInfluencerSubscriptionPlans?
  onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetInfluencerSubscriptionPlans
    extends graphql.WatchQueryOptions<Query$GetInfluencerSubscriptionPlans> {
  WatchOptions$Query$GetInfluencerSubscriptionPlans({
    String? operationName,
    required Variables$Query$GetInfluencerSubscriptionPlans variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetInfluencerSubscriptionPlans? typedOptimisticResult,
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
         document: documentNodeQueryGetInfluencerSubscriptionPlans,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetInfluencerSubscriptionPlans,
       );
}

class FetchMoreOptions$Query$GetInfluencerSubscriptionPlans
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetInfluencerSubscriptionPlans({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetInfluencerSubscriptionPlans variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetInfluencerSubscriptionPlans,
       );
}

extension ClientExtension$Query$GetInfluencerSubscriptionPlans
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetInfluencerSubscriptionPlans>>
  query$GetInfluencerSubscriptionPlans(
    Options$Query$GetInfluencerSubscriptionPlans options,
  ) async => query(options);

  graphql.ObservableQuery<Query$GetInfluencerSubscriptionPlans>
  watchQuery$GetInfluencerSubscriptionPlans(
    WatchOptions$Query$GetInfluencerSubscriptionPlans options,
  ) => watchQuery(options);

  void writeQuery$GetInfluencerSubscriptionPlans({
    required Query$GetInfluencerSubscriptionPlans data,
    required Variables$Query$GetInfluencerSubscriptionPlans variables,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetInfluencerSubscriptionPlans,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetInfluencerSubscriptionPlans?
  readQuery$GetInfluencerSubscriptionPlans({
    required Variables$Query$GetInfluencerSubscriptionPlans variables,
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetInfluencerSubscriptionPlans,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$GetInfluencerSubscriptionPlans.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetInfluencerSubscriptionPlans>
useQuery$GetInfluencerSubscriptionPlans(
  Options$Query$GetInfluencerSubscriptionPlans options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetInfluencerSubscriptionPlans>
useWatchQuery$GetInfluencerSubscriptionPlans(
  WatchOptions$Query$GetInfluencerSubscriptionPlans options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetInfluencerSubscriptionPlans$Widget
    extends graphql_flutter.Query<Query$GetInfluencerSubscriptionPlans> {
  const Query$GetInfluencerSubscriptionPlans$Widget({
    widgets.Key? key,
    required Options$Query$GetInfluencerSubscriptionPlans options,
    required graphql_flutter.QueryBuilder<Query$GetInfluencerSubscriptionPlans>
    builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans {
  Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans({
    this.active,
    this.createdAt,
    this.id,
    this.influencerId,
    this.planAmount,
    this.planCurrency,
    this.planFrequency,
    this.planName,
    this.stripePriceId,
    this.subscriptionPlanId,
    this.updatedAt,
    this.planTemplate,
    this.$__typename = 'InfluencerSubscriptionPlan',
  });

  factory Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$active = json['active'];
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$influencerId = json['influencerId'];
    final l$planAmount = json['planAmount'];
    final l$planCurrency = json['planCurrency'];
    final l$planFrequency = json['planFrequency'];
    final l$planName = json['planName'];
    final l$stripePriceId = json['stripePriceId'];
    final l$subscriptionPlanId = json['subscriptionPlanId'];
    final l$updatedAt = json['updatedAt'];
    final l$planTemplate = json['planTemplate'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
      active: l$active as bool?,
      createdAt: l$createdAt as String?,
      id: l$id as String?,
      influencerId: l$influencerId as String?,
      planAmount: (l$planAmount as num?)?.toDouble(),
      planCurrency: l$planCurrency as String?,
      planFrequency: l$planFrequency as String?,
      planName: l$planName as String?,
      stripePriceId: l$stripePriceId as String?,
      subscriptionPlanId: l$subscriptionPlanId as int?,
      updatedAt: l$updatedAt as String?,
      planTemplate: l$planTemplate == null
          ? null
          : Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate.fromJson(
              l$planTemplate as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool? active;

  final String? createdAt;

  final String? id;

  final String? influencerId;

  final double? planAmount;

  final String? planCurrency;

  final String? planFrequency;

  final String? planName;

  final String? stripePriceId;

  final int? subscriptionPlanId;

  final String? updatedAt;

  final Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate?
  planTemplate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$active = active;
    resultData['active'] = l$active;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$id = id;
    resultData['id'] = l$id;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$planAmount = planAmount;
    resultData['planAmount'] = l$planAmount;
    final l$planCurrency = planCurrency;
    resultData['planCurrency'] = l$planCurrency;
    final l$planFrequency = planFrequency;
    resultData['planFrequency'] = l$planFrequency;
    final l$planName = planName;
    resultData['planName'] = l$planName;
    final l$stripePriceId = stripePriceId;
    resultData['stripePriceId'] = l$stripePriceId;
    final l$subscriptionPlanId = subscriptionPlanId;
    resultData['subscriptionPlanId'] = l$subscriptionPlanId;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$planTemplate = planTemplate;
    resultData['planTemplate'] = l$planTemplate?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$active = active;
    final l$createdAt = createdAt;
    final l$id = id;
    final l$influencerId = influencerId;
    final l$planAmount = planAmount;
    final l$planCurrency = planCurrency;
    final l$planFrequency = planFrequency;
    final l$planName = planName;
    final l$stripePriceId = stripePriceId;
    final l$subscriptionPlanId = subscriptionPlanId;
    final l$updatedAt = updatedAt;
    final l$planTemplate = planTemplate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$active,
      l$createdAt,
      l$id,
      l$influencerId,
      l$planAmount,
      l$planCurrency,
      l$planFrequency,
      l$planName,
      l$stripePriceId,
      l$subscriptionPlanId,
      l$updatedAt,
      l$planTemplate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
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
    final l$planAmount = planAmount;
    final lOther$planAmount = other.planAmount;
    if (l$planAmount != lOther$planAmount) {
      return false;
    }
    final l$planCurrency = planCurrency;
    final lOther$planCurrency = other.planCurrency;
    if (l$planCurrency != lOther$planCurrency) {
      return false;
    }
    final l$planFrequency = planFrequency;
    final lOther$planFrequency = other.planFrequency;
    if (l$planFrequency != lOther$planFrequency) {
      return false;
    }
    final l$planName = planName;
    final lOther$planName = other.planName;
    if (l$planName != lOther$planName) {
      return false;
    }
    final l$stripePriceId = stripePriceId;
    final lOther$stripePriceId = other.stripePriceId;
    if (l$stripePriceId != lOther$stripePriceId) {
      return false;
    }
    final l$subscriptionPlanId = subscriptionPlanId;
    final lOther$subscriptionPlanId = other.subscriptionPlanId;
    if (l$subscriptionPlanId != lOther$subscriptionPlanId) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$planTemplate = planTemplate;
    final lOther$planTemplate = other.planTemplate;
    if (l$planTemplate != lOther$planTemplate) {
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

extension UtilityExtension$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
    on Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans {
  CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
  TRes
> {
  factory CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
    instance,
    TRes Function(
      Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans;

  factory CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans;

  TRes call({
    bool? active,
    String? createdAt,
    String? id,
    String? influencerId,
    double? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? planName,
    String? stripePriceId,
    int? subscriptionPlanId,
    String? updatedAt,
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate?
    planTemplate,
    String? $__typename,
  });
  CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
    TRes
  >
  get planTemplate;
}

class _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans
  _instance;

  final TRes Function(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? active = _undefined,
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? influencerId = _undefined,
    Object? planAmount = _undefined,
    Object? planCurrency = _undefined,
    Object? planFrequency = _undefined,
    Object? planName = _undefined,
    Object? stripePriceId = _undefined,
    Object? subscriptionPlanId = _undefined,
    Object? updatedAt = _undefined,
    Object? planTemplate = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
      active: active == _undefined ? _instance.active : (active as bool?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      id: id == _undefined ? _instance.id : (id as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      planAmount: planAmount == _undefined
          ? _instance.planAmount
          : (planAmount as double?),
      planCurrency: planCurrency == _undefined
          ? _instance.planCurrency
          : (planCurrency as String?),
      planFrequency: planFrequency == _undefined
          ? _instance.planFrequency
          : (planFrequency as String?),
      planName: planName == _undefined
          ? _instance.planName
          : (planName as String?),
      stripePriceId: stripePriceId == _undefined
          ? _instance.stripePriceId
          : (stripePriceId as String?),
      subscriptionPlanId: subscriptionPlanId == _undefined
          ? _instance.subscriptionPlanId
          : (subscriptionPlanId as int?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      planTemplate: planTemplate == _undefined
          ? _instance.planTemplate
          : (planTemplate
                as Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
    TRes
  >
  get planTemplate {
    final local$planTemplate = _instance.planTemplate;
    return local$planTemplate == null
        ? CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
            local$planTemplate,
            (e) => call(planTemplate: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans(
    this._res,
  );

  final TRes _res;

  call({
    bool? active,
    String? createdAt,
    String? id,
    String? influencerId,
    double? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? planName,
    String? stripePriceId,
    int? subscriptionPlanId,
    String? updatedAt,
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate?
    planTemplate,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
    TRes
  >
  get planTemplate =>
      CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate.stub(
        _res,
      );
}

class Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate {
  Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate({
    this.name,
    this.planAmount,
    this.planCurrency,
    this.planFrequency,
    this.id,
    this.strapiDocumentId,
    this.active,
    this.$__typename = 'PlanTemplate',
  });

  factory Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$planAmount = json['planAmount'];
    final l$planCurrency = json['planCurrency'];
    final l$planFrequency = json['planFrequency'];
    final l$id = json['id'];
    final l$strapiDocumentId = json['strapiDocumentId'];
    final l$active = json['active'];
    final l$$__typename = json['__typename'];
    return Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
      name: l$name as String?,
      planAmount: (l$planAmount as num?)?.toDouble(),
      planCurrency: l$planCurrency as String?,
      planFrequency: l$planFrequency as String?,
      id: l$id as String?,
      strapiDocumentId: l$strapiDocumentId as String?,
      active: l$active as bool?,
      $__typename: l$$__typename as String,
    );
  }

  final String? name;

  final double? planAmount;

  final String? planCurrency;

  final String? planFrequency;

  final String? id;

  final String? strapiDocumentId;

  final bool? active;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$name = name;
    resultData['name'] = l$name;
    final l$planAmount = planAmount;
    resultData['planAmount'] = l$planAmount;
    final l$planCurrency = planCurrency;
    resultData['planCurrency'] = l$planCurrency;
    final l$planFrequency = planFrequency;
    resultData['planFrequency'] = l$planFrequency;
    final l$id = id;
    resultData['id'] = l$id;
    final l$strapiDocumentId = strapiDocumentId;
    resultData['strapiDocumentId'] = l$strapiDocumentId;
    final l$active = active;
    resultData['active'] = l$active;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$planAmount = planAmount;
    final l$planCurrency = planCurrency;
    final l$planFrequency = planFrequency;
    final l$id = id;
    final l$strapiDocumentId = strapiDocumentId;
    final l$active = active;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$name,
      l$planAmount,
      l$planCurrency,
      l$planFrequency,
      l$id,
      l$strapiDocumentId,
      l$active,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$planAmount = planAmount;
    final lOther$planAmount = other.planAmount;
    if (l$planAmount != lOther$planAmount) {
      return false;
    }
    final l$planCurrency = planCurrency;
    final lOther$planCurrency = other.planCurrency;
    if (l$planCurrency != lOther$planCurrency) {
      return false;
    }
    final l$planFrequency = planFrequency;
    final lOther$planFrequency = other.planFrequency;
    if (l$planFrequency != lOther$planFrequency) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$strapiDocumentId = strapiDocumentId;
    final lOther$strapiDocumentId = other.strapiDocumentId;
    if (l$strapiDocumentId != lOther$strapiDocumentId) {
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

extension UtilityExtension$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate
    on
        Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate {
  CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate
  >
  get copyWith =>
      CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
  TRes
> {
  factory CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate
    instance,
    TRes Function(
      Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate,
    )
    then,
  ) = _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate;

  factory CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate;

  TRes call({
    String? name,
    double? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? id,
    String? strapiDocumentId,
    bool? active,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
          TRes
        > {
  _CopyWithImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
    this._instance,
    this._then,
  );

  final Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate
  _instance;

  final TRes Function(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? planAmount = _undefined,
    Object? planCurrency = _undefined,
    Object? planFrequency = _undefined,
    Object? id = _undefined,
    Object? strapiDocumentId = _undefined,
    Object? active = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
      name: name == _undefined ? _instance.name : (name as String?),
      planAmount: planAmount == _undefined
          ? _instance.planAmount
          : (planAmount as double?),
      planCurrency: planCurrency == _undefined
          ? _instance.planCurrency
          : (planCurrency as String?),
      planFrequency: planFrequency == _undefined
          ? _instance.planFrequency
          : (planFrequency as String?),
      id: id == _undefined ? _instance.id : (id as String?),
      strapiDocumentId: strapiDocumentId == _undefined
          ? _instance.strapiDocumentId
          : (strapiDocumentId as String?),
      active: active == _undefined ? _instance.active : (active as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
  TRes
>
    implements
        CopyWith$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate<
          TRes
        > {
  _CopyWithStubImpl$Query$GetInfluencerSubscriptionPlans$getInfluencerSubscriptionPlans$planTemplate(
    this._res,
  );

  final TRes _res;

  call({
    String? name,
    double? planAmount,
    String? planCurrency,
    String? planFrequency,
    String? id,
    String? strapiDocumentId,
    bool? active,
    String? $__typename,
  }) => _res;
}
