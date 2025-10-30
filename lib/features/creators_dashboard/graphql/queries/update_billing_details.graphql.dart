import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$Mutation {
  factory Variables$Mutation$Mutation({
    required Input$BillingDetailsInput billingDetails,
    required int paymentMethodId,
  }) => Variables$Mutation$Mutation._({
    'billingDetails': billingDetails,
    'paymentMethodId': paymentMethodId,
  });

  Variables$Mutation$Mutation._(this._$data);

  factory Variables$Mutation$Mutation.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$billingDetails = data['billingDetails'];
    result$data['billingDetails'] = Input$BillingDetailsInput.fromJson(
      l$billingDetails as Map<String, dynamic>,
    );
    final l$paymentMethodId = data['paymentMethodId'];
    result$data['paymentMethodId'] = l$paymentMethodId as int;
    return Variables$Mutation$Mutation._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$BillingDetailsInput get billingDetails =>
      _$data['billingDetails'] as Input$BillingDetailsInput;

  int get paymentMethodId => _$data['paymentMethodId'] as int;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$billingDetails = billingDetails;
    result$data['billingDetails'] = l$billingDetails.toJson();
    final l$paymentMethodId = paymentMethodId;
    result$data['paymentMethodId'] = l$paymentMethodId;
    return result$data;
  }

  CopyWith$Variables$Mutation$Mutation<Variables$Mutation$Mutation>
  get copyWith => CopyWith$Variables$Mutation$Mutation(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$Mutation ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingDetails = billingDetails;
    final lOther$billingDetails = other.billingDetails;
    if (l$billingDetails != lOther$billingDetails) {
      return false;
    }
    final l$paymentMethodId = paymentMethodId;
    final lOther$paymentMethodId = other.paymentMethodId;
    if (l$paymentMethodId != lOther$paymentMethodId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingDetails = billingDetails;
    final l$paymentMethodId = paymentMethodId;
    return Object.hashAll([l$billingDetails, l$paymentMethodId]);
  }
}

abstract class CopyWith$Variables$Mutation$Mutation<TRes> {
  factory CopyWith$Variables$Mutation$Mutation(
    Variables$Mutation$Mutation instance,
    TRes Function(Variables$Mutation$Mutation) then,
  ) = _CopyWithImpl$Variables$Mutation$Mutation;

  factory CopyWith$Variables$Mutation$Mutation.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$Mutation;

  TRes call({Input$BillingDetailsInput? billingDetails, int? paymentMethodId});
}

