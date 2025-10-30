import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$StepFourUploadIntroductoryInterview {
  factory Variables$Mutation$StepFourUploadIntroductoryInterview({
    required Input$StepFourInput input,
  }) => Variables$Mutation$StepFourUploadIntroductoryInterview._({
    'input': input,
  });

  Variables$Mutation$StepFourUploadIntroductoryInterview._(this._$data);

  factory Variables$Mutation$StepFourUploadIntroductoryInterview.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$StepFourInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$StepFourUploadIntroductoryInterview._(
      result$data,
    );
  }

  Map<String, dynamic> _$data;

  Input$StepFourInput get input => _$data['input'] as Input$StepFourInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview<
    Variables$Mutation$StepFourUploadIntroductoryInterview
  >
  get copyWith =>
      CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepFourUploadIntroductoryInterview ||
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

abstract class CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview<
  TRes
> {
  factory CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview(
    Variables$Mutation$StepFourUploadIntroductoryInterview instance,
    TRes Function(Variables$Mutation$StepFourUploadIntroductoryInterview) then,
  ) = _CopyWithImpl$Variables$Mutation$StepFourUploadIntroductoryInterview;

  factory CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Mutation$StepFourUploadIntroductoryInterview;

  TRes call({Input$StepFourInput? input});
}

