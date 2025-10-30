import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/topics_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$UpdateUserInterests {
  factory Variables$Mutation$UpdateUserInterests({
    required Input$UpdateUserInterestsInput input,
  }) => Variables$Mutation$UpdateUserInterests._({'input': input});

  Variables$Mutation$UpdateUserInterests._(this._$data);

  factory Variables$Mutation$UpdateUserInterests.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$UpdateUserInterestsInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$UpdateUserInterests._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateUserInterestsInput get input =>
      _$data['input'] as Input$UpdateUserInterestsInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateUserInterests<
    Variables$Mutation$UpdateUserInterests
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateUserInterests(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateUserInterests ||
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

abstract class CopyWith$Variables$Mutation$UpdateUserInterests<TRes> {
  factory CopyWith$Variables$Mutation$UpdateUserInterests(
    Variables$Mutation$UpdateUserInterests instance,
    TRes Function(Variables$Mutation$UpdateUserInterests) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateUserInterests;

  factory CopyWith$Variables$Mutation$UpdateUserInterests.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateUserInterests;

  TRes call({Input$UpdateUserInterestsInput? input});
}

class _CopyWithImpl$Variables$Mutation$UpdateUserInterests<TRes>
    implements CopyWith$Variables$Mutation$UpdateUserInterests<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateUserInterests(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateUserInterests _instance;

  final TRes Function(Variables$Mutation$UpdateUserInterests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UpdateUserInterests._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$UpdateUserInterestsInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateUserInterests<TRes>
    implements CopyWith$Variables$Mutation$UpdateUserInterests<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateUserInterests(this._res);

  final TRes _res;

  call({Input$UpdateUserInterestsInput? input}) => _res;
}

class Mutation$UpdateUserInterests {
  Mutation$UpdateUserInterests({
    required this.updateUserInterests,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateUserInterests.fromJson(Map<String, dynamic> json) {
    final l$updateUserInterests = json['updateUserInterests'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateUserInterests(
      updateUserInterests:
          Mutation$UpdateUserInterests$updateUserInterests.fromJson(
            l$updateUserInterests as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$UpdateUserInterests$updateUserInterests updateUserInterests;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateUserInterests = updateUserInterests;
    resultData['updateUserInterests'] = l$updateUserInterests.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateUserInterests = updateUserInterests;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateUserInterests, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateUserInterests ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateUserInterests = updateUserInterests;
    final lOther$updateUserInterests = other.updateUserInterests;
    if (l$updateUserInterests != lOther$updateUserInterests) {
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

extension UtilityExtension$Mutation$UpdateUserInterests
    on Mutation$UpdateUserInterests {
  CopyWith$Mutation$UpdateUserInterests<Mutation$UpdateUserInterests>
  get copyWith => CopyWith$Mutation$UpdateUserInterests(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateUserInterests<TRes> {
  factory CopyWith$Mutation$UpdateUserInterests(
    Mutation$UpdateUserInterests instance,
    TRes Function(Mutation$UpdateUserInterests) then,
  ) = _CopyWithImpl$Mutation$UpdateUserInterests;

  factory CopyWith$Mutation$UpdateUserInterests.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateUserInterests;

  TRes call({
    Mutation$UpdateUserInterests$updateUserInterests? updateUserInterests,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes>
  get updateUserInterests;
}

class _CopyWithImpl$Mutation$UpdateUserInterests<TRes>
    implements CopyWith$Mutation$UpdateUserInterests<TRes> {
  _CopyWithImpl$Mutation$UpdateUserInterests(this._instance, this._then);

  final Mutation$UpdateUserInterests _instance;

  final TRes Function(Mutation$UpdateUserInterests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateUserInterests = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateUserInterests(
      updateUserInterests:
          updateUserInterests == _undefined || updateUserInterests == null
          ? _instance.updateUserInterests
          : (updateUserInterests
                as Mutation$UpdateUserInterests$updateUserInterests),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes>
  get updateUserInterests {
    final local$updateUserInterests = _instance.updateUserInterests;
    return CopyWith$Mutation$UpdateUserInterests$updateUserInterests(
      local$updateUserInterests,
      (e) => call(updateUserInterests: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateUserInterests<TRes>
    implements CopyWith$Mutation$UpdateUserInterests<TRes> {
  _CopyWithStubImpl$Mutation$UpdateUserInterests(this._res);

  final TRes _res;

  call({
    Mutation$UpdateUserInterests$updateUserInterests? updateUserInterests,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes>
  get updateUserInterests =>
      CopyWith$Mutation$UpdateUserInterests$updateUserInterests.stub(_res);
}

const documentNodeMutationUpdateUserInterests = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateUserInterests'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateUserInterestsInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateUserInterests'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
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
                  name: NameNode(value: 'user'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'fullName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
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
Mutation$UpdateUserInterests _parserFn$Mutation$UpdateUserInterests(
  Map<String, dynamic> data,
) => Mutation$UpdateUserInterests.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateUserInterests =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateUserInterests?,
    );

class Options$Mutation$UpdateUserInterests
    extends graphql.MutationOptions<Mutation$UpdateUserInterests> {
  Options$Mutation$UpdateUserInterests({
    required Variables$Mutation$UpdateUserInterests variables, String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserInterests? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateUserInterests? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateUserInterests>? update,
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
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateUserInterests(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateUserInterests,
         parserFn: _parserFn$Mutation$UpdateUserInterests,
       );

  final OnMutationCompleted$Mutation$UpdateUserInterests? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateUserInterests
    extends graphql.WatchQueryOptions<Mutation$UpdateUserInterests> {
  WatchOptions$Mutation$UpdateUserInterests({
    required Variables$Mutation$UpdateUserInterests variables, String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserInterests? typedOptimisticResult,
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
         document: documentNodeMutationUpdateUserInterests,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateUserInterests,
       );
}

extension ClientExtension$Mutation$UpdateUserInterests
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateUserInterests>>
  mutate$UpdateUserInterests(
    Options$Mutation$UpdateUserInterests options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$UpdateUserInterests>
  watchMutation$UpdateUserInterests(
    WatchOptions$Mutation$UpdateUserInterests options,
  ) => watchMutation(options);
}

class Mutation$UpdateUserInterests$HookResult {
  Mutation$UpdateUserInterests$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateUserInterests runMutation;

  final graphql.QueryResult<Mutation$UpdateUserInterests> result;
}

Mutation$UpdateUserInterests$HookResult useMutation$UpdateUserInterests([
  WidgetOptions$Mutation$UpdateUserInterests? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateUserInterests(),
  );
  return Mutation$UpdateUserInterests$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateUserInterests>
useWatchMutation$UpdateUserInterests(
  WatchOptions$Mutation$UpdateUserInterests options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateUserInterests
    extends graphql.MutationOptions<Mutation$UpdateUserInterests> {
  WidgetOptions$Mutation$UpdateUserInterests({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateUserInterests? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateUserInterests? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateUserInterests>? update,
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
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateUserInterests(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateUserInterests,
         parserFn: _parserFn$Mutation$UpdateUserInterests,
       );

  final OnMutationCompleted$Mutation$UpdateUserInterests? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateUserInterests =
    graphql.MultiSourceResult<Mutation$UpdateUserInterests> Function(
      Variables$Mutation$UpdateUserInterests, {
      Object? optimisticResult,
      Mutation$UpdateUserInterests? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateUserInterests =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateUserInterests,
      graphql.QueryResult<Mutation$UpdateUserInterests>?,
    );

class Mutation$UpdateUserInterests$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateUserInterests> {
  Mutation$UpdateUserInterests$Widget({
    required Builder$Mutation$UpdateUserInterests builder, widgets.Key? key,
    WidgetOptions$Mutation$UpdateUserInterests? options,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateUserInterests(),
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

class Mutation$UpdateUserInterests$updateUserInterests {
  Mutation$UpdateUserInterests$updateUserInterests({
    required this.success,
    this.message,
    this.user,
    this.$__typename = 'UpdateUserInterestsPayload',
  });

  factory Mutation$UpdateUserInterests$updateUserInterests.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateUserInterests$updateUserInterests(
      success: l$success as bool,
      message: l$message as String?,
      user: l$user == null
          ? null
          : Mutation$UpdateUserInterests$updateUserInterests$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String? message;

  final Mutation$UpdateUserInterests$updateUserInterests$user? user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$user = user;
    resultData['user'] = l$user?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$user, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateUserInterests$updateUserInterests ||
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
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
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

extension UtilityExtension$Mutation$UpdateUserInterests$updateUserInterests
    on Mutation$UpdateUserInterests$updateUserInterests {
  CopyWith$Mutation$UpdateUserInterests$updateUserInterests<
    Mutation$UpdateUserInterests$updateUserInterests
  >
  get copyWith =>
      CopyWith$Mutation$UpdateUserInterests$updateUserInterests(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes> {
  factory CopyWith$Mutation$UpdateUserInterests$updateUserInterests(
    Mutation$UpdateUserInterests$updateUserInterests instance,
    TRes Function(Mutation$UpdateUserInterests$updateUserInterests) then,
  ) = _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests;

  factory CopyWith$Mutation$UpdateUserInterests$updateUserInterests.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests;

  TRes call({
    bool? success,
    String? message,
    Mutation$UpdateUserInterests$updateUserInterests$user? user,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<TRes> get user;
}

class _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests<TRes>
    implements CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes> {
  _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests(
    this._instance,
    this._then,
  );

  final Mutation$UpdateUserInterests$updateUserInterests _instance;

  final TRes Function(Mutation$UpdateUserInterests$updateUserInterests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateUserInterests$updateUserInterests(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined ? _instance.message : (message as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$UpdateUserInterests$updateUserInterests$user?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<TRes>
  get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user(
            local$user,
            (e) => call(user: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests<TRes>
    implements CopyWith$Mutation$UpdateUserInterests$updateUserInterests<TRes> {
  _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    Mutation$UpdateUserInterests$updateUserInterests$user? user,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<TRes>
  get user =>
      CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user.stub(_res);
}

class Mutation$UpdateUserInterests$updateUserInterests$user {
  Mutation$UpdateUserInterests$updateUserInterests$user({
    required this.id,
    required this.fullName,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Mutation$UpdateUserInterests$updateUserInterests$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$fullName = json['fullName'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateUserInterests$updateUserInterests$user(
      id: l$id as String,
      fullName: l$fullName as String,
      firstName: l$firstName as String,
      lastName: l$lastName as String,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String fullName;

  final String firstName;

  final String lastName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$fullName = fullName;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$fullName,
      l$firstName,
      l$lastName,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateUserInterests$updateUserInterests$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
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

extension UtilityExtension$Mutation$UpdateUserInterests$updateUserInterests$user
    on Mutation$UpdateUserInterests$updateUserInterests$user {
  CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<
    Mutation$UpdateUserInterests$updateUserInterests$user
  >
  get copyWith =>
      CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<
  TRes
> {
  factory CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user(
    Mutation$UpdateUserInterests$updateUserInterests$user instance,
    TRes Function(Mutation$UpdateUserInterests$updateUserInterests$user) then,
  ) = _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests$user;

  factory CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests$user;

  TRes call({
    String? id,
    String? fullName,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests$user<TRes>
    implements
        CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<TRes> {
  _CopyWithImpl$Mutation$UpdateUserInterests$updateUserInterests$user(
    this._instance,
    this._then,
  );

  final Mutation$UpdateUserInterests$updateUserInterests$user _instance;

  final TRes Function(Mutation$UpdateUserInterests$updateUserInterests$user)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? fullName = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateUserInterests$updateUserInterests$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      fullName: fullName == _undefined || fullName == null
          ? _instance.fullName
          : (fullName as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests$user<
  TRes
>
    implements
        CopyWith$Mutation$UpdateUserInterests$updateUserInterests$user<TRes> {
  _CopyWithStubImpl$Mutation$UpdateUserInterests$updateUserInterests$user(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? fullName,
    String? firstName,
    String? lastName,
    String? $__typename,
  }) => _res;
}
