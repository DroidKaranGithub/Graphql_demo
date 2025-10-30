import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$StepThreeUploadPersonalityQuestionnaire {
  factory Variables$Mutation$StepThreeUploadPersonalityQuestionnaire({
    required Input$StepThreeInput input,
  }) => Variables$Mutation$StepThreeUploadPersonalityQuestionnaire._({
    'input': input,
  });

  Variables$Mutation$StepThreeUploadPersonalityQuestionnaire._(this._$data);

  factory Variables$Mutation$StepThreeUploadPersonalityQuestionnaire.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$StepThreeInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$StepThreeUploadPersonalityQuestionnaire._(
      result$data,
    );
  }

  Map<String, dynamic> _$data;

  Input$StepThreeInput get input => _$data['input'] as Input$StepThreeInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
    Variables$Mutation$StepThreeUploadPersonalityQuestionnaire
  >
  get copyWith =>
      CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepThreeUploadPersonalityQuestionnaire ||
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

abstract class CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
  TRes
> {
  factory CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire(
    Variables$Mutation$StepThreeUploadPersonalityQuestionnaire instance,
    TRes Function(Variables$Mutation$StepThreeUploadPersonalityQuestionnaire)
    then,
  ) = _CopyWithImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire;

  factory CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire;

  TRes call({Input$StepThreeInput? input});
}

class _CopyWithImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
  TRes
