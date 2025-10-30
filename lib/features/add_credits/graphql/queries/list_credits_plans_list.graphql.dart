import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$ListCreditPlans {
  Query$ListCreditPlans({
    required this.listCreditPlans,
    this.$__typename = 'Query',
  });

  factory Query$ListCreditPlans.fromJson(Map<String, dynamic> json) {
    final l$listCreditPlans = json['listCreditPlans'];
    final l$$__typename = json['__typename'];
    return Query$ListCreditPlans(
      listCreditPlans: (l$listCreditPlans as List<dynamic>)
          .map(
            (e) => Query$ListCreditPlans$listCreditPlans.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final List<Query$ListCreditPlans$listCreditPlans> listCreditPlans;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$listCreditPlans = listCreditPlans;
    resultData['listCreditPlans'] = l$listCreditPlans
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$listCreditPlans = listCreditPlans;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$listCreditPlans.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCreditPlans || runtimeType != other.runtimeType) {
      return false;
    }
    final l$listCreditPlans = listCreditPlans;
    final lOther$listCreditPlans = other.listCreditPlans;
    if (l$listCreditPlans.length != lOther$listCreditPlans.length) {
      return false;
    }
    for (var i = 0; i < l$listCreditPlans.length; i++) {
      final l$listCreditPlans$entry = l$listCreditPlans[i];
      final lOther$listCreditPlans$entry = lOther$listCreditPlans[i];
      if (l$listCreditPlans$entry != lOther$listCreditPlans$entry) {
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

extension UtilityExtension$Query$ListCreditPlans on Query$ListCreditPlans {
  CopyWith$Query$ListCreditPlans<Query$ListCreditPlans> get copyWith =>
      CopyWith$Query$ListCreditPlans(this, (i) => i);
}

abstract class CopyWith$Query$ListCreditPlans<TRes> {
  factory CopyWith$Query$ListCreditPlans(
    Query$ListCreditPlans instance,
    TRes Function(Query$ListCreditPlans) then,
  ) = _CopyWithImpl$Query$ListCreditPlans;

  factory CopyWith$Query$ListCreditPlans.stub(TRes res) =
      _CopyWithStubImpl$Query$ListCreditPlans;

  TRes call({
    List<Query$ListCreditPlans$listCreditPlans>? listCreditPlans,
    String? $__typename,
  });
  TRes listCreditPlans(
    Iterable<Query$ListCreditPlans$listCreditPlans> Function(
      Iterable<
        CopyWith$Query$ListCreditPlans$listCreditPlans<
          Query$ListCreditPlans$listCreditPlans
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Query$ListCreditPlans<TRes>
    implements CopyWith$Query$ListCreditPlans<TRes> {
  _CopyWithImpl$Query$ListCreditPlans(this._instance, this._then);

  final Query$ListCreditPlans _instance;

  final TRes Function(Query$ListCreditPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listCreditPlans = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ListCreditPlans(
      listCreditPlans: listCreditPlans == _undefined || listCreditPlans == null
          ? _instance.listCreditPlans
          : (listCreditPlans as List<Query$ListCreditPlans$listCreditPlans>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes listCreditPlans(
    Iterable<Query$ListCreditPlans$listCreditPlans> Function(
      Iterable<
        CopyWith$Query$ListCreditPlans$listCreditPlans<
          Query$ListCreditPlans$listCreditPlans
        >
      >,
    )
    fn,
  ) => call(
    listCreditPlans: fn(
      _instance.listCreditPlans.map(
        (e) => CopyWith$Query$ListCreditPlans$listCreditPlans(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$ListCreditPlans<TRes>
    implements CopyWith$Query$ListCreditPlans<TRes> {
  _CopyWithStubImpl$Query$ListCreditPlans(this._res);

  final TRes _res;

  call({
    List<Query$ListCreditPlans$listCreditPlans>? listCreditPlans,
    String? $__typename,
  }) => _res;

  listCreditPlans(fn) => _res;
}

const documentNodeQueryListCreditPlans = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ListCreditPlans'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'listCreditPlans'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'active'),
                ),
                FieldNode(
                  name: NameNode(value: 'cmsdocumentId'),
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'credits'),
                ),
                FieldNode(
                  name: NameNode(value: 'description'),
                ),
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'isPublished'),
                ),
                FieldNode(
                  name: NameNode(value: 'name'),
                ),
                FieldNode(
                  name: NameNode(value: 'price'),
                ),
                FieldNode(
                  name: NameNode(value: 'publishedAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'starCount'),
                ),
                FieldNode(
                  name: NameNode(value: 'stripeProductId'),
                ),
                FieldNode(
                  name: NameNode(value: 'trial'),
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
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
Query$ListCreditPlans _parserFn$Query$ListCreditPlans(
  Map<String, dynamic> data,
) => Query$ListCreditPlans.fromJson(data);
typedef OnQueryComplete$Query$ListCreditPlans =
    FutureOr<void> Function(Map<String, dynamic>?, Query$ListCreditPlans?);

class Options$Query$ListCreditPlans
    extends graphql.QueryOptions<Query$ListCreditPlans> {
  Options$Query$ListCreditPlans({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ListCreditPlans? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$ListCreditPlans? onComplete,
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
                 data == null ? null : _parserFn$Query$ListCreditPlans(data),
               ),
         onError: onError,
         document: documentNodeQueryListCreditPlans,
         parserFn: _parserFn$Query$ListCreditPlans,
       );

  final OnQueryComplete$Query$ListCreditPlans? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$ListCreditPlans
    extends graphql.WatchQueryOptions<Query$ListCreditPlans> {
  WatchOptions$Query$ListCreditPlans({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ListCreditPlans? typedOptimisticResult,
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
         document: documentNodeQueryListCreditPlans,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$ListCreditPlans,
       );
}

class FetchMoreOptions$Query$ListCreditPlans extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$ListCreditPlans({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryListCreditPlans,
       );
}

extension ClientExtension$Query$ListCreditPlans on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$ListCreditPlans>> query$ListCreditPlans([
    Options$Query$ListCreditPlans? options,
  ]) async => query(options ?? Options$Query$ListCreditPlans());

  graphql.ObservableQuery<Query$ListCreditPlans> watchQuery$ListCreditPlans([
    WatchOptions$Query$ListCreditPlans? options,
  ]) => watchQuery(options ?? WatchOptions$Query$ListCreditPlans());

  void writeQuery$ListCreditPlans({
    required Query$ListCreditPlans data,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryListCreditPlans),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$ListCreditPlans? readQuery$ListCreditPlans({bool optimistic = true}) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryListCreditPlans,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$ListCreditPlans.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$ListCreditPlans>
useQuery$ListCreditPlans([Options$Query$ListCreditPlans? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$ListCreditPlans());
graphql.ObservableQuery<Query$ListCreditPlans> useWatchQuery$ListCreditPlans([
  WatchOptions$Query$ListCreditPlans? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$ListCreditPlans(),
);

class Query$ListCreditPlans$Widget
    extends graphql_flutter.Query<Query$ListCreditPlans> {
  Query$ListCreditPlans$Widget({
    required graphql_flutter.QueryBuilder<Query$ListCreditPlans> builder, widgets.Key? key,
    Options$Query$ListCreditPlans? options,
  }) : super(
         key: key,
         options: options ?? Options$Query$ListCreditPlans(),
         builder: builder,
       );
}

class Query$ListCreditPlans$listCreditPlans {
  Query$ListCreditPlans$listCreditPlans({
    required this.active,
    required this.createdAt, required this.credits, required this.description, required this.id, required this.isPublished, required this.name, required this.price, required this.starCount, required this.stripeProductId, required this.trial, required this.updatedAt, this.cmsdocumentId,
    this.publishedAt,
    this.$__typename = 'CreditPlan',
  });

  factory Query$ListCreditPlans$listCreditPlans.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$active = json['active'];
    final l$cmsdocumentId = json['cmsdocumentId'];
    final l$createdAt = json['createdAt'];
    final l$credits = json['credits'];
    final l$description = json['description'];
    final l$id = json['id'];
    final l$isPublished = json['isPublished'];
    final l$name = json['name'];
    final l$price = json['price'];
    final l$publishedAt = json['publishedAt'];
    final l$starCount = json['starCount'];
    final l$stripeProductId = json['stripeProductId'];
    final l$trial = json['trial'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$ListCreditPlans$listCreditPlans(
      active: l$active as bool,
      cmsdocumentId: l$cmsdocumentId as String?,
      createdAt: l$createdAt as String,
      credits: l$credits as int,
      description: l$description as String,
      id: l$id as String,
      isPublished: l$isPublished as bool,
      name: l$name as String,
      price: (l$price as num).toDouble(),
      publishedAt: l$publishedAt as String?,
      starCount: l$starCount as int,
      stripeProductId: l$stripeProductId as String,
      trial: l$trial as bool,
      updatedAt: l$updatedAt as String,
      $__typename: l$$__typename as String,
    );
  }

  final bool active;

  final String? cmsdocumentId;

  final String createdAt;

  final int credits;

  final String description;

  final String id;

  final bool isPublished;

  final String name;

  final double price;

  final String? publishedAt;

  final int starCount;

  final String stripeProductId;

  final bool trial;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$active = active;
    resultData['active'] = l$active;
    final l$cmsdocumentId = cmsdocumentId;
    resultData['cmsdocumentId'] = l$cmsdocumentId;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$credits = credits;
    resultData['credits'] = l$credits;
    final l$description = description;
    resultData['description'] = l$description;
    final l$id = id;
    resultData['id'] = l$id;
    final l$isPublished = isPublished;
    resultData['isPublished'] = l$isPublished;
    final l$name = name;
    resultData['name'] = l$name;
    final l$price = price;
    resultData['price'] = l$price;
    final l$publishedAt = publishedAt;
    resultData['publishedAt'] = l$publishedAt;
    final l$starCount = starCount;
    resultData['starCount'] = l$starCount;
    final l$stripeProductId = stripeProductId;
    resultData['stripeProductId'] = l$stripeProductId;
    final l$trial = trial;
    resultData['trial'] = l$trial;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$active = active;
    final l$cmsdocumentId = cmsdocumentId;
    final l$createdAt = createdAt;
    final l$credits = credits;
    final l$description = description;
    final l$id = id;
    final l$isPublished = isPublished;
    final l$name = name;
    final l$price = price;
    final l$publishedAt = publishedAt;
    final l$starCount = starCount;
    final l$stripeProductId = stripeProductId;
    final l$trial = trial;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$active,
      l$cmsdocumentId,
      l$createdAt,
      l$credits,
      l$description,
      l$id,
      l$isPublished,
      l$name,
      l$price,
      l$publishedAt,
      l$starCount,
      l$stripeProductId,
      l$trial,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListCreditPlans$listCreditPlans ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
      return false;
    }
    final l$cmsdocumentId = cmsdocumentId;
    final lOther$cmsdocumentId = other.cmsdocumentId;
    if (l$cmsdocumentId != lOther$cmsdocumentId) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$credits = credits;
    final lOther$credits = other.credits;
    if (l$credits != lOther$credits) {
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
    final l$isPublished = isPublished;
    final lOther$isPublished = other.isPublished;
    if (l$isPublished != lOther$isPublished) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    final l$publishedAt = publishedAt;
    final lOther$publishedAt = other.publishedAt;
    if (l$publishedAt != lOther$publishedAt) {
      return false;
    }
    final l$starCount = starCount;
    final lOther$starCount = other.starCount;
    if (l$starCount != lOther$starCount) {
      return false;
    }
    final l$stripeProductId = stripeProductId;
    final lOther$stripeProductId = other.stripeProductId;
    if (l$stripeProductId != lOther$stripeProductId) {
      return false;
    }
    final l$trial = trial;
    final lOther$trial = other.trial;
    if (l$trial != lOther$trial) {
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

extension UtilityExtension$Query$ListCreditPlans$listCreditPlans
    on Query$ListCreditPlans$listCreditPlans {
  CopyWith$Query$ListCreditPlans$listCreditPlans<
    Query$ListCreditPlans$listCreditPlans
  >
  get copyWith =>
      CopyWith$Query$ListCreditPlans$listCreditPlans(this, (i) => i);
}

abstract class CopyWith$Query$ListCreditPlans$listCreditPlans<TRes> {
  factory CopyWith$Query$ListCreditPlans$listCreditPlans(
    Query$ListCreditPlans$listCreditPlans instance,
    TRes Function(Query$ListCreditPlans$listCreditPlans) then,
  ) = _CopyWithImpl$Query$ListCreditPlans$listCreditPlans;

  factory CopyWith$Query$ListCreditPlans$listCreditPlans.stub(TRes res) =
      _CopyWithStubImpl$Query$ListCreditPlans$listCreditPlans;

  TRes call({
    bool? active,
    String? cmsdocumentId,
    String? createdAt,
    int? credits,
    String? description,
    String? id,
    bool? isPublished,
    String? name,
    double? price,
    String? publishedAt,
    int? starCount,
    String? stripeProductId,
    bool? trial,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$ListCreditPlans$listCreditPlans<TRes>
    implements CopyWith$Query$ListCreditPlans$listCreditPlans<TRes> {
  _CopyWithImpl$Query$ListCreditPlans$listCreditPlans(
    this._instance,
    this._then,
  );

  final Query$ListCreditPlans$listCreditPlans _instance;

  final TRes Function(Query$ListCreditPlans$listCreditPlans) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? active = _undefined,
    Object? cmsdocumentId = _undefined,
    Object? createdAt = _undefined,
    Object? credits = _undefined,
    Object? description = _undefined,
    Object? id = _undefined,
    Object? isPublished = _undefined,
    Object? name = _undefined,
    Object? price = _undefined,
    Object? publishedAt = _undefined,
    Object? starCount = _undefined,
    Object? stripeProductId = _undefined,
    Object? trial = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ListCreditPlans$listCreditPlans(
      active: active == _undefined || active == null
          ? _instance.active
          : (active as bool),
      cmsdocumentId: cmsdocumentId == _undefined
          ? _instance.cmsdocumentId
          : (cmsdocumentId as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      credits: credits == _undefined || credits == null
          ? _instance.credits
          : (credits as int),
      description: description == _undefined || description == null
          ? _instance.description
          : (description as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isPublished: isPublished == _undefined || isPublished == null
          ? _instance.isPublished
          : (isPublished as bool),
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      price: price == _undefined || price == null
          ? _instance.price
          : (price as double),
      publishedAt: publishedAt == _undefined
          ? _instance.publishedAt
          : (publishedAt as String?),
      starCount: starCount == _undefined || starCount == null
          ? _instance.starCount
          : (starCount as int),
      stripeProductId: stripeProductId == _undefined || stripeProductId == null
          ? _instance.stripeProductId
          : (stripeProductId as String),
      trial: trial == _undefined || trial == null
          ? _instance.trial
          : (trial as bool),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ListCreditPlans$listCreditPlans<TRes>
    implements CopyWith$Query$ListCreditPlans$listCreditPlans<TRes> {
  _CopyWithStubImpl$Query$ListCreditPlans$listCreditPlans(this._res);

  final TRes _res;

  call({
    bool? active,
    String? cmsdocumentId,
    String? createdAt,
    int? credits,
    String? description,
    String? id,
    bool? isPublished,
    String? name,
    double? price,
    String? publishedAt,
    int? starCount,
    String? stripeProductId,
    bool? trial,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
