import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetMySubscriptions {
  factory Variables$Query$GetMySubscriptions({
    InputGetMySubscriptionsInput? input,
  }) => Variables$Query$GetMySubscriptions._({
    if (input != null) r'input': input,
  });

  Variables$Query$GetMySubscriptions._(this._$data);

  factory Variables$Query$GetMySubscriptions.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('input')) {
      final l$input = data['input'];
      result$data['input'] = l$input == null
          ? null
          : InputGetMySubscriptionsInput.fromJson(
              (l$input as Map<String, dynamic>),
            );
    }
    return Variables$Query$GetMySubscriptions._(result$data);
  }

  Map<String, dynamic> _$data;

  InputGetMySubscriptionsInput? get input =>
      (_$data['input'] as InputGetMySubscriptionsInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('input')) {
      final l$input = input;
      result$data['input'] = l$input?.toJson();
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetMySubscriptions<
    Variables$Query$GetMySubscriptions
  >
  get copyWith => CopyWith$Variables$Query$GetMySubscriptions(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMySubscriptions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (_$data.containsKey('input') != other._$data.containsKey('input')) {
      return false;
    }
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([_$data.containsKey('input') ? l$input : const {}]);
  }
}

abstract class CopyWith$Variables$Query$GetMySubscriptions<TRes> {
  factory CopyWith$Variables$Query$GetMySubscriptions(
    Variables$Query$GetMySubscriptions instance,
    TRes Function(Variables$Query$GetMySubscriptions) then,
  ) = _CopyWithImpl$Variables$Query$GetMySubscriptions;

  factory CopyWith$Variables$Query$GetMySubscriptions.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetMySubscriptions;

  TRes call({InputGetMySubscriptionsInput? input});
}