>
    implements
        CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
          TRes
        > {
  _CopyWithImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepThreeUploadPersonalityQuestionnaire _instance;

  final TRes Function(
    Variables$Mutation$StepThreeUploadPersonalityQuestionnaire,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$StepThreeUploadPersonalityQuestionnaire._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$StepThreeInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
  TRes
>
    implements
        CopyWith$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire<
          TRes
        > {
  _CopyWithStubImpl$Variables$Mutation$StepThreeUploadPersonalityQuestionnaire(
    this._res,
  );

  final TRes _res;

  call({Input$StepThreeInput? input}) => _res;
}

class Mutation$StepThreeUploadPersonalityQuestionnaire {
  Mutation$StepThreeUploadPersonalityQuestionnaire({
    required this.stepThreeUploadPersonalityQuestionnaire,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepThreeUploadPersonalityQuestionnaire.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$stepThreeUploadPersonalityQuestionnaire =
        json['stepThreeUploadPersonalityQuestionnaire'];
    final l$$__typename = json['__typename'];
    return Mutation$StepThreeUploadPersonalityQuestionnaire(
      stepThreeUploadPersonalityQuestionnaire:
          Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire.fromJson(
            l$stepThreeUploadPersonalityQuestionnaire as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire
  stepThreeUploadPersonalityQuestionnaire;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepThreeUploadPersonalityQuestionnaire =
        stepThreeUploadPersonalityQuestionnaire;
    resultData['stepThreeUploadPersonalityQuestionnaire'] =
        l$stepThreeUploadPersonalityQuestionnaire.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepThreeUploadPersonalityQuestionnaire =
        stepThreeUploadPersonalityQuestionnaire;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$stepThreeUploadPersonalityQuestionnaire,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepThreeUploadPersonalityQuestionnaire ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepThreeUploadPersonalityQuestionnaire =
        stepThreeUploadPersonalityQuestionnaire;
    final lOther$stepThreeUploadPersonalityQuestionnaire =
        other.stepThreeUploadPersonalityQuestionnaire;
    if (l$stepThreeUploadPersonalityQuestionnaire !=
        lOther$stepThreeUploadPersonalityQuestionnaire) {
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

extension UtilityExtension$Mutation$StepThreeUploadPersonalityQuestionnaire
    on Mutation$StepThreeUploadPersonalityQuestionnaire {
  CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire<
    Mutation$StepThreeUploadPersonalityQuestionnaire
  >
  get copyWith =>
      CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire(this, (i) => i);
}

abstract class CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire<TRes> {
  factory CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire(
    Mutation$StepThreeUploadPersonalityQuestionnaire instance,
    TRes Function(Mutation$StepThreeUploadPersonalityQuestionnaire) then,
  ) = _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire;

  factory CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire;

  TRes call({
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire?
    stepThreeUploadPersonalityQuestionnaire,
    String? $__typename,
  });
  CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
    TRes
  >
  get stepThreeUploadPersonalityQuestionnaire;
}

class _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire<TRes>
    implements CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire<TRes> {
  _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire(
    this._instance,
    this._then,
  );

  final Mutation$StepThreeUploadPersonalityQuestionnaire _instance;

  final TRes Function(Mutation$StepThreeUploadPersonalityQuestionnaire) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepThreeUploadPersonalityQuestionnaire = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepThreeUploadPersonalityQuestionnaire(
      stepThreeUploadPersonalityQuestionnaire:
          stepThreeUploadPersonalityQuestionnaire == _undefined ||
              stepThreeUploadPersonalityQuestionnaire == null
          ? _instance.stepThreeUploadPersonalityQuestionnaire
          : (stepThreeUploadPersonalityQuestionnaire
                as Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
    TRes
  >
  get stepThreeUploadPersonalityQuestionnaire {
    final local$stepThreeUploadPersonalityQuestionnaire =
        _instance.stepThreeUploadPersonalityQuestionnaire;
    return CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
      local$stepThreeUploadPersonalityQuestionnaire,
      (e) => call(stepThreeUploadPersonalityQuestionnaire: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire<TRes>
    implements CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire<TRes> {
  _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire(this._res);

  final TRes _res;

  call({
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire?
    stepThreeUploadPersonalityQuestionnaire,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
    TRes
  >
  get stepThreeUploadPersonalityQuestionnaire =>
      CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire.stub(
        _res,
      );
}

const documentNodeMutationStepThreeUploadPersonalityQuestionnaire =
    DocumentNode(
      definitions: [
        OperationDefinitionNode(
          type: OperationType.mutation,
          name: NameNode(value: 'StepThreeUploadPersonalityQuestionnaire'),
          variableDefinitions: [
            VariableDefinitionNode(
              variable: VariableNode(name: NameNode(value: 'input')),
              type: NamedTypeNode(
                name: NameNode(value: 'StepThreeInput'),
                isNonNull: true,
              ),
              defaultValue: DefaultValueNode(value: null),
            ),
          ],
          selectionSet: SelectionSetNode(
            selections: [
              FieldNode(
                name: NameNode(
                  value: 'stepThreeUploadPersonalityQuestionnaire',
                ),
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
                      name: NameNode(value: 'statusCode'),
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
Mutation$StepThreeUploadPersonalityQuestionnaire
_parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire(
  Map<String, dynamic> data,
) => Mutation$StepThreeUploadPersonalityQuestionnaire.fromJson(data);
typedef OnMutationCompleted$Mutation$StepThreeUploadPersonalityQuestionnaire =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepThreeUploadPersonalityQuestionnaire?,
    );

class Options$Mutation$StepThreeUploadPersonalityQuestionnaire
    extends
        graphql.MutationOptions<
          Mutation$StepThreeUploadPersonalityQuestionnaire
        > {
  Options$Mutation$StepThreeUploadPersonalityQuestionnaire({
    String? operationName,
    required Variables$Mutation$StepThreeUploadPersonalityQuestionnaire
    variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepThreeUploadPersonalityQuestionnaire? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepThreeUploadPersonalityQuestionnaire?
    onCompleted,
    graphql.OnMutationUpdate<Mutation$StepThreeUploadPersonalityQuestionnaire>?
    update,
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
                     : _parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepThreeUploadPersonalityQuestionnaire,
         parserFn: _parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire,
       );

  final OnMutationCompleted$Mutation$StepThreeUploadPersonalityQuestionnaire?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepThreeUploadPersonalityQuestionnaire
    extends
        graphql.WatchQueryOptions<
          Mutation$StepThreeUploadPersonalityQuestionnaire
        > {
  WatchOptions$Mutation$StepThreeUploadPersonalityQuestionnaire({
    String? operationName,
    required Variables$Mutation$StepThreeUploadPersonalityQuestionnaire
    variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepThreeUploadPersonalityQuestionnaire? typedOptimisticResult,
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
         document: documentNodeMutationStepThreeUploadPersonalityQuestionnaire,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire,
       );
}

extension ClientExtension$Mutation$StepThreeUploadPersonalityQuestionnaire
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepThreeUploadPersonalityQuestionnaire>>
  mutate$StepThreeUploadPersonalityQuestionnaire(
    Options$Mutation$StepThreeUploadPersonalityQuestionnaire options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$StepThreeUploadPersonalityQuestionnaire>
  watchMutation$StepThreeUploadPersonalityQuestionnaire(
    WatchOptions$Mutation$StepThreeUploadPersonalityQuestionnaire options,
  ) => watchMutation(options);
}

class Mutation$StepThreeUploadPersonalityQuestionnaire$HookResult {
  Mutation$StepThreeUploadPersonalityQuestionnaire$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$StepThreeUploadPersonalityQuestionnaire
  runMutation;

  final graphql.QueryResult<Mutation$StepThreeUploadPersonalityQuestionnaire>
  result;
}

Mutation$StepThreeUploadPersonalityQuestionnaire$HookResult
useMutation$StepThreeUploadPersonalityQuestionnaire([
  WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire(),
  );
  return Mutation$StepThreeUploadPersonalityQuestionnaire$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepThreeUploadPersonalityQuestionnaire>
useWatchMutation$StepThreeUploadPersonalityQuestionnaire(
  WatchOptions$Mutation$StepThreeUploadPersonalityQuestionnaire options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire
    extends
        graphql.MutationOptions<
          Mutation$StepThreeUploadPersonalityQuestionnaire
        > {
  WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepThreeUploadPersonalityQuestionnaire? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepThreeUploadPersonalityQuestionnaire?
    onCompleted,
    graphql.OnMutationUpdate<Mutation$StepThreeUploadPersonalityQuestionnaire>?
    update,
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
                     : _parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepThreeUploadPersonalityQuestionnaire,
         parserFn: _parserFn$Mutation$StepThreeUploadPersonalityQuestionnaire,
       );

  final OnMutationCompleted$Mutation$StepThreeUploadPersonalityQuestionnaire?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepThreeUploadPersonalityQuestionnaire =
    graphql.MultiSourceResult<Mutation$StepThreeUploadPersonalityQuestionnaire>
    Function(
      Variables$Mutation$StepThreeUploadPersonalityQuestionnaire, {
      Object? optimisticResult,
      Mutation$StepThreeUploadPersonalityQuestionnaire? typedOptimisticResult,
    });
typedef Builder$Mutation$StepThreeUploadPersonalityQuestionnaire =
    widgets.Widget Function(
      RunMutation$Mutation$StepThreeUploadPersonalityQuestionnaire,
      graphql.QueryResult<Mutation$StepThreeUploadPersonalityQuestionnaire>?,
    );

class Mutation$StepThreeUploadPersonalityQuestionnaire$Widget
    extends
        graphql_flutter.Mutation<
          Mutation$StepThreeUploadPersonalityQuestionnaire
        > {
  Mutation$StepThreeUploadPersonalityQuestionnaire$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire? options,
    required Builder$Mutation$StepThreeUploadPersonalityQuestionnaire builder,
  }) : super(
         key: key,
         options:
             options ??
             WidgetOptions$Mutation$StepThreeUploadPersonalityQuestionnaire(),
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

class Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire {
  Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire({
    required this.success,
    required this.message,
    required this.statusCode,
    this.$__typename = 'StepThreeUploadPersonalityQuestionnaireResponse',
  });

  factory Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$statusCode = json['statusCode'];
    final l$$__typename = json['__typename'];
    return Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
      success: l$success as bool,
      message: l$message as String,
      statusCode: l$statusCode as int,
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String message;

  final int statusCode;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$statusCode = statusCode;
    resultData['statusCode'] = l$statusCode;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$statusCode = statusCode;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$statusCode, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire ||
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
    final l$statusCode = statusCode;
    final lOther$statusCode = other.statusCode;
    if (l$statusCode != lOther$statusCode) {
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

extension UtilityExtension$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire
    on
        Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire {
  CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire
  >
  get copyWith =>
      CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
  TRes
> {
  factory CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire
    instance,
    TRes Function(
      Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire,
    )
    then,
  ) = _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire;

  factory CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire;

  TRes call({
    bool? success,
    String? message,
    int? statusCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
  TRes
>
    implements
        CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
          TRes
        > {
  _CopyWithImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
    this._instance,
    this._then,
  );

  final Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire
  _instance;

  final TRes Function(
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? statusCode = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      statusCode: statusCode == _undefined || statusCode == null
          ? _instance.statusCode
          : (statusCode as int),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
  TRes
>
    implements
        CopyWith$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire<
          TRes
        > {
  _CopyWithStubImpl$Mutation$StepThreeUploadPersonalityQuestionnaire$stepThreeUploadPersonalityQuestionnaire(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    int? statusCode,
    String? $__typename,
  }) => _res;
}