class _CopyWithImpl$Variables$Mutation$Mutation<TRes>
    implements CopyWith$Variables$Mutation$Mutation<TRes> {
  _CopyWithImpl$Variables$Mutation$Mutation(this._instance, this._then);

  final Variables$Mutation$Mutation _instance;

  final TRes Function(Variables$Mutation$Mutation) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingDetails = _undefined,
    Object? paymentMethodId = _undefined,
  }) => _then(
    Variables$Mutation$Mutation._({
      ..._instance._$data,
      if (billingDetails != _undefined && billingDetails != null)
        'billingDetails': (billingDetails as Input$BillingDetailsInput),
      if (paymentMethodId != _undefined && paymentMethodId != null)
        'paymentMethodId': (paymentMethodId as int),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$Mutation<TRes>
    implements CopyWith$Variables$Mutation$Mutation<TRes> {
  _CopyWithStubImpl$Variables$Mutation$Mutation(this._res);

  final TRes _res;

  call({Input$BillingDetailsInput? billingDetails, int? paymentMethodId}) =>
      _res;
}

class Mutation$Mutation {
  Mutation$Mutation({this.updateBillingDetails, this.$__typename = 'Mutation'});

  factory Mutation$Mutation.fromJson(Map<String, dynamic> json) {
    final l$updateBillingDetails = json['updateBillingDetails'];
    final l$$__typename = json['__typename'];
    return Mutation$Mutation(
      updateBillingDetails: l$updateBillingDetails as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? updateBillingDetails;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateBillingDetails = updateBillingDetails;
    resultData['updateBillingDetails'] = l$updateBillingDetails;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateBillingDetails = updateBillingDetails;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateBillingDetails, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$Mutation || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateBillingDetails = updateBillingDetails;
    final lOther$updateBillingDetails = other.updateBillingDetails;
    if (l$updateBillingDetails != lOther$updateBillingDetails) {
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

extension UtilityExtension$Mutation$Mutation on Mutation$Mutation {
  CopyWith$Mutation$Mutation<Mutation$Mutation> get copyWith =>
      CopyWith$Mutation$Mutation(this, (i) => i);
}

abstract class CopyWith$Mutation$Mutation<TRes> {
  factory CopyWith$Mutation$Mutation(
    Mutation$Mutation instance,
    TRes Function(Mutation$Mutation) then,
  ) = _CopyWithImpl$Mutation$Mutation;

  factory CopyWith$Mutation$Mutation.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Mutation;

  TRes call({String? updateBillingDetails, String? $__typename});
}

class _CopyWithImpl$Mutation$Mutation<TRes>
    implements CopyWith$Mutation$Mutation<TRes> {
  _CopyWithImpl$Mutation$Mutation(this._instance, this._then);

  final Mutation$Mutation _instance;

  final TRes Function(Mutation$Mutation) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateBillingDetails = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$Mutation(
      updateBillingDetails: updateBillingDetails == _undefined
          ? _instance.updateBillingDetails
          : (updateBillingDetails as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$Mutation<TRes>
    implements CopyWith$Mutation$Mutation<TRes> {
  _CopyWithStubImpl$Mutation$Mutation(this._res);

  final TRes _res;

  call({String? updateBillingDetails, String? $__typename}) => _res;
}

const documentNodeMutationMutation = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'Mutation'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'billingDetails')),
          type: NamedTypeNode(
            name: NameNode(value: 'BillingDetailsInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'paymentMethodId')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateBillingDetails'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'billingDetails'),
                value: VariableNode(name: NameNode(value: 'billingDetails')),
              ),
              ArgumentNode(
                name: NameNode(value: 'paymentMethodId'),
                value: VariableNode(name: NameNode(value: 'paymentMethodId')),
              ),
            ],
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Mutation$Mutation _parserFn$Mutation$Mutation(Map<String, dynamic> data) =>
    Mutation$Mutation.fromJson(data);
typedef OnMutationCompleted$Mutation$Mutation =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$Mutation?);

class Options$Mutation$Mutation
    extends graphql.MutationOptions<Mutation$Mutation> {
  Options$Mutation$Mutation({
    String? operationName,
    required Variables$Mutation$Mutation variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Mutation? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Mutation? onCompleted,
    graphql.OnMutationUpdate<Mutation$Mutation>? update,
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
                 data == null ? null : _parserFn$Mutation$Mutation(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationMutation,
         parserFn: _parserFn$Mutation$Mutation,
       );

  final OnMutationCompleted$Mutation$Mutation? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$Mutation
    extends graphql.WatchQueryOptions<Mutation$Mutation> {
  WatchOptions$Mutation$Mutation({
    String? operationName,
    required Variables$Mutation$Mutation variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Mutation? typedOptimisticResult,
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
         document: documentNodeMutationMutation,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$Mutation,
       );
}

extension ClientExtension$Mutation$Mutation on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$Mutation>> mutate$Mutation(
    Options$Mutation$Mutation options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$Mutation> watchMutation$Mutation(
    WatchOptions$Mutation$Mutation options,
  ) => watchMutation(options);
}

class Mutation$Mutation$HookResult {
  Mutation$Mutation$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$Mutation runMutation;

  final graphql.QueryResult<Mutation$Mutation> result;
}

Mutation$Mutation$HookResult useMutation$Mutation([
  WidgetOptions$Mutation$Mutation? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$Mutation(),
  );
  return Mutation$Mutation$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$Mutation> useWatchMutation$Mutation(
  WatchOptions$Mutation$Mutation options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$Mutation
    extends graphql.MutationOptions<Mutation$Mutation> {
  WidgetOptions$Mutation$Mutation({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Mutation? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Mutation? onCompleted,
    graphql.OnMutationUpdate<Mutation$Mutation>? update,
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
                 data == null ? null : _parserFn$Mutation$Mutation(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationMutation,
         parserFn: _parserFn$Mutation$Mutation,
       );

  final OnMutationCompleted$Mutation$Mutation? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$Mutation =
    graphql.MultiSourceResult<Mutation$Mutation> Function(
      Variables$Mutation$Mutation, {
      Object? optimisticResult,
      Mutation$Mutation? typedOptimisticResult,
    });
typedef Builder$Mutation$Mutation =
    widgets.Widget Function(
      RunMutation$Mutation$Mutation,
      graphql.QueryResult<Mutation$Mutation>?,
    );

class Mutation$Mutation$Widget
    extends graphql_flutter.Mutation<Mutation$Mutation> {
  Mutation$Mutation$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$Mutation? options,
    required Builder$Mutation$Mutation builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$Mutation(),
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