class _CopyWithImpl$Variables$Query$GetMySubscriptions<TRes>
    implements CopyWith$Variables$Query$GetMySubscriptions<TRes> {
  _CopyWithImpl$Variables$Query$GetMySubscriptions(this._instance, this._then);

  final Variables$Query$GetMySubscriptions _instance;

  final TRes Function(Variables$Query$GetMySubscriptions) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Query$GetMySubscriptions._({
      ..._instance._$data,
      if (input != _undefined)
        'input': (input as InputGetMySubscriptionsInput?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetMySubscriptions<TRes>
    implements CopyWith$Variables$Query$GetMySubscriptions<TRes> {
  _CopyWithStubImpl$Variables$Query$GetMySubscriptions(this._res);

  TRes _res;

  call({InputGetMySubscriptionsInput? input}) => _res;
}

class Query$GetMySubscriptions {
  Query$GetMySubscriptions({
    this.getMySubscriptions,
    this.$__typename = 'Query',
  });

  factory Query$GetMySubscriptions.fromJson(Map<String, dynamic> json) {
    final l$getMySubscriptions = json['getMySubscriptions'];
    final l$$__typename = json['__typename'];
    return Query$GetMySubscriptions(
      getMySubscriptions: l$getMySubscriptions == null
          ? null
          : Query$GetMySubscriptions$getMySubscriptions.fromJson(
              (l$getMySubscriptions as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetMySubscriptions$getMySubscriptions? getMySubscriptions;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getMySubscriptions = getMySubscriptions;
    _resultData['getMySubscriptions'] = l$getMySubscriptions?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getMySubscriptions = getMySubscriptions;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getMySubscriptions, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMySubscriptions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getMySubscriptions = getMySubscriptions;
    final lOther$getMySubscriptions = other.getMySubscriptions;
    if (l$getMySubscriptions != lOther$getMySubscriptions) {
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

extension UtilityExtension$Query$GetMySubscriptions
    on Query$GetMySubscriptions {
  CopyWith$Query$GetMySubscriptions<Query$GetMySubscriptions> get copyWith =>
      CopyWith$Query$GetMySubscriptions(this, (i) => i);
}

abstract class CopyWith$Query$GetMySubscriptions<TRes> {
  factory CopyWith$Query$GetMySubscriptions(
    Query$GetMySubscriptions instance,
    TRes Function(Query$GetMySubscriptions) then,
  ) = _CopyWithImpl$Query$GetMySubscriptions;

  factory CopyWith$Query$GetMySubscriptions.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMySubscriptions;

  TRes call({
    Query$GetMySubscriptions$getMySubscriptions? getMySubscriptions,
    String? $__typename,
  });
  CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes>
  get getMySubscriptions;
}

class _CopyWithImpl$Query$GetMySubscriptions<TRes>
    implements CopyWith$Query$GetMySubscriptions<TRes> {
  _CopyWithImpl$Query$GetMySubscriptions(this._instance, this._then);

  final Query$GetMySubscriptions _instance;

  final TRes Function(Query$GetMySubscriptions) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getMySubscriptions = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMySubscriptions(
      getMySubscriptions: getMySubscriptions == _undefined
          ? _instance.getMySubscriptions
          : (getMySubscriptions
                as Query$GetMySubscriptions$getMySubscriptions?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes>
  get getMySubscriptions {
    final local$getMySubscriptions = _instance.getMySubscriptions;
    return local$getMySubscriptions == null
        ? CopyWith$Query$GetMySubscriptions$getMySubscriptions.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetMySubscriptions$getMySubscriptions(
            local$getMySubscriptions,
            (e) => call(getMySubscriptions: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetMySubscriptions<TRes>
    implements CopyWith$Query$GetMySubscriptions<TRes> {
  _CopyWithStubImpl$Query$GetMySubscriptions(this._res);

  TRes _res;

  call({
    Query$GetMySubscriptions$getMySubscriptions? getMySubscriptions,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes>
  get getMySubscriptions =>
      CopyWith$Query$GetMySubscriptions$getMySubscriptions.stub(_res);
}

const documentNodeQueryGetMySubscriptions = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMySubscriptions'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'GetMySubscriptionsInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getMySubscriptions'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'subscriptions'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'influencerId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'planAmount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'stripeSubscriptionId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'transactions'),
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
                              name: NameNode(value: 'brandName'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'maskedCardNumber'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'transactionDate'),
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
                        name: NameNode(value: 'username'),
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
Query$GetMySubscriptions _parserFn$Query$GetMySubscriptions(
  Map<String, dynamic> data,
) => Query$GetMySubscriptions.fromJson(data);
typedef OnQueryComplete$Query$GetMySubscriptions =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetMySubscriptions?);

class Options$Query$GetMySubscriptions
    extends graphql.QueryOptions<Query$GetMySubscriptions> {
  Options$Query$GetMySubscriptions({
    String? operationName,
    Variables$Query$GetMySubscriptions? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMySubscriptions? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetMySubscriptions? onComplete,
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
                 data == null ? null : _parserFn$Query$GetMySubscriptions(data),
               ),
         onError: onError,
         document: documentNodeQueryGetMySubscriptions,
         parserFn: _parserFn$Query$GetMySubscriptions,
       );

  final OnQueryComplete$Query$GetMySubscriptions? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetMySubscriptions
    extends graphql.WatchQueryOptions<Query$GetMySubscriptions> {
  WatchOptions$Query$GetMySubscriptions({
    String? operationName,
    Variables$Query$GetMySubscriptions? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMySubscriptions? typedOptimisticResult,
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
         document: documentNodeQueryGetMySubscriptions,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetMySubscriptions,
       );
}

class FetchMoreOptions$Query$GetMySubscriptions
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetMySubscriptions({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetMySubscriptions? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetMySubscriptions,
       );
}

extension ClientExtension$Query$GetMySubscriptions on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetMySubscriptions>>
  query$GetMySubscriptions([Options$Query$GetMySubscriptions? options]) async =>
      await this.query(options ?? Options$Query$GetMySubscriptions());

  graphql.ObservableQuery<Query$GetMySubscriptions>
  watchQuery$GetMySubscriptions([
    WatchOptions$Query$GetMySubscriptions? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetMySubscriptions());

  void writeQuery$GetMySubscriptions({
    required Query$GetMySubscriptions data,
    Variables$Query$GetMySubscriptions? variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetMySubscriptions,
      ),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetMySubscriptions? readQuery$GetMySubscriptions({
    Variables$Query$GetMySubscriptions? variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetMySubscriptions,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetMySubscriptions.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetMySubscriptions>
useQuery$GetMySubscriptions([Options$Query$GetMySubscriptions? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetMySubscriptions());
graphql.ObservableQuery<Query$GetMySubscriptions>
useWatchQuery$GetMySubscriptions([
  WatchOptions$Query$GetMySubscriptions? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetMySubscriptions(),
);

class Query$GetMySubscriptions$Widget
    extends graphql_flutter.Query<Query$GetMySubscriptions> {
  Query$GetMySubscriptions$Widget({
    widgets.Key? key,
    Options$Query$GetMySubscriptions? options,
    required graphql_flutter.QueryBuilder<Query$GetMySubscriptions> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetMySubscriptions(),
         builder: builder,
       );
}

class Query$GetMySubscriptions$getMySubscriptions {
  Query$GetMySubscriptions$getMySubscriptions({
    required this.subscriptions,
    this.$__typename = 'MySubscriptionsResponse',
  });

  factory Query$GetMySubscriptions$getMySubscriptions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$subscriptions = json['subscriptions'];
    final l$$__typename = json['__typename'];
    return Query$GetMySubscriptions$getMySubscriptions(
      subscriptions: (l$subscriptions as List<dynamic>)
          .map(
            (e) =>
                Query$GetMySubscriptions$getMySubscriptions$subscriptions.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>
  subscriptions;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$subscriptions = subscriptions;
    _resultData['subscriptions'] = l$subscriptions
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$subscriptions = subscriptions;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$subscriptions.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMySubscriptions$getMySubscriptions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$subscriptions = subscriptions;
    final lOther$subscriptions = other.subscriptions;
    if (l$subscriptions.length != lOther$subscriptions.length) {
      return false;
    }
    for (int i = 0; i < l$subscriptions.length; i++) {
      final l$subscriptions$entry = l$subscriptions[i];
      final lOther$subscriptions$entry = lOther$subscriptions[i];
      if (l$subscriptions$entry != lOther$subscriptions$entry) {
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

extension UtilityExtension$Query$GetMySubscriptions$getMySubscriptions
    on Query$GetMySubscriptions$getMySubscriptions {
  CopyWith$Query$GetMySubscriptions$getMySubscriptions<
    Query$GetMySubscriptions$getMySubscriptions
  >
  get copyWith =>
      CopyWith$Query$GetMySubscriptions$getMySubscriptions(this, (i) => i);
}

abstract class CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes> {
  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions(
    Query$GetMySubscriptions$getMySubscriptions instance,
    TRes Function(Query$GetMySubscriptions$getMySubscriptions) then,
  ) = _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions;

  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions;

  TRes call({
    List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
    subscriptions,
    String? $__typename,
  });
  TRes subscriptions(
    Iterable<Query$GetMySubscriptions$getMySubscriptions$subscriptions>
    Function(
      Iterable<
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
          Query$GetMySubscriptions$getMySubscriptions$subscriptions
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions<TRes>
    implements CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes> {
  _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions(
    this._instance,
    this._then,
  );

  final Query$GetMySubscriptions$getMySubscriptions _instance;

  final TRes Function(Query$GetMySubscriptions$getMySubscriptions) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? subscriptions = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMySubscriptions$getMySubscriptions(
      subscriptions: subscriptions == _undefined || subscriptions == null
          ? _instance.subscriptions
          : (subscriptions
                as List<
                  Query$GetMySubscriptions$getMySubscriptions$subscriptions
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes subscriptions(
    Iterable<Query$GetMySubscriptions$getMySubscriptions$subscriptions>
    Function(
      Iterable<
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
          Query$GetMySubscriptions$getMySubscriptions$subscriptions
        >
      >,
    )
    _fn,
  ) => call(
    subscriptions: _fn(
      _instance.subscriptions.map(
        (e) =>
            CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions<TRes>
    implements CopyWith$Query$GetMySubscriptions$getMySubscriptions<TRes> {
  _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions(this._res);

  TRes _res;

  call({
    List<Query$GetMySubscriptions$getMySubscriptions$subscriptions>?
    subscriptions,
    String? $__typename,
  }) => _res;

  subscriptions(_fn) => _res;
}

class Query$GetMySubscriptions$getMySubscriptions$subscriptions {
  Query$GetMySubscriptions$getMySubscriptions$subscriptions({
    this.displayName,
    this.influencerId,
    this.planAmount,
    this.profileImage,
    this.stripeSubscriptionId,
    required this.transactions,
    this.username,
    this.$__typename = 'Subscription',
  });

  factory Query$GetMySubscriptions$getMySubscriptions$subscriptions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$displayName = json['displayName'];
    final l$influencerId = json['influencerId'];
    final l$planAmount = json['planAmount'];
    final l$profileImage = json['profileImage'];
    final l$stripeSubscriptionId = json['stripeSubscriptionId'];
    final l$transactions = json['transactions'];
    final l$username = json['username'];
    final l$$__typename = json['__typename'];
    return Query$GetMySubscriptions$getMySubscriptions$subscriptions(
      displayName: (l$displayName as String?),
      influencerId: (l$influencerId as String?),
      planAmount: (l$planAmount as num?)?.toDouble(),
      profileImage: (l$profileImage as String?),
      stripeSubscriptionId: (l$stripeSubscriptionId as String?),
      transactions: (l$transactions as List<dynamic>)
          .map(
            (e) =>
                Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      username: (l$username as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String? displayName;

  final String? influencerId;

  final double? planAmount;

  final String? profileImage;

  final String? stripeSubscriptionId;

  final List<
    Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
  >
  transactions;

  final String? username;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$displayName = displayName;
    _resultData['displayName'] = l$displayName;
    final l$influencerId = influencerId;
    _resultData['influencerId'] = l$influencerId;
    final l$planAmount = planAmount;
    _resultData['planAmount'] = l$planAmount;
    final l$profileImage = profileImage;
    _resultData['profileImage'] = l$profileImage;
    final l$stripeSubscriptionId = stripeSubscriptionId;
    _resultData['stripeSubscriptionId'] = l$stripeSubscriptionId;
    final l$transactions = transactions;
    _resultData['transactions'] = l$transactions
        .map((e) => e.toJson())
        .toList();
    final l$username = username;
    _resultData['username'] = l$username;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$displayName = displayName;
    final l$influencerId = influencerId;
    final l$planAmount = planAmount;
    final l$profileImage = profileImage;
    final l$stripeSubscriptionId = stripeSubscriptionId;
    final l$transactions = transactions;
    final l$username = username;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$displayName,
      l$influencerId,
      l$planAmount,
      l$profileImage,
      l$stripeSubscriptionId,
      Object.hashAll(l$transactions.map((v) => v)),
      l$username,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMySubscriptions$getMySubscriptions$subscriptions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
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
    final l$profileImage = profileImage;
    final lOther$profileImage = other.profileImage;
    if (l$profileImage != lOther$profileImage) {
      return false;
    }
    final l$stripeSubscriptionId = stripeSubscriptionId;
    final lOther$stripeSubscriptionId = other.stripeSubscriptionId;
    if (l$stripeSubscriptionId != lOther$stripeSubscriptionId) {
      return false;
    }
    final l$transactions = transactions;
    final lOther$transactions = other.transactions;
    if (l$transactions.length != lOther$transactions.length) {
      return false;
    }
    for (int i = 0; i < l$transactions.length; i++) {
      final l$transactions$entry = l$transactions[i];
      final lOther$transactions$entry = lOther$transactions[i];
      if (l$transactions$entry != lOther$transactions$entry) {
        return false;
      }
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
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

extension UtilityExtension$Query$GetMySubscriptions$getMySubscriptions$subscriptions
    on Query$GetMySubscriptions$getMySubscriptions$subscriptions {
  CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
    Query$GetMySubscriptions$getMySubscriptions$subscriptions
  >
  get copyWith =>
      CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
  TRes
> {
  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions(
    Query$GetMySubscriptions$getMySubscriptions$subscriptions instance,
    TRes Function(Query$GetMySubscriptions$getMySubscriptions$subscriptions)
    then,
  ) = _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions;

  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions;

  TRes call({
    String? displayName,
    String? influencerId,
    double? planAmount,
    String? profileImage,
    String? stripeSubscriptionId,
    List<
      Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    >?
    transactions,
    String? username,
    String? $__typename,
  });
  TRes transactions(
    Iterable<
      Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    >
    Function(
      Iterable<
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
          Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
  TRes
>
    implements
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
          TRes
        > {
  _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions(
    this._instance,
    this._then,
  );

  final Query$GetMySubscriptions$getMySubscriptions$subscriptions _instance;

  final TRes Function(Query$GetMySubscriptions$getMySubscriptions$subscriptions)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? displayName = _undefined,
    Object? influencerId = _undefined,
    Object? planAmount = _undefined,
    Object? profileImage = _undefined,
    Object? stripeSubscriptionId = _undefined,
    Object? transactions = _undefined,
    Object? username = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMySubscriptions$getMySubscriptions$subscriptions(
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      planAmount: planAmount == _undefined
          ? _instance.planAmount
          : (planAmount as double?),
      profileImage: profileImage == _undefined
          ? _instance.profileImage
          : (profileImage as String?),
      stripeSubscriptionId: stripeSubscriptionId == _undefined
          ? _instance.stripeSubscriptionId
          : (stripeSubscriptionId as String?),
      transactions: transactions == _undefined || transactions == null
          ? _instance.transactions
          : (transactions
                as List<
                  Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
                >),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes transactions(
    Iterable<
      Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    >
    Function(
      Iterable<
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
          Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
        >
      >,
    )
    _fn,
  ) => call(
    transactions: _fn(
      _instance.transactions.map(
        (e) =>
            CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
  TRes
>
    implements
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions<
          TRes
        > {
  _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions(
    this._res,
  );

  TRes _res;

  call({
    String? displayName,
    String? influencerId,
    double? planAmount,
    String? profileImage,
    String? stripeSubscriptionId,
    List<
      Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    >?
    transactions,
    String? username,
    String? $__typename,
  }) => _res;

  transactions(_fn) => _res;
}

class Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions {
  Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions({
    this.amount,
    this.brandName,
    this.maskedCardNumber,
    this.transactionDate,
    this.$__typename = 'SubscriptionTransaction',
  });

  factory Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$brandName = json['brandName'];
    final l$maskedCardNumber = json['maskedCardNumber'];
    final l$transactionDate = json['transactionDate'];
    final l$$__typename = json['__typename'];
    return Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
      amount: (l$amount as num?)?.toDouble(),
      brandName: (l$brandName as String?),
      maskedCardNumber: (l$maskedCardNumber as String?),
      transactionDate: (l$transactionDate as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final double? amount;

  final String? brandName;

  final String? maskedCardNumber;

  final String? transactionDate;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$brandName = brandName;
    _resultData['brandName'] = l$brandName;
    final l$maskedCardNumber = maskedCardNumber;
    _resultData['maskedCardNumber'] = l$maskedCardNumber;
    final l$transactionDate = transactionDate;
    _resultData['transactionDate'] = l$transactionDate;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$brandName = brandName;
    final l$maskedCardNumber = maskedCardNumber;
    final l$transactionDate = transactionDate;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$brandName,
      l$maskedCardNumber,
      l$transactionDate,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$brandName = brandName;
    final lOther$brandName = other.brandName;
    if (l$brandName != lOther$brandName) {
      return false;
    }
    final l$maskedCardNumber = maskedCardNumber;
    final lOther$maskedCardNumber = other.maskedCardNumber;
    if (l$maskedCardNumber != lOther$maskedCardNumber) {
      return false;
    }
    final l$transactionDate = transactionDate;
    final lOther$transactionDate = other.transactionDate;
    if (l$transactionDate != lOther$transactionDate) {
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

extension UtilityExtension$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    on Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions {
  CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
    Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
  >
  get copyWith =>
      CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
  TRes
> {
  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
    Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
    instance,
    TRes Function(
      Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions,
    )
    then,
  ) = _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions;

  factory CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions;

  TRes call({
    double? amount,
    String? brandName,
    String? maskedCardNumber,
    String? transactionDate,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
  TRes
>
    implements
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
          TRes
        > {
  _CopyWithImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
    this._instance,
    this._then,
  );

  final Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions
  _instance;

  final TRes Function(
    Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? brandName = _undefined,
    Object? maskedCardNumber = _undefined,
    Object? transactionDate = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
      amount: amount == _undefined ? _instance.amount : (amount as double?),
      brandName: brandName == _undefined
          ? _instance.brandName
          : (brandName as String?),
      maskedCardNumber: maskedCardNumber == _undefined
          ? _instance.maskedCardNumber
          : (maskedCardNumber as String?),
      transactionDate: transactionDate == _undefined
          ? _instance.transactionDate
          : (transactionDate as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
  TRes
>
    implements
        CopyWith$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions<
          TRes
        > {
  _CopyWithStubImpl$Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions(
    this._res,
  );

  TRes _res;

  call({
    double? amount,
    String? brandName,
    String? maskedCardNumber,
    String? transactionDate,
    String? $__typename,
  }) => _res;
}
