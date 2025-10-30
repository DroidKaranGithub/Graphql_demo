import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetDefaultPaymentMethod {
  Query$GetDefaultPaymentMethod({
    this.getDefaultPaymentMethod,
    this.$__typename = 'Query',
  });

  factory Query$GetDefaultPaymentMethod.fromJson(Map<String, dynamic> json) {
    final l$getDefaultPaymentMethod = json['getDefaultPaymentMethod'];
    final l$$__typename = json['__typename'];
    return Query$GetDefaultPaymentMethod(
      getDefaultPaymentMethod: l$getDefaultPaymentMethod == null
          ? null
          : Query$GetDefaultPaymentMethod$getDefaultPaymentMethod.fromJson(
              l$getDefaultPaymentMethod as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Query$GetDefaultPaymentMethod$getDefaultPaymentMethod?
  getDefaultPaymentMethod;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$getDefaultPaymentMethod = getDefaultPaymentMethod;
    resultData['getDefaultPaymentMethod'] = l$getDefaultPaymentMethod
        ?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$getDefaultPaymentMethod = getDefaultPaymentMethod;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getDefaultPaymentMethod, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDefaultPaymentMethod ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getDefaultPaymentMethod = getDefaultPaymentMethod;
    final lOther$getDefaultPaymentMethod = other.getDefaultPaymentMethod;
    if (l$getDefaultPaymentMethod != lOther$getDefaultPaymentMethod) {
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

extension UtilityExtension$Query$GetDefaultPaymentMethod
    on Query$GetDefaultPaymentMethod {
  CopyWith$Query$GetDefaultPaymentMethod<Query$GetDefaultPaymentMethod>
  get copyWith => CopyWith$Query$GetDefaultPaymentMethod(this, (i) => i);
}

abstract class CopyWith$Query$GetDefaultPaymentMethod<TRes> {
  factory CopyWith$Query$GetDefaultPaymentMethod(
    Query$GetDefaultPaymentMethod instance,
    TRes Function(Query$GetDefaultPaymentMethod) then,
  ) = _CopyWithImpl$Query$GetDefaultPaymentMethod;

  factory CopyWith$Query$GetDefaultPaymentMethod.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDefaultPaymentMethod;

  TRes call({
    Query$GetDefaultPaymentMethod$getDefaultPaymentMethod?
    getDefaultPaymentMethod,
    String? $__typename,
  });
  CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes>
  get getDefaultPaymentMethod;
}

class _CopyWithImpl$Query$GetDefaultPaymentMethod<TRes>
    implements CopyWith$Query$GetDefaultPaymentMethod<TRes> {
  _CopyWithImpl$Query$GetDefaultPaymentMethod(this._instance, this._then);

  final Query$GetDefaultPaymentMethod _instance;

  final TRes Function(Query$GetDefaultPaymentMethod) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getDefaultPaymentMethod = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDefaultPaymentMethod(
      getDefaultPaymentMethod: getDefaultPaymentMethod == _undefined
          ? _instance.getDefaultPaymentMethod
          : (getDefaultPaymentMethod
                as Query$GetDefaultPaymentMethod$getDefaultPaymentMethod?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes>
  get getDefaultPaymentMethod {
    final local$getDefaultPaymentMethod = _instance.getDefaultPaymentMethod;
    return local$getDefaultPaymentMethod == null
        ? CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
            local$getDefaultPaymentMethod,
            (e) => call(getDefaultPaymentMethod: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetDefaultPaymentMethod<TRes>
    implements CopyWith$Query$GetDefaultPaymentMethod<TRes> {
  _CopyWithStubImpl$Query$GetDefaultPaymentMethod(this._res);

  final TRes _res;

  call({
    Query$GetDefaultPaymentMethod$getDefaultPaymentMethod?
    getDefaultPaymentMethod,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes>
  get getDefaultPaymentMethod =>
      CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod.stub(_res);
}

const documentNodeQueryGetDefaultPaymentMethod = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetDefaultPaymentMethod'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getDefaultPaymentMethod'),
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'billingAddressCity'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressCountry'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressLine1'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressLine2'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressPostalCode'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingAddressState'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingEmail'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingName'),
                ),
                FieldNode(
                  name: NameNode(value: 'billingPhone'),
                ),
                FieldNode(
                  name: NameNode(value: 'cardBrand'),
                ),
                FieldNode(
                  name: NameNode(value: 'cardCountry'),
                ),
                FieldNode(
                  name: NameNode(value: 'cardLast4'),
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'customerId'),
                ),
                FieldNode(
                  name: NameNode(value: 'displayName'),
                ),
                FieldNode(
                  name: NameNode(value: 'id'),
                ),
                FieldNode(
                  name: NameNode(value: 'isActive'),
                ),
                FieldNode(
                  name: NameNode(value: 'isDefault'),
                ),
                FieldNode(
                  name: NameNode(value: 'stripePaymentMethodId'),
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
                ),
                FieldNode(
                  name: NameNode(value: 'userId'),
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
Query$GetDefaultPaymentMethod _parserFn$Query$GetDefaultPaymentMethod(
  Map<String, dynamic> data,
) => Query$GetDefaultPaymentMethod.fromJson(data);
typedef OnQueryComplete$Query$GetDefaultPaymentMethod =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetDefaultPaymentMethod?,
    );

class Options$Query$GetDefaultPaymentMethod
    extends graphql.QueryOptions<Query$GetDefaultPaymentMethod> {
  Options$Query$GetDefaultPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDefaultPaymentMethod? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetDefaultPaymentMethod? onComplete,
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
                     : _parserFn$Query$GetDefaultPaymentMethod(data),
               ),
         onError: onError,
         document: documentNodeQueryGetDefaultPaymentMethod,
         parserFn: _parserFn$Query$GetDefaultPaymentMethod,
       );

  final OnQueryComplete$Query$GetDefaultPaymentMethod? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetDefaultPaymentMethod
    extends graphql.WatchQueryOptions<Query$GetDefaultPaymentMethod> {
  WatchOptions$Query$GetDefaultPaymentMethod({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDefaultPaymentMethod? typedOptimisticResult,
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
         document: documentNodeQueryGetDefaultPaymentMethod,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetDefaultPaymentMethod,
       );
}

class FetchMoreOptions$Query$GetDefaultPaymentMethod
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetDefaultPaymentMethod({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetDefaultPaymentMethod,
       );
}

extension ClientExtension$Query$GetDefaultPaymentMethod
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetDefaultPaymentMethod>>
  query$GetDefaultPaymentMethod([
    Options$Query$GetDefaultPaymentMethod? options,
  ]) async =>
      query(options ?? Options$Query$GetDefaultPaymentMethod());

  graphql.ObservableQuery<Query$GetDefaultPaymentMethod>
  watchQuery$GetDefaultPaymentMethod([
    WatchOptions$Query$GetDefaultPaymentMethod? options,
  ]) =>
      watchQuery(options ?? WatchOptions$Query$GetDefaultPaymentMethod());

  void writeQuery$GetDefaultPaymentMethod({
    required Query$GetDefaultPaymentMethod data,
    bool broadcast = true,
  }) => writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetDefaultPaymentMethod,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetDefaultPaymentMethod? readQuery$GetDefaultPaymentMethod({
    bool optimistic = true,
  }) {
    final result = readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetDefaultPaymentMethod,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$GetDefaultPaymentMethod.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetDefaultPaymentMethod>
useQuery$GetDefaultPaymentMethod([
  Options$Query$GetDefaultPaymentMethod? options,
]) => graphql_flutter.useQuery(
  options ?? Options$Query$GetDefaultPaymentMethod(),
);
graphql.ObservableQuery<Query$GetDefaultPaymentMethod>
useWatchQuery$GetDefaultPaymentMethod([
  WatchOptions$Query$GetDefaultPaymentMethod? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetDefaultPaymentMethod(),
);

class Query$GetDefaultPaymentMethod$Widget
    extends graphql_flutter.Query<Query$GetDefaultPaymentMethod> {
  Query$GetDefaultPaymentMethod$Widget({
    widgets.Key? key,
    Options$Query$GetDefaultPaymentMethod? options,
    required graphql_flutter.QueryBuilder<Query$GetDefaultPaymentMethod>
    builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetDefaultPaymentMethod(),
         builder: builder,
       );
}

class Query$GetDefaultPaymentMethod$getDefaultPaymentMethod {
  Query$GetDefaultPaymentMethod$getDefaultPaymentMethod({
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

  factory Query$GetDefaultPaymentMethod$getDefaultPaymentMethod.fromJson(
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
    return Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
      billingAddressCity: l$billingAddressCity as String?,
      billingAddressCountry: l$billingAddressCountry as String?,
      billingAddressLine1: l$billingAddressLine1 as String?,
      billingAddressLine2: l$billingAddressLine2 as String?,
      billingAddressPostalCode: l$billingAddressPostalCode as String?,
      billingAddressState: l$billingAddressState as String?,
      billingEmail: l$billingEmail as String?,
      billingName: l$billingName as String?,
      billingPhone: l$billingPhone as String?,
      cardBrand: l$cardBrand as String?,
      cardCountry: l$cardCountry as String?,
      cardLast4: l$cardLast4 as String?,
      createdAt: l$createdAt as String,
      customerId: l$customerId as int,
      displayName: l$displayName as String,
      id: l$id as String,
      isActive: l$isActive as bool,
      isDefault: l$isDefault as bool,
      stripePaymentMethodId: l$stripePaymentMethodId as String,
      updatedAt: l$updatedAt as String,
      userId: l$userId as String,
      $__typename: l$$__typename as String,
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
    final resultData = <String, dynamic>{};
    final l$billingAddressCity = billingAddressCity;
    resultData['billingAddressCity'] = l$billingAddressCity;
    final l$billingAddressCountry = billingAddressCountry;
    resultData['billingAddressCountry'] = l$billingAddressCountry;
    final l$billingAddressLine1 = billingAddressLine1;
    resultData['billingAddressLine1'] = l$billingAddressLine1;
    final l$billingAddressLine2 = billingAddressLine2;
    resultData['billingAddressLine2'] = l$billingAddressLine2;
    final l$billingAddressPostalCode = billingAddressPostalCode;
    resultData['billingAddressPostalCode'] = l$billingAddressPostalCode;
    final l$billingAddressState = billingAddressState;
    resultData['billingAddressState'] = l$billingAddressState;
    final l$billingEmail = billingEmail;
    resultData['billingEmail'] = l$billingEmail;
    final l$billingName = billingName;
    resultData['billingName'] = l$billingName;
    final l$billingPhone = billingPhone;
    resultData['billingPhone'] = l$billingPhone;
    final l$cardBrand = cardBrand;
    resultData['cardBrand'] = l$cardBrand;
    final l$cardCountry = cardCountry;
    resultData['cardCountry'] = l$cardCountry;
    final l$cardLast4 = cardLast4;
    resultData['cardLast4'] = l$cardLast4;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$customerId = customerId;
    resultData['customerId'] = l$customerId;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$id = id;
    resultData['id'] = l$id;
    final l$isActive = isActive;
    resultData['isActive'] = l$isActive;
    final l$isDefault = isDefault;
    resultData['isDefault'] = l$isDefault;
    final l$stripePaymentMethodId = stripePaymentMethodId;
    resultData['stripePaymentMethodId'] = l$stripePaymentMethodId;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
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
    if (other is! Query$GetDefaultPaymentMethod$getDefaultPaymentMethod ||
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

extension UtilityExtension$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod
    on Query$GetDefaultPaymentMethod$getDefaultPaymentMethod {
  CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<
    Query$GetDefaultPaymentMethod$getDefaultPaymentMethod
  >
  get copyWith =>
      CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<
  TRes
> {
  factory CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
    Query$GetDefaultPaymentMethod$getDefaultPaymentMethod instance,
    TRes Function(Query$GetDefaultPaymentMethod$getDefaultPaymentMethod) then,
  ) = _CopyWithImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod;

  factory CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod;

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

class _CopyWithImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes>
    implements
        CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes> {
  _CopyWithImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
    this._instance,
    this._then,
  );

  final Query$GetDefaultPaymentMethod$getDefaultPaymentMethod _instance;

  final TRes Function(Query$GetDefaultPaymentMethod$getDefaultPaymentMethod)
  _then;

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
    Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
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

class _CopyWithStubImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<
  TRes
>
    implements
        CopyWith$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod<TRes> {
  _CopyWithStubImpl$Query$GetDefaultPaymentMethod$getDefaultPaymentMethod(
    this._res,
  );

  final TRes _res;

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
