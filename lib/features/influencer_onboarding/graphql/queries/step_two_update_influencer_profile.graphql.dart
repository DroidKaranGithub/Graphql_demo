import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$StepTwoUpdateInfluencerProfile {
  factory Variables$Mutation$StepTwoUpdateInfluencerProfile({
    required Input$UpdateInfluencerInput input,
    MultipartFile? displayImage,
  }) => Variables$Mutation$StepTwoUpdateInfluencerProfile._({
    'input': input,
    if (displayImage != null) 'displayImage': displayImage,
  });

  Variables$Mutation$StepTwoUpdateInfluencerProfile._(this._$data);

  factory Variables$Mutation$StepTwoUpdateInfluencerProfile.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$UpdateInfluencerInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    if (data.containsKey('displayImage')) {
      final l$displayImage = data['displayImage'];
      result$data['displayImage'] = l$displayImage as MultipartFile?;
    }
    return Variables$Mutation$StepTwoUpdateInfluencerProfile._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateInfluencerInput get input =>
      _$data['input'] as Input$UpdateInfluencerInput;

  MultipartFile? get displayImage => _$data['displayImage'] as MultipartFile?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    if (_$data.containsKey('displayImage')) {
      final l$displayImage = displayImage;
      result$data['displayImage'] = l$displayImage;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile<
    Variables$Mutation$StepTwoUpdateInfluencerProfile
  >
  get copyWith => CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile(
    this,
    (i) => i,
  );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$StepTwoUpdateInfluencerProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$displayImage = displayImage;
    final lOther$displayImage = other.displayImage;
    if (_$data.containsKey('displayImage') !=
        other._$data.containsKey('displayImage')) {
      return false;
    }
    if (l$displayImage != lOther$displayImage) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$displayImage = displayImage;
    return Object.hashAll([
      l$input,
      if (_$data.containsKey('displayImage')) l$displayImage else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile<
  TRes
> {
  factory CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile(
    Variables$Mutation$StepTwoUpdateInfluencerProfile instance,
    TRes Function(Variables$Mutation$StepTwoUpdateInfluencerProfile) then,
  ) = _CopyWithImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile;

  factory CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile.stub(
    TRes res,
  ) = _CopyWithStubImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile;

  TRes call({Input$UpdateInfluencerInput? input, String? displayImage});
}

class _CopyWithImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile<TRes>
    implements
        CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile<TRes> {
  _CopyWithImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile(
    this._instance,
    this._then,
  );

  final Variables$Mutation$StepTwoUpdateInfluencerProfile _instance;

  final TRes Function(Variables$Mutation$StepTwoUpdateInfluencerProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined, Object? displayImage = _undefined}) =>
      _then(
        Variables$Mutation$StepTwoUpdateInfluencerProfile._({
          ..._instance._$data,
          if (input != _undefined && input != null)
            'input': (input as Input$UpdateInfluencerInput),
          if (displayImage != _undefined)
            'displayImage': (displayImage as String?),
        }),
      );
}

class _CopyWithStubImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile<TRes>
    implements
        CopyWith$Variables$Mutation$StepTwoUpdateInfluencerProfile<TRes> {
  _CopyWithStubImpl$Variables$Mutation$StepTwoUpdateInfluencerProfile(
    this._res,
  );

  final TRes _res;

  call({Input$UpdateInfluencerInput? input, String? displayImage}) => _res;
}

class Mutation$StepTwoUpdateInfluencerProfile {
  Mutation$StepTwoUpdateInfluencerProfile({
    required this.stepTwoUpdateInfluencerProfile,
    this.$__typename = 'Mutation',
  });

  factory Mutation$StepTwoUpdateInfluencerProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$stepTwoUpdateInfluencerProfile =
        json['stepTwoUpdateInfluencerProfile'];
    final l$$__typename = json['__typename'];
    return Mutation$StepTwoUpdateInfluencerProfile(
      stepTwoUpdateInfluencerProfile:
          Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile.fromJson(
            l$stepTwoUpdateInfluencerProfile as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile
  stepTwoUpdateInfluencerProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$stepTwoUpdateInfluencerProfile = stepTwoUpdateInfluencerProfile;
    resultData['stepTwoUpdateInfluencerProfile'] =
        l$stepTwoUpdateInfluencerProfile.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$stepTwoUpdateInfluencerProfile = stepTwoUpdateInfluencerProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([l$stepTwoUpdateInfluencerProfile, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$StepTwoUpdateInfluencerProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$stepTwoUpdateInfluencerProfile = stepTwoUpdateInfluencerProfile;
    final lOther$stepTwoUpdateInfluencerProfile =
        other.stepTwoUpdateInfluencerProfile;
    if (l$stepTwoUpdateInfluencerProfile !=
        lOther$stepTwoUpdateInfluencerProfile) {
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

extension UtilityExtension$Mutation$StepTwoUpdateInfluencerProfile
    on Mutation$StepTwoUpdateInfluencerProfile {
  CopyWith$Mutation$StepTwoUpdateInfluencerProfile<
    Mutation$StepTwoUpdateInfluencerProfile
  >
  get copyWith =>
      CopyWith$Mutation$StepTwoUpdateInfluencerProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$StepTwoUpdateInfluencerProfile<TRes> {
  factory CopyWith$Mutation$StepTwoUpdateInfluencerProfile(
    Mutation$StepTwoUpdateInfluencerProfile instance,
    TRes Function(Mutation$StepTwoUpdateInfluencerProfile) then,
  ) = _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile;

  factory CopyWith$Mutation$StepTwoUpdateInfluencerProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile;

  TRes call({
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile?
    stepTwoUpdateInfluencerProfile,
    String? $__typename,
  });
  CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
    TRes
  >
  get stepTwoUpdateInfluencerProfile;
}

class _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile<TRes>
    implements CopyWith$Mutation$StepTwoUpdateInfluencerProfile<TRes> {
  _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile(
    this._instance,
    this._then,
  );

  final Mutation$StepTwoUpdateInfluencerProfile _instance;

  final TRes Function(Mutation$StepTwoUpdateInfluencerProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? stepTwoUpdateInfluencerProfile = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepTwoUpdateInfluencerProfile(
      stepTwoUpdateInfluencerProfile:
          stepTwoUpdateInfluencerProfile == _undefined ||
              stepTwoUpdateInfluencerProfile == null
          ? _instance.stepTwoUpdateInfluencerProfile
          : (stepTwoUpdateInfluencerProfile
                as Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
    TRes
  >
  get stepTwoUpdateInfluencerProfile {
    final local$stepTwoUpdateInfluencerProfile =
        _instance.stepTwoUpdateInfluencerProfile;
    return CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
      local$stepTwoUpdateInfluencerProfile,
      (e) => call(stepTwoUpdateInfluencerProfile: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile<TRes>
    implements CopyWith$Mutation$StepTwoUpdateInfluencerProfile<TRes> {
  _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile(this._res);

  final TRes _res;

  call({
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile?
    stepTwoUpdateInfluencerProfile,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
    TRes
  >
  get stepTwoUpdateInfluencerProfile =>
      CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile.stub(
        _res,
      );
}

const documentNodeMutationStepTwoUpdateInfluencerProfile = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'StepTwoUpdateInfluencerProfile'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateInfluencerInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'displayImage')),
          type: NamedTypeNode(
            name: NameNode(value: 'Upload'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'stepTwoUpdateInfluencerProfile'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
              ArgumentNode(
                name: NameNode(value: 'displayImage'),
                value: VariableNode(name: NameNode(value: 'displayImage')),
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
Mutation$StepTwoUpdateInfluencerProfile
_parserFn$Mutation$StepTwoUpdateInfluencerProfile(Map<String, dynamic> data) =>
    Mutation$StepTwoUpdateInfluencerProfile.fromJson(data);
typedef OnMutationCompleted$Mutation$StepTwoUpdateInfluencerProfile =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$StepTwoUpdateInfluencerProfile?,
    );

class Options$Mutation$StepTwoUpdateInfluencerProfile
    extends graphql.MutationOptions<Mutation$StepTwoUpdateInfluencerProfile> {
  Options$Mutation$StepTwoUpdateInfluencerProfile({
    String? operationName,
    required Variables$Mutation$StepTwoUpdateInfluencerProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUpdateInfluencerProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepTwoUpdateInfluencerProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepTwoUpdateInfluencerProfile>? update,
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
                     : _parserFn$Mutation$StepTwoUpdateInfluencerProfile(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepTwoUpdateInfluencerProfile,
         parserFn: _parserFn$Mutation$StepTwoUpdateInfluencerProfile,
       );

  final OnMutationCompleted$Mutation$StepTwoUpdateInfluencerProfile?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$StepTwoUpdateInfluencerProfile
    extends graphql.WatchQueryOptions<Mutation$StepTwoUpdateInfluencerProfile> {
  WatchOptions$Mutation$StepTwoUpdateInfluencerProfile({
    String? operationName,
    required Variables$Mutation$StepTwoUpdateInfluencerProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUpdateInfluencerProfile? typedOptimisticResult,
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
         document: documentNodeMutationStepTwoUpdateInfluencerProfile,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$StepTwoUpdateInfluencerProfile,
       );
}

extension ClientExtension$Mutation$StepTwoUpdateInfluencerProfile
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$StepTwoUpdateInfluencerProfile>>
  mutate$StepTwoUpdateInfluencerProfile(
    Options$Mutation$StepTwoUpdateInfluencerProfile options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$StepTwoUpdateInfluencerProfile>
  watchMutation$StepTwoUpdateInfluencerProfile(
    WatchOptions$Mutation$StepTwoUpdateInfluencerProfile options,
  ) => watchMutation(options);
}

class Mutation$StepTwoUpdateInfluencerProfile$HookResult {
  Mutation$StepTwoUpdateInfluencerProfile$HookResult(
    this.runMutation,
    this.result,
  );

  final RunMutation$Mutation$StepTwoUpdateInfluencerProfile runMutation;

  final graphql.QueryResult<Mutation$StepTwoUpdateInfluencerProfile> result;
}

Mutation$StepTwoUpdateInfluencerProfile$HookResult
useMutation$StepTwoUpdateInfluencerProfile([
  WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile(),
  );
  return Mutation$StepTwoUpdateInfluencerProfile$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$StepTwoUpdateInfluencerProfile>
useWatchMutation$StepTwoUpdateInfluencerProfile(
  WatchOptions$Mutation$StepTwoUpdateInfluencerProfile options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile
    extends graphql.MutationOptions<Mutation$StepTwoUpdateInfluencerProfile> {
  WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$StepTwoUpdateInfluencerProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$StepTwoUpdateInfluencerProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation$StepTwoUpdateInfluencerProfile>? update,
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
                     : _parserFn$Mutation$StepTwoUpdateInfluencerProfile(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationStepTwoUpdateInfluencerProfile,
         parserFn: _parserFn$Mutation$StepTwoUpdateInfluencerProfile,
       );

  final OnMutationCompleted$Mutation$StepTwoUpdateInfluencerProfile?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$StepTwoUpdateInfluencerProfile =
    graphql.MultiSourceResult<Mutation$StepTwoUpdateInfluencerProfile> Function(
      Variables$Mutation$StepTwoUpdateInfluencerProfile, {
      Object? optimisticResult,
      Mutation$StepTwoUpdateInfluencerProfile? typedOptimisticResult,
    });
typedef Builder$Mutation$StepTwoUpdateInfluencerProfile =
    widgets.Widget Function(
      RunMutation$Mutation$StepTwoUpdateInfluencerProfile,
      graphql.QueryResult<Mutation$StepTwoUpdateInfluencerProfile>?,
    );

class Mutation$StepTwoUpdateInfluencerProfile$Widget
    extends graphql_flutter.Mutation<Mutation$StepTwoUpdateInfluencerProfile> {
  Mutation$StepTwoUpdateInfluencerProfile$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile? options,
    required Builder$Mutation$StepTwoUpdateInfluencerProfile builder,
  }) : super(
         key: key,
         options:
             options ?? WidgetOptions$Mutation$StepTwoUpdateInfluencerProfile(),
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

class Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile {
  Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile({
    required this.success,
    required this.message,
    this.$__typename = 'StepTwoUpdateInfluencerProfileResponse',
  });

  factory Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
      success: l$success as bool,
      message: l$message as String,
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String message;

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
    if (other
            is! Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile ||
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

extension UtilityExtension$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile
    on Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile {
  CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile
  >
  get copyWith =>
      CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
  TRes
> {
  factory CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile
    instance,
    TRes Function(
      Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile,
    )
    then,
  ) = _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile;

  factory CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile;

  TRes call({bool? success, String? message, String? $__typename});
}

class _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
  TRes
>
    implements
        CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
          TRes
        > {
  _CopyWithImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
    this._instance,
    this._then,
  );

  final Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile
  _instance;

  final TRes Function(
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
  TRes
>
    implements
        CopyWith$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile<
          TRes
        > {
  _CopyWithStubImpl$Mutation$StepTwoUpdateInfluencerProfile$stepTwoUpdateInfluencerProfile(
    this._res,
  );

  final TRes _res;

  call({bool? success, String? message, String? $__typename}) => _res;
}
