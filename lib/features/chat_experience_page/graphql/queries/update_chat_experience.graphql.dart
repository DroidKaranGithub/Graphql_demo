import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/chat_experience_page/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$UpdateChatExperience {
  factory Variables$Mutation$UpdateChatExperience({
    required Input$UpdateChatExperienceInput input,
  }) => Variables$Mutation$UpdateChatExperience._({'input': input});

  Variables$Mutation$UpdateChatExperience._(this._$data);

  factory Variables$Mutation$UpdateChatExperience.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$UpdateChatExperienceInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$UpdateChatExperience._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateChatExperienceInput get input =>
      _$data['input'] as Input$UpdateChatExperienceInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateChatExperience<
    Variables$Mutation$UpdateChatExperience
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateChatExperience(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateChatExperience ||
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

abstract class CopyWith$Variables$Mutation$UpdateChatExperience<TRes> {
  factory CopyWith$Variables$Mutation$UpdateChatExperience(
    Variables$Mutation$UpdateChatExperience instance,
    TRes Function(Variables$Mutation$UpdateChatExperience) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateChatExperience;

  factory CopyWith$Variables$Mutation$UpdateChatExperience.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateChatExperience;

  TRes call({Input$UpdateChatExperienceInput? input});
}

class _CopyWithImpl$Variables$Mutation$UpdateChatExperience<TRes>
    implements CopyWith$Variables$Mutation$UpdateChatExperience<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateChatExperience(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateChatExperience _instance;

  final TRes Function(Variables$Mutation$UpdateChatExperience) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UpdateChatExperience._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$UpdateChatExperienceInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateChatExperience<TRes>
    implements CopyWith$Variables$Mutation$UpdateChatExperience<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateChatExperience(this._res);

  final TRes _res;

  call({Input$UpdateChatExperienceInput? input}) => _res;
}

class Mutation$UpdateChatExperience {
  Mutation$UpdateChatExperience({
    required this.updateChatExperience,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateChatExperience.fromJson(Map<String, dynamic> json) {
    final l$updateChatExperience = json['updateChatExperience'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateChatExperience(
      updateChatExperience:
          Mutation$UpdateChatExperience$updateChatExperience.fromJson(
            l$updateChatExperience as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$UpdateChatExperience$updateChatExperience updateChatExperience;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateChatExperience = updateChatExperience;
    resultData['updateChatExperience'] = l$updateChatExperience.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateChatExperience = updateChatExperience;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateChatExperience, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateChatExperience ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateChatExperience = updateChatExperience;
    final lOther$updateChatExperience = other.updateChatExperience;
    if (l$updateChatExperience != lOther$updateChatExperience) {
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

extension UtilityExtension$Mutation$UpdateChatExperience
    on Mutation$UpdateChatExperience {
  CopyWith$Mutation$UpdateChatExperience<Mutation$UpdateChatExperience>
  get copyWith => CopyWith$Mutation$UpdateChatExperience(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateChatExperience<TRes> {
  factory CopyWith$Mutation$UpdateChatExperience(
    Mutation$UpdateChatExperience instance,
    TRes Function(Mutation$UpdateChatExperience) then,
  ) = _CopyWithImpl$Mutation$UpdateChatExperience;

  factory CopyWith$Mutation$UpdateChatExperience.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateChatExperience;

  TRes call({
    Mutation$UpdateChatExperience$updateChatExperience? updateChatExperience,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateChatExperience$updateChatExperience<TRes>
  get updateChatExperience;
}

class _CopyWithImpl$Mutation$UpdateChatExperience<TRes>
    implements CopyWith$Mutation$UpdateChatExperience<TRes> {
  _CopyWithImpl$Mutation$UpdateChatExperience(this._instance, this._then);

  final Mutation$UpdateChatExperience _instance;

  final TRes Function(Mutation$UpdateChatExperience) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateChatExperience = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateChatExperience(
      updateChatExperience:
          updateChatExperience == _undefined || updateChatExperience == null
          ? _instance.updateChatExperience
          : (updateChatExperience
                as Mutation$UpdateChatExperience$updateChatExperience),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateChatExperience$updateChatExperience<TRes>
  get updateChatExperience {
    final local$updateChatExperience = _instance.updateChatExperience;
    return CopyWith$Mutation$UpdateChatExperience$updateChatExperience(
      local$updateChatExperience,
      (e) => call(updateChatExperience: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateChatExperience<TRes>
    implements CopyWith$Mutation$UpdateChatExperience<TRes> {
  _CopyWithStubImpl$Mutation$UpdateChatExperience(this._res);

  final TRes _res;

  call({
    Mutation$UpdateChatExperience$updateChatExperience? updateChatExperience,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateChatExperience$updateChatExperience<TRes>
  get updateChatExperience =>
      CopyWith$Mutation$UpdateChatExperience$updateChatExperience.stub(_res);
}

const documentNodeMutationUpdateChatExperience = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateChatExperience'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateChatExperienceInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateChatExperience'),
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
                  name: NameNode(value: 'chatExperience'),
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
Mutation$UpdateChatExperience _parserFn$Mutation$UpdateChatExperience(
  Map<String, dynamic> data,
) => Mutation$UpdateChatExperience.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateChatExperience =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateChatExperience?,
    );

class Options$Mutation$UpdateChatExperience
    extends graphql.MutationOptions<Mutation$UpdateChatExperience> {
  Options$Mutation$UpdateChatExperience({
    String? operationName,
    required Variables$Mutation$UpdateChatExperience variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateChatExperience? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateChatExperience? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateChatExperience>? update,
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
                     : _parserFn$Mutation$UpdateChatExperience(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateChatExperience,
         parserFn: _parserFn$Mutation$UpdateChatExperience,
       );

  final OnMutationCompleted$Mutation$UpdateChatExperience?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateChatExperience
    extends graphql.WatchQueryOptions<Mutation$UpdateChatExperience> {
  WatchOptions$Mutation$UpdateChatExperience({
    String? operationName,
    required Variables$Mutation$UpdateChatExperience variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateChatExperience? typedOptimisticResult,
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
         document: documentNodeMutationUpdateChatExperience,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateChatExperience,
       );
}

extension ClientExtension$Mutation$UpdateChatExperience
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateChatExperience>>
  mutate$UpdateChatExperience(
    Options$Mutation$UpdateChatExperience options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$UpdateChatExperience>
  watchMutation$UpdateChatExperience(
    WatchOptions$Mutation$UpdateChatExperience options,
  ) => watchMutation(options);
}

class Mutation$UpdateChatExperience$HookResult {
  Mutation$UpdateChatExperience$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateChatExperience runMutation;

  final graphql.QueryResult<Mutation$UpdateChatExperience> result;
}

Mutation$UpdateChatExperience$HookResult useMutation$UpdateChatExperience([
  WidgetOptions$Mutation$UpdateChatExperience? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateChatExperience(),
  );
  return Mutation$UpdateChatExperience$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateChatExperience>
useWatchMutation$UpdateChatExperience(
  WatchOptions$Mutation$UpdateChatExperience options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateChatExperience
    extends graphql.MutationOptions<Mutation$UpdateChatExperience> {
  WidgetOptions$Mutation$UpdateChatExperience({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateChatExperience? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateChatExperience? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateChatExperience>? update,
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
                     : _parserFn$Mutation$UpdateChatExperience(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateChatExperience,
         parserFn: _parserFn$Mutation$UpdateChatExperience,
       );

  final OnMutationCompleted$Mutation$UpdateChatExperience?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateChatExperience =
    graphql.MultiSourceResult<Mutation$UpdateChatExperience> Function(
      Variables$Mutation$UpdateChatExperience, {
      Object? optimisticResult,
      Mutation$UpdateChatExperience? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateChatExperience =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateChatExperience,
      graphql.QueryResult<Mutation$UpdateChatExperience>?,
    );

class Mutation$UpdateChatExperience$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateChatExperience> {
  Mutation$UpdateChatExperience$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateChatExperience? options,
    required Builder$Mutation$UpdateChatExperience builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateChatExperience(),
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

class Mutation$UpdateChatExperience$updateChatExperience {
  Mutation$UpdateChatExperience$updateChatExperience({
    required this.success,
    this.message,
    required this.chatExperience,
    this.$__typename = 'UpdateChatExperiencePayload',
  });

  factory Mutation$UpdateChatExperience$updateChatExperience.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$chatExperience = json['chatExperience'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateChatExperience$updateChatExperience(
      success: l$success as bool,
      message: l$message as String?,
      chatExperience: fromJson$Enum$ChatExperience(
        l$chatExperience as String,
      ),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String? message;

  final Enum$ChatExperience chatExperience;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$chatExperience = chatExperience;
    resultData['chatExperience'] = toJson$Enum$ChatExperience(
      l$chatExperience,
    );
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$chatExperience = chatExperience;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$chatExperience,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateChatExperience$updateChatExperience ||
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
    final l$chatExperience = chatExperience;
    final lOther$chatExperience = other.chatExperience;
    if (l$chatExperience != lOther$chatExperience) {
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

extension UtilityExtension$Mutation$UpdateChatExperience$updateChatExperience
    on Mutation$UpdateChatExperience$updateChatExperience {
  CopyWith$Mutation$UpdateChatExperience$updateChatExperience<
    Mutation$UpdateChatExperience$updateChatExperience
  >
  get copyWith => CopyWith$Mutation$UpdateChatExperience$updateChatExperience(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$UpdateChatExperience$updateChatExperience<
  TRes
> {
  factory CopyWith$Mutation$UpdateChatExperience$updateChatExperience(
    Mutation$UpdateChatExperience$updateChatExperience instance,
    TRes Function(Mutation$UpdateChatExperience$updateChatExperience) then,
  ) = _CopyWithImpl$Mutation$UpdateChatExperience$updateChatExperience;

  factory CopyWith$Mutation$UpdateChatExperience$updateChatExperience.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateChatExperience$updateChatExperience;

  TRes call({
    bool? success,
    String? message,
    Enum$ChatExperience? chatExperience,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$UpdateChatExperience$updateChatExperience<TRes>
    implements
        CopyWith$Mutation$UpdateChatExperience$updateChatExperience<TRes> {
  _CopyWithImpl$Mutation$UpdateChatExperience$updateChatExperience(
    this._instance,
    this._then,
  );

  final Mutation$UpdateChatExperience$updateChatExperience _instance;

  final TRes Function(Mutation$UpdateChatExperience$updateChatExperience) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? chatExperience = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateChatExperience$updateChatExperience(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined ? _instance.message : (message as String?),
      chatExperience: chatExperience == _undefined || chatExperience == null
          ? _instance.chatExperience
          : (chatExperience as Enum$ChatExperience),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UpdateChatExperience$updateChatExperience<TRes>
    implements
        CopyWith$Mutation$UpdateChatExperience$updateChatExperience<TRes> {
  _CopyWithStubImpl$Mutation$UpdateChatExperience$updateChatExperience(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    Enum$ChatExperience? chatExperience,
    String? $__typename,
  }) => _res;
}
