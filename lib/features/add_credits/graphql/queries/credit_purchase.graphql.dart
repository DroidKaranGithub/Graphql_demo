import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/add_credits/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreditPurchase {
  factory Variables$Mutation$CreditPurchase({
    required Input$CreditPurchaseInput input,
  }) => Variables$Mutation$CreditPurchase._({'input': input});

  Variables$Mutation$CreditPurchase._(this._$data);

  factory Variables$Mutation$CreditPurchase.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$CreditPurchaseInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$CreditPurchase._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreditPurchaseInput get input =>
      _$data['input'] as Input$CreditPurchaseInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreditPurchase<Variables$Mutation$CreditPurchase>
  get copyWith => CopyWith$Variables$Mutation$CreditPurchase(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreditPurchase ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    return Object.hashAll([l$input]);
  }
}

abstract class CopyWith$Variables$Mutation$CreditPurchase<TRes> {
  factory CopyWith$Variables$Mutation$CreditPurchase(
    Variables$Mutation$CreditPurchase instance,
    TRes Function(Variables$Mutation$CreditPurchase) then,
  ) = _CopyWithImpl$Variables$Mutation$CreditPurchase;

  factory CopyWith$Variables$Mutation$CreditPurchase.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreditPurchase;

  TRes call({Input$CreditPurchaseInput? input});
}

class _CopyWithImpl$Variables$Mutation$CreditPurchase<TRes>
    implements CopyWith$Variables$Mutation$CreditPurchase<TRes> {
  _CopyWithImpl$Variables$Mutation$CreditPurchase(this._instance, this._then);

  final Variables$Mutation$CreditPurchase _instance;

  final TRes Function(Variables$Mutation$CreditPurchase) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$CreditPurchase._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$CreditPurchaseInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreditPurchase<TRes>
    implements CopyWith$Variables$Mutation$CreditPurchase<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreditPurchase(this._res);

  final TRes _res;

  call({Input$CreditPurchaseInput? input}) => _res;
}

class Mutation$CreditPurchase {
  Mutation$CreditPurchase({this.creditPurchase, this.$__typename = 'Mutation'});