class _CopyWithImpl$Variables$Mutation$StepFourUploadIntroductoryInterview<TRes>
    implements
        CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview<TRes> {
  _CopyWithImpl$Variables$Mutation$StepFourUploadIntroductoryInterview(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepFourUploadIntroductoryInterview _instance;

  final TRes Function(Variables$Mutation$StepFourUploadIntroductoryInterview)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$StepFourUploadIntroductoryInterview._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$StepFourInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$StepFourUploadIntroductoryInterview<
  TRes
>
    implements
        CopyWith$Variables$Mutation$StepFourUploadIntroductoryInterview<TRes> {
  _CopyWithStubImpl$Variables$Mutation$StepFourUploadIntroductoryInterview(
    this._res,
  );

  final TRes _res;

  call({Input$StepFourInput? input}) => _res;
}

class Mutation$StepFourUploadIntroductoryInterview {
  Mutation$StepFourUploadIntroductoryInterview({
    required this.stepFourUploadIntroductoryInterview,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepFourUploadIntroductoryInterview.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$stepFourUploadIntroductoryInterview =
        json['stepFourUploadIntroductoryInterview'];
    final l$$__typename = json['__typename'];
    return Mutation$StepFourUploadIntroductoryInterview(
      stepFourUploadIntroductoryInterview:
          Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview.fromJson(
            l$stepFourUploadIntroductoryInterview as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview
  stepFourUploadIntroductoryInterview;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepFourUploadIntroductoryInterview =
        stepFourUploadIntroductoryInterview;
    resultData['stepFourUploadIntroductoryInterview'] =
        l$stepFourUploadIntroductoryInterview.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepFourUploadIntroductoryInterview =
        stepFourUploadIntroductoryInterview;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$stepFourUploadIntroductoryInterview,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepFourUploadIntroductoryInterview ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepFourUploadIntroductoryInterview =
        stepFourUploadIntroductoryInterview;
    final lOther$stepFourUploadIntroductoryInterview =
        other.stepFourUploadIntroductoryInterview;
    if (l$stepFourUploadIntroductoryInterview !=
        lOther$stepFourUploadIntroductoryInterview) {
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

extension UtilityExtension$Mutation$StepFourUploadIntroductoryInterview
    on Mutation$StepFourUploadIntroductoryInterview {
  CopyWith$Mutation$StepFourUploadIntroductoryInterview<
    Mutation$StepFourUploadIntroductoryInterview
  >
  get copyWith =>
      CopyWith$Mutation$StepFourUploadIntroductoryInterview(this, (i) => i);
}

abstract class CopyWith$Mutation$StepFourUploadIntroductoryInterview<TRes> {
  factory CopyWith$Mutation$StepFourUploadIntroductoryInterview(
    Mutation$StepFourUploadIntroductoryInterview instance,
    TRes Function(Mutation$StepFourUploadIntroductoryInterview) then,
  ) = _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview;

  factory CopyWith$Mutation$StepFourUploadIntroductoryInterview.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview;

  TRes call({
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview?
    stepFourUploadIntroductoryInterview,
    String? $__typename,
  });
  CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
    TRes
  >
  get stepFourUploadIntroductoryInterview;
}

class _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview<TRes>
    implements CopyWith$Mutation$StepFourUploadIntroductoryInterview<TRes> {
  _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview(
    this._instance,
    this._then,
  );

  final Mutation$StepFourUploadIntroductoryInterview _instance;

  final TRes Function(Mutation$StepFourUploadIntroductoryInterview) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepFourUploadIntroductoryInterview = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepFourUploadIntroductoryInterview(
      stepFourUploadIntroductoryInterview:
          stepFourUploadIntroductoryInterview == _undefined ||
              stepFourUploadIntroductoryInterview == null
          ? _instance.stepFourUploadIntroductoryInterview
          : (stepFourUploadIntroductoryInterview
                as Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
    TRes
  >
  get stepFourUploadIntroductoryInterview {
    final local$stepFourUploadIntroductoryInterview =
        _instance.stepFourUploadIntroductoryInterview;
    return CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
      local$stepFourUploadIntroductoryInterview,
      (e) => call(stepFourUploadIntroductoryInterview: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview<TRes>
    implements CopyWith$Mutation$StepFourUploadIntroductoryInterview<TRes> {
  _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview(this._res);

  final TRes _res;

  call({
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview?
    stepFourUploadIntroductoryInterview,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
    TRes
  >
  get stepFourUploadIntroductoryInterview =>
      CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview.stub(
        _res,
      );
}

const documentNodeMutationStepFourUploadIntroductoryInterview = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'StepFourUploadIntroductoryInterview'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'StepFourInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'stepFourUploadIntroductoryInterview'),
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
Mutation$StepFourUploadIntroductoryInterview
_parserFn$Mutation$StepFourUploadIntroductoryInterview(
  Map<String, dynamic> data,
) => Mutation$StepFourUploadIntroductoryInterview.fromJson(data);
typedef OnMutationCompleted$Mutation$StepFourUploadIntroductoryInterview =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepFourUploadIntroductoryInterview?,
    );

class Options$Mutation$StepFourUploadIntroductoryInterview
    extends
        graphql.MutationOptions<Mutation$StepFourUploadIntroductoryInterview> {
  Options$Mutation$StepFourUploadIntroductoryInterview({
    String? operationName,
    required Variables$Mutation$StepFourUploadIntroductoryInterview variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepFourUploadIntroductoryInterview? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepFourUploadIntroductoryInterview?
    onCompleted,
    graphql.OnMutationUpdate<Mutation$StepFourUploadIntroductoryInterview>?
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
                     : _parserFn$Mutation$StepFourUploadIntroductoryInterview(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepFourUploadIntroductoryInterview,
         parserFn: _parserFn$Mutation$StepFourUploadIntroductoryInterview,
       );

  final OnMutationCompleted$Mutation$StepFourUploadIntroductoryInterview?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepFourUploadIntroductoryInterview
    extends
        graphql.WatchQueryOptions<
          Mutation$StepFourUploadIntroductoryInterview
        > {
  WatchOptions$Mutation$StepFourUploadIntroductoryInterview({
    String? operationName,
    required Variables$Mutation$StepFourUploadIntroductoryInterview variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepFourUploadIntroductoryInterview? typedOptimisticResult,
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
         document: documentNodeMutationStepFourUploadIntroductoryInterview,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepFourUploadIntroductoryInterview,
       );
}

extension ClientExtension$Mutation$StepFourUploadIntroductoryInterview
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepFourUploadIntroductoryInterview>>
  mutate$StepFourUploadIntroductoryInterview(
    Options$Mutation$StepFourUploadIntroductoryInterview options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$StepFourUploadIntroductoryInterview>
  watchMutation$StepFourUploadIntroductoryInterview(
    WatchOptions$Mutation$StepFourUploadIntroductoryInterview options,
  ) => watchMutation(options);
}

class Mutation$StepFourUploadIntroductoryInterview$HookResult {
  Mutation$StepFourUploadIntroductoryInterview$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$StepFourUploadIntroductoryInterview runMutation;

  final graphql.QueryResult<Mutation$StepFourUploadIntroductoryInterview>
  result;
}

Mutation$StepFourUploadIntroductoryInterview$HookResult
useMutation$StepFourUploadIntroductoryInterview([
  WidgetOptions$Mutation$StepFourUploadIntroductoryInterview? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepFourUploadIntroductoryInterview(),
  );
  return Mutation$StepFourUploadIntroductoryInterview$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepFourUploadIntroductoryInterview>
useWatchMutation$StepFourUploadIntroductoryInterview(
  WatchOptions$Mutation$StepFourUploadIntroductoryInterview options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$StepFourUploadIntroductoryInterview
    extends
        graphql.MutationOptions<Mutation$StepFourUploadIntroductoryInterview> {
  WidgetOptions$Mutation$StepFourUploadIntroductoryInterview({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepFourUploadIntroductoryInterview? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepFourUploadIntroductoryInterview?
    onCompleted,
    graphql.OnMutationUpdate<Mutation$StepFourUploadIntroductoryInterview>?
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
                     : _parserFn$Mutation$StepFourUploadIntroductoryInterview(
                         data,
                       ),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepFourUploadIntroductoryInterview,
         parserFn: _parserFn$Mutation$StepFourUploadIntroductoryInterview,
       );

  final OnMutationCompleted$Mutation$StepFourUploadIntroductoryInterview?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepFourUploadIntroductoryInterview =
    graphql.MultiSourceResult<Mutation$StepFourUploadIntroductoryInterview>
    Function(
      Variables$Mutation$StepFourUploadIntroductoryInterview, {
      Object? optimisticResult,
      Mutation$StepFourUploadIntroductoryInterview? typedOptimisticResult,
    });
typedef Builder$Mutation$StepFourUploadIntroductoryInterview =
    widgets.Widget Function(
      RunMutation$Mutation$StepFourUploadIntroductoryInterview,
      graphql.QueryResult<Mutation$StepFourUploadIntroductoryInterview>?,
    );

class Mutation$StepFourUploadIntroductoryInterview$Widget
    extends
        graphql_flutter.Mutation<Mutation$StepFourUploadIntroductoryInterview> {
  Mutation$StepFourUploadIntroductoryInterview$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepFourUploadIntroductoryInterview? options,
    required Builder$Mutation$StepFourUploadIntroductoryInterview builder,
  }) : super(
         key: key,
         options:
             options ??
             WidgetOptions$Mutation$StepFourUploadIntroductoryInterview(),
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

class Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview {
  Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview({
    required this.success,
    required this.message,
    required this.statusCode,
    this.$__typename = 'StepFourUploadIntroductoryInterviewResponse',
  });

  factory Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$statusCode = json['statusCode'];
    final l$$__typename = json['__typename'];
    return Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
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
            is! Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview ||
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

extension UtilityExtension$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview
    on
        Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview {
  CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview
  >
  get copyWith =>
      CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
  TRes
> {
  factory CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview
    instance,
    TRes Function(
      Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview,
    )
    then,
  ) = _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview;

  factory CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview;

  TRes call({
    bool? success,
    String? message,
    int? statusCode,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
  TRes
>
    implements
        CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
          TRes
        > {
  _CopyWithImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
    this._instance,
    this._then,
  );

  final Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview
  _instance;

  final TRes Function(
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? statusCode = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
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

class _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
  TRes
>
    implements
        CopyWith$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview<
          TRes
        > {
  _CopyWithStubImpl$Mutation$StepFourUploadIntroductoryInterview$stepFourUploadIntroductoryInterview(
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
