import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Mutation$Mutation {
  Mutation$Mutation({
    required this.markAllNotificationsAsRead,
    this.$__typename = 'Mutation',
  });

  factory Mutation$Mutation.fromJson(Map<String, dynamic> json) {
    final l$markAllNotificationsAsRead = json['markAllNotificationsAsRead'];
    final l$$__typename = json['__typename'];
    return Mutation$Mutation(
      markAllNotificationsAsRead: l$markAllNotificationsAsRead as bool,
      $__typename: l$$__typename as String,
    );
  }

  final bool markAllNotificationsAsRead;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$markAllNotificationsAsRead = markAllNotificationsAsRead;
    resultData['markAllNotificationsAsRead'] = l$markAllNotificationsAsRead;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$markAllNotificationsAsRead = markAllNotificationsAsRead;
    final l$$__typename = $__typename;
    return Object.hashAll([l$markAllNotificationsAsRead, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$Mutation || runtimeType != other.runtimeType) {
      return false;
    }
    final l$markAllNotificationsAsRead = markAllNotificationsAsRead;
    final lOther$markAllNotificationsAsRead = other.markAllNotificationsAsRead;
    if (l$markAllNotificationsAsRead != lOther$markAllNotificationsAsRead) {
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

  TRes call({bool? markAllNotificationsAsRead, String? $__typename});
}

class _CopyWithImpl$Mutation$Mutation<TRes>
    implements CopyWith$Mutation$Mutation<TRes> {
  _CopyWithImpl$Mutation$Mutation(this._instance, this._then);

  final Mutation$Mutation _instance;

  final TRes Function(Mutation$Mutation) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? markAllNotificationsAsRead = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$Mutation(
      markAllNotificationsAsRead:
          markAllNotificationsAsRead == _undefined ||
              markAllNotificationsAsRead == null
          ? _instance.markAllNotificationsAsRead
          : (markAllNotificationsAsRead as bool),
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

  call({bool? markAllNotificationsAsRead, String? $__typename}) => _res;
}

const documentNodeMutationMutation = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'Mutation'),
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'markAllNotificationsAsRead'),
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

class WatchOptions$Mutation$Mutation
    extends graphql.WatchQueryOptions<Mutation$Mutation> {
  WatchOptions$Mutation$Mutation({
    String? operationName,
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
  Future<graphql.QueryResult<Mutation$Mutation>> mutate$Mutation([
    Options$Mutation$Mutation? options,
  ]) async => mutate(options ?? Options$Mutation$Mutation());

  graphql.ObservableQuery<Mutation$Mutation> watchMutation$Mutation([
    WatchOptions$Mutation$Mutation? options,
  ]) => watchMutation(options ?? WatchOptions$Mutation$Mutation());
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
    ({optimisticResult, typedOptimisticResult}) => result.runMutation(
      const {},
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$Mutation> useWatchMutation$Mutation([
  WatchOptions$Mutation$Mutation? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$Mutation(),
);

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
    graphql.MultiSourceResult<Mutation$Mutation> Function({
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
           ({optimisticResult, typedOptimisticResult}) => run(
             const {},
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}
