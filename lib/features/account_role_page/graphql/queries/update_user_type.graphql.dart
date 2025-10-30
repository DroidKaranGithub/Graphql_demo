import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/account_role_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$UpdateUserType {
  factory Variables$Mutation$UpdateUserType({
    required Enum$UserType userType,
  }) => Variables$Mutation$UpdateUserType._({'userType': userType});

  Variables$Mutation$UpdateUserType._(this._$data);

  factory Variables$Mutation$UpdateUserType.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$userType = data['userType'];
    result$data['userType'] = fromJson$Enum$UserType(l$userType as String);
    return Variables$Mutation$UpdateUserType._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$UserType get userType => _$data['userType'] as Enum$UserType;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$userType = userType;
    result$data['userType'] = toJson$Enum$UserType(l$userType);
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateUserType<Variables$Mutation$UpdateUserType>
  get copyWith => CopyWith$Variables$Mutation$UpdateUserType(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateUserType ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userType = userType;
    final lOther$userType = other.userType;
    if (l$userType != lOther$userType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$userType = userType;
    return Object.hashAll([l$userType]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateUserType<TRes> {
  factory CopyWith$Variables$Mutation$UpdateUserType(
    Variables$Mutation$UpdateUserType instance,
    TRes Function(Variables$Mutation$UpdateUserType) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateUserType;

  factory CopyWith$Variables$Mutation$UpdateUserType.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateUserType;

  TRes call({Enum$UserType? userType});
}

class _CopyWithImpl$Variables$Mutation$UpdateUserType<TRes>
    implements CopyWith$Variables$Mutation$UpdateUserType<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateUserType(this._instance, this._then);

  final Variables$Mutation$UpdateUserType _instance;

  final TRes Function(Variables$Mutation$UpdateUserType) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? userType = _undefined}) => _then(
    Variables$Mutation$UpdateUserType._({
      ..._instance._$data,
      if (userType != _undefined && userType != null)
        'userType': (userType as Enum$UserType),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateUserType<TRes>
    implements CopyWith$Variables$Mutation$UpdateUserType<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateUserType(this._res);

  final TRes _res;

  call({Enum$UserType? userType}) => _res;
}

class Mutation$UpdateUserType {
  Mutation$UpdateUserType({this.updateUserType, this.$__typename = 'Mutation'});

  factory Mutation$UpdateUserType.fromJson(Map<String, dynamic> json) {
    final l$updateUserType = json['updateUserType'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateUserType(
      updateUserType: l$updateUserType == null
          ? null
          : Mutation$UpdateUserType$updateUserType.fromJson(
              l$updateUserType as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$UpdateUserType$updateUserType? updateUserType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateUserType = updateUserType;
    resultData['updateUserType'] = l$updateUserType?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateUserType = updateUserType;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateUserType, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateUserType || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateUserType = updateUserType;
    final lOther$updateUserType = other.updateUserType;
    if (l$updateUserType != lOther$updateUserType) {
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

extension UtilityExtension$Mutation$UpdateUserType on Mutation$UpdateUserType {
  CopyWith$Mutation$UpdateUserType<Mutation$UpdateUserType> get copyWith =>
      CopyWith$Mutation$UpdateUserType(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateUserType<TRes> {
  factory CopyWith$Mutation$UpdateUserType(
    Mutation$UpdateUserType instance,
    TRes Function(Mutation$UpdateUserType) then,
  ) = _CopyWithImpl$Mutation$UpdateUserType;

  factory CopyWith$Mutation$UpdateUserType.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateUserType;

  TRes call({
    Mutation$UpdateUserType$updateUserType? updateUserType,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateUserType$updateUserType<TRes> get updateUserType;
}

class _CopyWithImpl$Mutation$UpdateUserType<TRes>
    implements CopyWith$Mutation$UpdateUserType<TRes> {
  _CopyWithImpl$Mutation$UpdateUserType(this._instance, this._then);

  final Mutation$UpdateUserType _instance;

  final TRes Function(Mutation$UpdateUserType) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateUserType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateUserType(
      updateUserType: updateUserType == _undefined
          ? _instance.updateUserType
          : (updateUserType as Mutation$UpdateUserType$updateUserType?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateUserType$updateUserType<TRes> get updateUserType {
    final local$updateUserType = _instance.updateUserType;
    return local$updateUserType == null
        ? CopyWith$Mutation$UpdateUserType$updateUserType.stub(_then(_instance))
        : CopyWith$Mutation$UpdateUserType$updateUserType(
            local$updateUserType,
            (e) => call(updateUserType: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateUserType<TRes>
    implements CopyWith$Mutation$UpdateUserType<TRes> {
  _CopyWithStubImpl$Mutation$UpdateUserType(this._res);

  final TRes _res;

  call({
    Mutation$UpdateUserType$updateUserType? updateUserType,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateUserType$updateUserType<TRes> get updateUserType =>
      CopyWith$Mutation$UpdateUserType$updateUserType.stub(_res);
}

const documentNodeMutationUpdateUserType = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateUserType'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userType')),
          type: NamedTypeNode(
            name: NameNode(value: 'UserType'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateUserType'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'userType'),
                value: VariableNode(name: NameNode(value: 'userType')),
              ),
            ],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'success'),
                ),
                FieldNode(
                  name: NameNode(value: 'message'),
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
Mutation$UpdateUserType _parserFn$Mutation$UpdateUserType(
  Map<String, dynamic> data,
) => Mutation$UpdateUserType.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateUserType =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$UpdateUserType?);

class Options$Mutation$UpdateUserType
    extends graphql.MutationOptions<Mutation$UpdateUserType> {
  Options$Mutation$UpdateUserType({
    String? operationName,
    required Variables$Mutation$UpdateUserType variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserType? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateUserType? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateUserType>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateUserType(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateUserType,
         parserFn: _parserFn$Mutation$UpdateUserType,
       );

  final OnMutationCompleted$Mutation$UpdateUserType? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateUserType
    extends graphql.WatchQueryOptions<Mutation$UpdateUserType> {
  WatchOptions$Mutation$UpdateUserType({
    String? operationName,
    required Variables$Mutation$UpdateUserType variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserType? typedOptimisticResult,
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
         document: documentNodeMutationUpdateUserType,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateUserType,
       );
}

extension ClientExtension$Mutation$UpdateUserType on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateUserType>> mutate$UpdateUserType(
    Options$Mutation$UpdateUserType options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$UpdateUserType> watchMutation$UpdateUserType(
    WatchOptions$Mutation$UpdateUserType options,
  ) => watchMutation(options);
}

class Mutation$UpdateUserType$HookResult {
  Mutation$UpdateUserType$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateUserType runMutation;

  final graphql.QueryResult<Mutation$UpdateUserType> result;
}

Mutation$UpdateUserType$HookResult useMutation$UpdateUserType([
  WidgetOptions$Mutation$UpdateUserType? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateUserType(),
  );
  return Mutation$UpdateUserType$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateUserType>
useWatchMutation$UpdateUserType(WatchOptions$Mutation$UpdateUserType options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateUserType
    extends graphql.MutationOptions<Mutation$UpdateUserType> {
  WidgetOptions$Mutation$UpdateUserType({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserType? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateUserType? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateUserType>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateUserType(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateUserType,
         parserFn: _parserFn$Mutation$UpdateUserType,
       );

  final OnMutationCompleted$Mutation$UpdateUserType? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateUserType =
    graphql.MultiSourceResult<Mutation$UpdateUserType> Function(
      Variables$Mutation$UpdateUserType, {
      Object? optimisticResult,
      Mutation$UpdateUserType? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateUserType =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateUserType,
      graphql.QueryResult<Mutation$UpdateUserType>?,
    );

class Mutation$UpdateUserType$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateUserType> {
  Mutation$UpdateUserType$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateUserType? options,
    required Builder$Mutation$UpdateUserType builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateUserType(),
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

class Mutation$UpdateUserType$updateUserType {
  Mutation$UpdateUserType$updateUserType({
    this.success,
    this.message,
    this.$__typename = 'UpdateUserTypePayload',
  });

  factory Mutation$UpdateUserType$updateUserType.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateUserType$updateUserType(
      success: l$success as bool?,
      message: l$message as String?,
      $__typename: l$$__typename as String,
    );
  }

  final bool? success;

  final String? message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateUserType$updateUserType ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$success = success;
    final lOther$success = other.success;
    if (l$success != lOther$success) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Mutation$UpdateUserType$updateUserType
    on Mutation$UpdateUserType$updateUserType {
  CopyWith$Mutation$UpdateUserType$updateUserType<
    Mutation$UpdateUserType$updateUserType
  >
  get copyWith =>
      CopyWith$Mutation$UpdateUserType$updateUserType(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateUserType$updateUserType<TRes> {
  factory CopyWith$Mutation$UpdateUserType$updateUserType(
    Mutation$UpdateUserType$updateUserType instance,
    TRes Function(Mutation$UpdateUserType$updateUserType) then,
  ) = _CopyWithImpl$Mutation$UpdateUserType$updateUserType;

  factory CopyWith$Mutation$UpdateUserType$updateUserType.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateUserType$updateUserType;

  TRes call({bool? success, String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateUserType$updateUserType<TRes>
    implements CopyWith$Mutation$UpdateUserType$updateUserType<TRes> {
  _CopyWithImpl$Mutation$UpdateUserType$updateUserType(
    this._instance,
    this._then,
  );

  final Mutation$UpdateUserType$updateUserType _instance;

  final TRes Function(Mutation$UpdateUserType$updateUserType) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateUserType$updateUserType(
      success: success == _undefined ? _instance.success : (success as bool?),
      message: message == _undefined ? _instance.message : (message as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UpdateUserType$updateUserType<TRes>
    implements CopyWith$Mutation$UpdateUserType$updateUserType<TRes> {
  _CopyWithStubImpl$Mutation$UpdateUserType$updateUserType(this._res);

  final TRes _res;

  call({bool? success, String? message, String? $__typename}) => _res;
}
