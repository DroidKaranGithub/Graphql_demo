import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$ListPaymentMethods {
  Query$ListPaymentMethods({
    required this.listPaymentMethods,
    this.$__typename = 'Query',
  });

  factory Query$ListPaymentMethods.fromJson(Map<String, dynamic> json) {
    final l$listPaymentMethods = json['listPaymentMethods'];
    final l$$__typename = json['__typename'];
    return Query$ListPaymentMethods(
      listPaymentMethods: (l$listPaymentMethods as List<dynamic>)
          .map(
            (e) => Query$ListPaymentMethods$listPaymentMethods.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$ListPaymentMethods$listPaymentMethods> listPaymentMethods;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$listPaymentMethods = listPaymentMethods;
    _resultData['listPaymentMethods'] = l$listPaymentMethods
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$listPaymentMethods = listPaymentMethods;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$listPaymentMethods.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListPaymentMethods ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listPaymentMethods = listPaymentMethods;
    final lOther$listPaymentMethods = other.listPaymentMethods;
    if (l$listPaymentMethods.length != lOther$listPaymentMethods.length) {
      return false;
    }
    for (int i = 0; i < l$listPaymentMethods.length; i++) {
      final l$listPaymentMethods$entry = l$listPaymentMethods[i];
      final lOther$listPaymentMethods$entry = lOther$listPaymentMethods[i];
      if (l$listPaymentMethods$entry != lOther$listPaymentMethods$entry) {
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

extension UtilityExtension$Query$ListPaymentMethods
    on Query$ListPaymentMethods {
  CopyWith$Query$ListPaymentMethods<Query$ListPaymentMethods> get copyWith =>
      CopyWith$Query$ListPaymentMethods(this, (i) => i);
}

abstract class CopyWith$Query$ListPaymentMethods<TRes> {
  factory CopyWith$Query$ListPaymentMethods(
    Query$ListPaymentMethods instance,
    TRes Function(Query$ListPaymentMethods) then,
  ) = _CopyWithImpl$Query$ListPaymentMethods;

  factory CopyWith$Query$ListPaymentMethods.stub(TRes res) =
      _CopyWithStubImpl$Query$ListPaymentMethods;

  TRes call({
    List<Query$ListPaymentMethods$listPaymentMethods>? listPaymentMethods,
    String? $__typename,
  });
  TRes listPaymentMethods(
    Iterable<Query$ListPaymentMethods$listPaymentMethods> Function(
      Iterable<
        CopyWith$Query$ListPaymentMethods$listPaymentMethods<
          Query$ListPaymentMethods$listPaymentMethods
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$ListPaymentMethods<TRes>
    implements CopyWith$Query$ListPaymentMethods<TRes> {
  _CopyWithImpl$Query$ListPaymentMethods(this._instance, this._then);

  final Query$ListPaymentMethods _instance;

  final TRes Function(Query$ListPaymentMethods) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listPaymentMethods = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ListPaymentMethods(
      listPaymentMethods:
          listPaymentMethods == _undefined || listPaymentMethods == null
          ? _instance.listPaymentMethods
          : (listPaymentMethods
                as List<Query$ListPaymentMethods$listPaymentMethods>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes listPaymentMethods(
    Iterable<Query$ListPaymentMethods$listPaymentMethods> Function(
      Iterable<
        CopyWith$Query$ListPaymentMethods$listPaymentMethods<
          Query$ListPaymentMethods$listPaymentMethods
        >
      >,
    )
    _fn,
  ) => call(
    listPaymentMethods: _fn(
      _instance.listPaymentMethods.map(
        (e) =>
            CopyWith$Query$ListPaymentMethods$listPaymentMethods(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$ListPaymentMethods<TRes>
    implements CopyWith$Query$ListPaymentMethods<TRes> {
  _CopyWithStubImpl$Query$ListPaymentMethods(this._res);

  TRes _res;

  call({
    List<Query$ListPaymentMethods$listPaymentMethods>? listPaymentMethods,
    String? $__typename,
  }) => _res;

  listPaymentMethods(_fn) => _res;
}

const documentNodeQueryListPaymentMethods = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ListPaymentMethods'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'listPaymentMethods'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'billingAddressCity'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressCountry'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressLine1'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressLine2'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressPostalCode'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressState'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingEmail'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingName'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'billingPhone'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'cardBrand'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'cardCountry'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'cardLast4'),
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
                  name: NameNode(value: 'customerId'),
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
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isActive'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isDefault'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'stripePaymentMethodId'),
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
Query$ListPaymentMethods _parserFn$Query$ListPaymentMethods(
  Map<String, dynamic> data,
) => Query$ListPaymentMethods.fromJson(data);
typedef OnQueryComplete$Query$ListPaymentMethods =
    FutureOr<void> Function(Map<String, dynamic>?, Query$ListPaymentMethods?);

class Options$Query$ListPaymentMethods
    extends graphql.QueryOptions<Query$ListPaymentMethods> {
  Options$Query$ListPaymentMethods({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ListPaymentMethods? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$ListPaymentMethods? onComplete,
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
                 data == null ? null : _parserFn$Query$ListPaymentMethods(data),
               ),
         onError: onError,
         document: documentNodeQueryListPaymentMethods,
         parserFn: _parserFn$Query$ListPaymentMethods,
       );

  final OnQueryComplete$Query$ListPaymentMethods? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$ListPaymentMethods
    extends graphql.WatchQueryOptions<Query$ListPaymentMethods> {
  WatchOptions$Query$ListPaymentMethods({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$ListPaymentMethods? typedOptimisticResult,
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
         document: documentNodeQueryListPaymentMethods,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$ListPaymentMethods,
       );
}

class FetchMoreOptions$Query$ListPaymentMethods
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$ListPaymentMethods({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryListPaymentMethods,
       );
}

extension ClientExtension$Query$ListPaymentMethods on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$ListPaymentMethods>>
  query$ListPaymentMethods([Options$Query$ListPaymentMethods? options]) async =>
      await this.query(options ?? Options$Query$ListPaymentMethods());

  graphql.ObservableQuery<Query$ListPaymentMethods>
  watchQuery$ListPaymentMethods([
    WatchOptions$Query$ListPaymentMethods? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$ListPaymentMethods());

  void writeQuery$ListPaymentMethods({
    required Query$ListPaymentMethods data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryListPaymentMethods,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$ListPaymentMethods? readQuery$ListPaymentMethods({
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryListPaymentMethods,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$ListPaymentMethods.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$ListPaymentMethods>
useQuery$ListPaymentMethods([Options$Query$ListPaymentMethods? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$ListPaymentMethods());
graphql.ObservableQuery<Query$ListPaymentMethods>
useWatchQuery$ListPaymentMethods([
  WatchOptions$Query$ListPaymentMethods? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$ListPaymentMethods(),
);

class Query$ListPaymentMethods$Widget
    extends graphql_flutter.Query<Query$ListPaymentMethods> {
  Query$ListPaymentMethods$Widget({
    widgets.Key? key,
    Options$Query$ListPaymentMethods? options,
    required graphql_flutter.QueryBuilder<Query$ListPaymentMethods> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$ListPaymentMethods(),
         builder: builder,
       );
}

class Query$ListPaymentMethods$listPaymentMethods {
  Query$ListPaymentMethods$listPaymentMethods({
    this.billingAddressCity,
    this.billingAddressCountry,
    this.billingAddressLine1,
    this.billingAddressLine2,
    this.billingAddressPostalCode,
    this.billingAddressState,
    this.billingEmail,
    this.billingName,
    this.billingPhone,
    this.cardBrand,
    this.cardCountry,
    this.cardLast4,
    required this.createdAt,
    required this.customerId,
    required this.displayName,
    required this.id,
    required this.isActive,
    required this.isDefault,
    required this.stripePaymentMethodId,
    required this.updatedAt,
    required this.userId,
    this.$__typename = 'PaymentMethod',
  });

  factory Query$ListPaymentMethods$listPaymentMethods.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$billingAddressCity = json['billingAddressCity'];
    final l$billingAddressCountry = json['billingAddressCountry'];
    final l$billingAddressLine1 = json['billingAddressLine1'];
    final l$billingAddressLine2 = json['billingAddressLine2'];
    final l$billingAddressPostalCode = json['billingAddressPostalCode'];
    final l$billingAddressState = json['billingAddressState'];
    final l$billingEmail = json['billingEmail'];
    final l$billingName = json['billingName'];
    final l$billingPhone = json['billingPhone'];
    final l$cardBrand = json['cardBrand'];
    final l$cardCountry = json['cardCountry'];
    final l$cardLast4 = json['cardLast4'];
    final l$createdAt = json['createdAt'];
    final l$customerId = json['customerId'];
    final l$displayName = json['displayName'];
    final l$id = json['id'];
    final l$isActive = json['isActive'];
    final l$isDefault = json['isDefault'];
    final l$stripePaymentMethodId = json['stripePaymentMethodId'];
    final l$updatedAt = json['updatedAt'];
    final l$userId = json['userId'];
    final l$$__typename = json['__typename'];
    return Query$ListPaymentMethods$listPaymentMethods(
      billingAddressCity: (l$billingAddressCity as String?),
      billingAddressCountry: (l$billingAddressCountry as String?),
      billingAddressLine1: (l$billingAddressLine1 as String?),
      billingAddressLine2: (l$billingAddressLine2 as String?),
      billingAddressPostalCode: (l$billingAddressPostalCode as String?),
      billingAddressState: (l$billingAddressState as String?),
      billingEmail: (l$billingEmail as String?),
      billingName: (l$billingName as String?),
      billingPhone: (l$billingPhone as String?),
      cardBrand: (l$cardBrand as String?),
      cardCountry: (l$cardCountry as String?),
      cardLast4: (l$cardLast4 as String?),
      createdAt: (l$createdAt as String),
      customerId: (l$customerId as int),
      displayName: (l$displayName as String),
      id: (l$id as String),
      isActive: (l$isActive as bool),
      isDefault: (l$isDefault as bool),
      stripePaymentMethodId: (l$stripePaymentMethodId as String),
      updatedAt: (l$updatedAt as String),
      userId: (l$userId as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String? billingAddressCity;

  final String? billingAddressCountry;

  final String? billingAddressLine1;

  final String? billingAddressLine2;

  final String? billingAddressPostalCode;

  final String? billingAddressState;

  final String? billingEmail;

  final String? billingName;

  final String? billingPhone;

  final String? cardBrand;

  final String? cardCountry;

  final String? cardLast4;

  final String createdAt;

  final int customerId;

  final String displayName;

  final String id;

  final bool isActive;

  final bool isDefault;

  final String stripePaymentMethodId;

  final String updatedAt;

  final String userId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$billingAddressCity = billingAddressCity;
    _resultData['billingAddressCity'] = l$billingAddressCity;
    final l$billingAddressCountry = billingAddressCountry;
    _resultData['billingAddressCountry'] = l$billingAddressCountry;
    final l$billingAddressLine1 = billingAddressLine1;
    _resultData['billingAddressLine1'] = l$billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    _resultData['billingAddressLine2'] = l$billingAddressLine2;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    _resultData['billingAddressPostalCode'] = l$billingAddressPostalCode;
    final l$billingAddressState = billingAddressState;
    _resultData['billingAddressState'] = l$billingAddressState;
    final l$billingEmail = billingEmail;
    _resultData['billingEmail'] = l$billingEmail;
    final l$billingName = billingName;
    _resultData['billingName'] = l$billingName;
    final l$billingPhone = billingPhone;
    _resultData['billingPhone'] = l$billingPhone;
    final l$cardBrand = cardBrand;
    _resultData['cardBrand'] = l$cardBrand;
    final l$cardCountry = cardCountry;
    _resultData['cardCountry'] = l$cardCountry;
    final l$cardLast4 = cardLast4;
    _resultData['cardLast4'] = l$cardLast4;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$customerId = customerId;
    _resultData['customerId'] = l$customerId;
    final l$displayName = displayName;
    _resultData['displayName'] = l$displayName;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$isDefault = isDefault;
    _resultData['isDefault'] = l$isDefault;
    final l$stripePaymentMethodId = stripePaymentMethodId;
    _resultData['stripePaymentMethodId'] = l$stripePaymentMethodId;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$billingAddressCity = billingAddressCity;
    final l$billingAddressCountry = billingAddressCountry;
    final l$billingAddressLine1 = billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final l$billingAddressState = billingAddressState;
    final l$billingEmail = billingEmail;
    final l$billingName = billingName;
    final l$billingPhone = billingPhone;
    final l$cardBrand = cardBrand;
    final l$cardCountry = cardCountry;
    final l$cardLast4 = cardLast4;
    final l$createdAt = createdAt;
    final l$customerId = customerId;
    final l$displayName = displayName;
    final l$id = id;
    final l$isActive = isActive;
    final l$isDefault = isDefault;
    final l$stripePaymentMethodId = stripePaymentMethodId;
    final l$updatedAt = updatedAt;
    final l$userId = userId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$billingAddressCity,
      l$billingAddressCountry,
      l$billingAddressLine1,
      l$billingAddressLine2,
      l$billingAddressPostalCode,
      l$billingAddressState,
      l$billingEmail,
      l$billingName,
      l$billingPhone,
      l$cardBrand,
      l$cardCountry,
      l$cardLast4,
      l$createdAt,
      l$customerId,
      l$displayName,
      l$id,
      l$isActive,
      l$isDefault,
      l$stripePaymentMethodId,
      l$updatedAt,
      l$userId,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ListPaymentMethods$listPaymentMethods ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddressCity = billingAddressCity;
    final lOther$billingAddressCity = other.billingAddressCity;
    if (l$billingAddressCity != lOther$billingAddressCity) {
      return false;
    }
    final l$billingAddressCountry = billingAddressCountry;
    final lOther$billingAddressCountry = other.billingAddressCountry;
    if (l$billingAddressCountry != lOther$billingAddressCountry) {
      return false;
    }
    final l$billingAddressLine1 = billingAddressLine1;
    final lOther$billingAddressLine1 = other.billingAddressLine1;
    if (l$billingAddressLine1 != lOther$billingAddressLine1) {
      return false;
    }
    final l$billingAddressLine2 = billingAddressLine2;
    final lOther$billingAddressLine2 = other.billingAddressLine2;
    if (l$billingAddressLine2 != lOther$billingAddressLine2) {
      return false;
    }
    final l$billingAddressPostalCode = billingAddressPostalCode;
    final lOther$billingAddressPostalCode = other.billingAddressPostalCode;
    if (l$billingAddressPostalCode != lOther$billingAddressPostalCode) {
      return false;
    }
    final l$billingAddressState = billingAddressState;
    final lOther$billingAddressState = other.billingAddressState;
    if (l$billingAddressState != lOther$billingAddressState) {
      return false;
    }
    final l$billingEmail = billingEmail;
    final lOther$billingEmail = other.billingEmail;
    if (l$billingEmail != lOther$billingEmail) {
      return false;
    }
    final l$billingName = billingName;
    final lOther$billingName = other.billingName;
    if (l$billingName != lOther$billingName) {
      return false;
    }
    final l$billingPhone = billingPhone;
    final lOther$billingPhone = other.billingPhone;
    if (l$billingPhone != lOther$billingPhone) {
      return false;
    }
    final l$cardBrand = cardBrand;
    final lOther$cardBrand = other.cardBrand;
    if (l$cardBrand != lOther$cardBrand) {
      return false;
    }
    final l$cardCountry = cardCountry;
    final lOther$cardCountry = other.cardCountry;
    if (l$cardCountry != lOther$cardCountry) {
      return false;
    }
    final l$cardLast4 = cardLast4;
    final lOther$cardLast4 = other.cardLast4;
    if (l$cardLast4 != lOther$cardLast4) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$customerId = customerId;
    final lOther$customerId = other.customerId;
    if (l$customerId != lOther$customerId) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$isDefault = isDefault;
    final lOther$isDefault = other.isDefault;
    if (l$isDefault != lOther$isDefault) {
      return false;
    }
    final l$stripePaymentMethodId = stripePaymentMethodId;
    final lOther$stripePaymentMethodId = other.stripePaymentMethodId;
    if (l$stripePaymentMethodId != lOther$stripePaymentMethodId) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$ListPaymentMethods$listPaymentMethods
    on Query$ListPaymentMethods$listPaymentMethods {
  CopyWith$Query$ListPaymentMethods$listPaymentMethods<
    Query$ListPaymentMethods$listPaymentMethods
  >
  get copyWith =>
      CopyWith$Query$ListPaymentMethods$listPaymentMethods(this, (i) => i);
}

abstract class CopyWith$Query$ListPaymentMethods$listPaymentMethods<TRes> {
  factory CopyWith$Query$ListPaymentMethods$listPaymentMethods(
    Query$ListPaymentMethods$listPaymentMethods instance,
    TRes Function(Query$ListPaymentMethods$listPaymentMethods) then,
  ) = _CopyWithImpl$Query$ListPaymentMethods$listPaymentMethods;

  factory CopyWith$Query$ListPaymentMethods$listPaymentMethods.stub(TRes res) =
      _CopyWithStubImpl$Query$ListPaymentMethods$listPaymentMethods;

  TRes call({
    String? billingAddressCity,
    String? billingAddressCountry,
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressPostalCode,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
    String? billingPhone,
    String? cardBrand,
    String? cardCountry,
    String? cardLast4,
    String? createdAt,
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$ListPaymentMethods$listPaymentMethods<TRes>
    implements CopyWith$Query$ListPaymentMethods$listPaymentMethods<TRes> {
  _CopyWithImpl$Query$ListPaymentMethods$listPaymentMethods(
    this._instance,
    this._then,
  );

  final Query$ListPaymentMethods$listPaymentMethods _instance;

  final TRes Function(Query$ListPaymentMethods$listPaymentMethods) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddressCity = _undefined,
    Object? billingAddressCountry = _undefined,
    Object? billingAddressLine1 = _undefined,
    Object? billingAddressLine2 = _undefined,
    Object? billingAddressPostalCode = _undefined,
    Object? billingAddressState = _undefined,
    Object? billingEmail = _undefined,
    Object? billingName = _undefined,
    Object? billingPhone = _undefined,
    Object? cardBrand = _undefined,
    Object? cardCountry = _undefined,
    Object? cardLast4 = _undefined,
    Object? createdAt = _undefined,
    Object? customerId = _undefined,
    Object? displayName = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? isDefault = _undefined,
    Object? stripePaymentMethodId = _undefined,
    Object? updatedAt = _undefined,
    Object? userId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ListPaymentMethods$listPaymentMethods(
      billingAddressCity: billingAddressCity == _undefined
          ? _instance.billingAddressCity
          : (billingAddressCity as String?),
      billingAddressCountry: billingAddressCountry == _undefined
          ? _instance.billingAddressCountry
          : (billingAddressCountry as String?),
      billingAddressLine1: billingAddressLine1 == _undefined
          ? _instance.billingAddressLine1
          : (billingAddressLine1 as String?),
      billingAddressLine2: billingAddressLine2 == _undefined
          ? _instance.billingAddressLine2
          : (billingAddressLine2 as String?),
      billingAddressPostalCode: billingAddressPostalCode == _undefined
          ? _instance.billingAddressPostalCode
          : (billingAddressPostalCode as String?),
      billingAddressState: billingAddressState == _undefined
          ? _instance.billingAddressState
          : (billingAddressState as String?),
      billingEmail: billingEmail == _undefined
          ? _instance.billingEmail
          : (billingEmail as String?),
      billingName: billingName == _undefined
          ? _instance.billingName
          : (billingName as String?),
      billingPhone: billingPhone == _undefined
          ? _instance.billingPhone
          : (billingPhone as String?),
      cardBrand: cardBrand == _undefined
          ? _instance.cardBrand
          : (cardBrand as String?),
      cardCountry: cardCountry == _undefined
          ? _instance.cardCountry
          : (cardCountry as String?),
      cardLast4: cardLast4 == _undefined
          ? _instance.cardLast4
          : (cardLast4 as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      customerId: customerId == _undefined || customerId == null
          ? _instance.customerId
          : (customerId as int),
      displayName: displayName == _undefined || displayName == null
          ? _instance.displayName
          : (displayName as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      isActive: isActive == _undefined || isActive == null
          ? _instance.isActive
          : (isActive as bool),
      isDefault: isDefault == _undefined || isDefault == null
          ? _instance.isDefault
          : (isDefault as bool),
      stripePaymentMethodId:
          stripePaymentMethodId == _undefined || stripePaymentMethodId == null
          ? _instance.stripePaymentMethodId
          : (stripePaymentMethodId as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ListPaymentMethods$listPaymentMethods<TRes>
    implements CopyWith$Query$ListPaymentMethods$listPaymentMethods<TRes> {
  _CopyWithStubImpl$Query$ListPaymentMethods$listPaymentMethods(this._res);

  TRes _res;

  call({
    String? billingAddressCity,
    String? billingAddressCountry,
    String? billingAddressLine1,
    String? billingAddressLine2,
    String? billingAddressPostalCode,
    String? billingAddressState,
    String? billingEmail,
    String? billingName,
    String? billingPhone,
    String? cardBrand,
    String? cardCountry,
    String? cardLast4,
    String? createdAt,
    int? customerId,
    String? displayName,
    String? id,
    bool? isActive,
    bool? isDefault,
    String? stripePaymentMethodId,
    String? updatedAt,
    String? userId,
    String? $__typename,
  }) => _res;
}