  factory Mutation$CreditPurchase.fromJson(Map<String, dynamic> json) {
    final l$creditPurchase = json['creditPurchase'];
    final l$$__typename = json['__typename'];
    return Mutation$CreditPurchase(
      creditPurchase: l$creditPurchase == null
          ? null
          : Mutation$CreditPurchase$creditPurchase.fromJson(
              l$creditPurchase as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$CreditPurchase$creditPurchase? creditPurchase;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$creditPurchase = creditPurchase;
    resultData['creditPurchase'] = l$creditPurchase?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$creditPurchase = creditPurchase;
    final l$$__typename = $__typename;
    return Object.hashAll([l$creditPurchase, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreditPurchase || runtimeType != other.runtimeType) {
      return false;
    }
    final l$creditPurchase = creditPurchase;
    final lOther$creditPurchase = other.creditPurchase;
    if (l$creditPurchase != lOther$creditPurchase) {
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

extension UtilityExtension$Mutation$CreditPurchase on Mutation$CreditPurchase {
  CopyWith$Mutation$CreditPurchase<Mutation$CreditPurchase> get copyWith =>
      CopyWith$Mutation$CreditPurchase(this, (i) => i);
}

abstract class CopyWith$Mutation$CreditPurchase<TRes> {
  factory CopyWith$Mutation$CreditPurchase(
    Mutation$CreditPurchase instance,
    TRes Function(Mutation$CreditPurchase) then,
  ) = _CopyWithImpl$Mutation$CreditPurchase;

  factory CopyWith$Mutation$CreditPurchase.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreditPurchase;

  TRes call({
    Mutation$CreditPurchase$creditPurchase? creditPurchase,
    String? $__typename,
  });
  CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> get creditPurchase;
}

class _CopyWithImpl$Mutation$CreditPurchase<TRes>
    implements CopyWith$Mutation$CreditPurchase<TRes> {
  _CopyWithImpl$Mutation$CreditPurchase(this._instance, this._then);

  final Mutation$CreditPurchase _instance;

  final TRes Function(Mutation$CreditPurchase) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? creditPurchase = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreditPurchase(
      creditPurchase: creditPurchase == _undefined
          ? _instance.creditPurchase
          : (creditPurchase as Mutation$CreditPurchase$creditPurchase?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> get creditPurchase {
    final local$creditPurchase = _instance.creditPurchase;
    return local$creditPurchase == null
        ? CopyWith$Mutation$CreditPurchase$creditPurchase.stub(_then(_instance))
        : CopyWith$Mutation$CreditPurchase$creditPurchase(
            local$creditPurchase,
            (e) => call(creditPurchase: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreditPurchase<TRes>
    implements CopyWith$Mutation$CreditPurchase<TRes> {
  _CopyWithStubImpl$Mutation$CreditPurchase(this._res);

  final TRes _res;

  call({
    Mutation$CreditPurchase$creditPurchase? creditPurchase,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> get creditPurchase =>
      CopyWith$Mutation$CreditPurchase$creditPurchase.stub(_res);
}

const documentNodeMutationCreditPurchase = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreditPurchase'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreditPurchaseInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'creditPurchase'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'status'),
                ),
                FieldNode(
                  name: NameNode(value: 'transactionId'),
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
Mutation$CreditPurchase _parserFn$Mutation$CreditPurchase(
  Map<String, dynamic> data,
) => Mutation$CreditPurchase.fromJson(data);
typedef OnMutationCompleted$Mutation$CreditPurchase =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreditPurchase?);

class Options$Mutation$CreditPurchase
    extends graphql.MutationOptions<Mutation$CreditPurchase> {
  Options$Mutation$CreditPurchase({
    String? operationName,
    required Variables$Mutation$CreditPurchase variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreditPurchase? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreditPurchase? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreditPurchase>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$CreditPurchase(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreditPurchase,
         parserFn: _parserFn$Mutation$CreditPurchase,
       );

  final OnMutationCompleted$Mutation$CreditPurchase? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreditPurchase
    extends graphql.WatchQueryOptions<Mutation$CreditPurchase> {
  WatchOptions$Mutation$CreditPurchase({
    String? operationName,
    required Variables$Mutation$CreditPurchase variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreditPurchase? typedOptimisticResult,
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
         document: documentNodeMutationCreditPurchase,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreditPurchase,
       );
}

extension ClientExtension$Mutation$CreditPurchase on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreditPurchase>> mutate$CreditPurchase(
    Options$Mutation$CreditPurchase options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$CreditPurchase> watchMutation$CreditPurchase(
    WatchOptions$Mutation$CreditPurchase options,
  ) => watchMutation(options);
}

class Mutation$CreditPurchase$HookResult {
  Mutation$CreditPurchase$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreditPurchase runMutation;

  final graphql.QueryResult<Mutation$CreditPurchase> result;
}

Mutation$CreditPurchase$HookResult useMutation$CreditPurchase([
  WidgetOptions$Mutation$CreditPurchase? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreditPurchase(),
  );
  return Mutation$CreditPurchase$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreditPurchase>
useWatchMutation$CreditPurchase(WatchOptions$Mutation$CreditPurchase options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreditPurchase
    extends graphql.MutationOptions<Mutation$CreditPurchase> {
  WidgetOptions$Mutation$CreditPurchase({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreditPurchase? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreditPurchase? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreditPurchase>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$CreditPurchase(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreditPurchase,
         parserFn: _parserFn$Mutation$CreditPurchase,
       );

  final OnMutationCompleted$Mutation$CreditPurchase? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreditPurchase =
    graphql.MultiSourceResult<Mutation$CreditPurchase> Function(
      Variables$Mutation$CreditPurchase, {
      Object? optimisticResult,
      Mutation$CreditPurchase? typedOptimisticResult,
    });
typedef Builder$Mutation$CreditPurchase =
    widgets.Widget Function(
      RunMutation$Mutation$CreditPurchase,
      graphql.QueryResult<Mutation$CreditPurchase>?,
    );

class Mutation$CreditPurchase$Widget
    extends graphql_flutter.Mutation<Mutation$CreditPurchase> {
  Mutation$CreditPurchase$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreditPurchase? options,
    required Builder$Mutation$CreditPurchase builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreditPurchase(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$CreditPurchase$creditPurchase {
  Mutation$CreditPurchase$creditPurchase({
    this.status,
    this.transactionId,
    this.$__typename = 'CreditPurchasePayload',
  });

  factory Mutation$CreditPurchase$creditPurchase.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$status = json['status'];
    final l$transactionId = json['transactionId'];
    final l$$__typename = json['__typename'];
    return Mutation$CreditPurchase$creditPurchase(
      status: l$status as String?,
      transactionId: l$transactionId as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? status;

  final String? transactionId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$status = status;
    resultData['status'] = l$status;
    final l$transactionId = transactionId;
    resultData['transactionId'] = l$transactionId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$status = status;
    final l$transactionId = transactionId;
    final l$$__typename = $__typename;
    return Object.hashAll([l$status, l$transactionId, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreditPurchase$creditPurchase ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$transactionId = transactionId;
    final lOther$transactionId = other.transactionId;
    if (l$transactionId != lOther$transactionId) {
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

extension UtilityExtension$Mutation$CreditPurchase$creditPurchase
    on Mutation$CreditPurchase$creditPurchase {
  CopyWith$Mutation$CreditPurchase$creditPurchase<
    Mutation$CreditPurchase$creditPurchase
  >
  get copyWith =>
      CopyWith$Mutation$CreditPurchase$creditPurchase(this, (i) => i);
}

abstract class CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> {
  factory CopyWith$Mutation$CreditPurchase$creditPurchase(
    Mutation$CreditPurchase$creditPurchase instance,
    TRes Function(Mutation$CreditPurchase$creditPurchase) then,
  ) = _CopyWithImpl$Mutation$CreditPurchase$creditPurchase;

  factory CopyWith$Mutation$CreditPurchase$creditPurchase.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreditPurchase$creditPurchase;

  TRes call({String? status, String? transactionId, String? $__typename});
}

class _CopyWithImpl$Mutation$CreditPurchase$creditPurchase<TRes>
    implements CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> {
  _CopyWithImpl$Mutation$CreditPurchase$creditPurchase(
    this._instance,
    this._then,
  );

  final Mutation$CreditPurchase$creditPurchase _instance;

  final TRes Function(Mutation$CreditPurchase$creditPurchase) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? status = _undefined,
    Object? transactionId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreditPurchase$creditPurchase(
      status: status == _undefined ? _instance.status : (status as String?),
      transactionId: transactionId == _undefined
          ? _instance.transactionId
          : (transactionId as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreditPurchase$creditPurchase<TRes>
    implements CopyWith$Mutation$CreditPurchase$creditPurchase<TRes> {
  _CopyWithStubImpl$Mutation$CreditPurchase$creditPurchase(this._res);

  final TRes _res;

  call({String? status, String? transactionId, String? $__typename}) => _res;
}
