import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$UpdateInfluencerProfile {
  factory Variables$Mutation$UpdateInfluencerProfile({
    required Input$UpdateInfluencerProfileInput input,
  }) => Variables$Mutation$UpdateInfluencerProfile._({'input': input});

  Variables$Mutation$UpdateInfluencerProfile._(this._$data);

  factory Variables$Mutation$UpdateInfluencerProfile.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$UpdateInfluencerProfileInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    return Variables$Mutation$UpdateInfluencerProfile._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateInfluencerProfileInput get input =>
      _$data['input'] as Input$UpdateInfluencerProfileInput;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateInfluencerProfile<
    Variables$Mutation$UpdateInfluencerProfile
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateInfluencerProfile(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateInfluencerProfile ||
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

abstract class CopyWith$Variables$Mutation$UpdateInfluencerProfile<TRes> {
  factory CopyWith$Variables$Mutation$UpdateInfluencerProfile(
    Variables$Mutation$UpdateInfluencerProfile instance,
    TRes Function(Variables$Mutation$UpdateInfluencerProfile) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateInfluencerProfile;

  factory CopyWith$Variables$Mutation$UpdateInfluencerProfile.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateInfluencerProfile;

  TRes call({Input$UpdateInfluencerProfileInput? input});
}

class _CopyWithImpl$Variables$Mutation$UpdateInfluencerProfile<TRes>
    implements CopyWith$Variables$Mutation$UpdateInfluencerProfile<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateInfluencerProfile(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateInfluencerProfile _instance;

  final TRes Function(Variables$Mutation$UpdateInfluencerProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined}) => _then(
    Variables$Mutation$UpdateInfluencerProfile._({
      ..._instance._$data,
      if (input != _undefined && input != null)
        'input': (input as Input$UpdateInfluencerProfileInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateInfluencerProfile<TRes>
    implements CopyWith$Variables$Mutation$UpdateInfluencerProfile<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateInfluencerProfile(this._res);

  final TRes _res;

  call({Input$UpdateInfluencerProfileInput? input}) => _res;
}

class Mutation$UpdateInfluencerProfile {
  Mutation$UpdateInfluencerProfile({
    this.updateInfluencerProfile,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateInfluencerProfile.fromJson(Map<String, dynamic> json) {
    final l$updateInfluencerProfile = json['updateInfluencerProfile'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateInfluencerProfile(
      updateInfluencerProfile: l$updateInfluencerProfile == null
          ? null
          : Mutation$UpdateInfluencerProfile$updateInfluencerProfile.fromJson(
              l$updateInfluencerProfile as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$UpdateInfluencerProfile$updateInfluencerProfile?
  updateInfluencerProfile;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateInfluencerProfile = updateInfluencerProfile;
    resultData['updateInfluencerProfile'] = l$updateInfluencerProfile
        ?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateInfluencerProfile = updateInfluencerProfile;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateInfluencerProfile, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateInfluencerProfile ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateInfluencerProfile = updateInfluencerProfile;
    final lOther$updateInfluencerProfile = other.updateInfluencerProfile;
    if (l$updateInfluencerProfile != lOther$updateInfluencerProfile) {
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

extension UtilityExtension$Mutation$UpdateInfluencerProfile
    on Mutation$UpdateInfluencerProfile {
  CopyWith$Mutation$UpdateInfluencerProfile<Mutation$UpdateInfluencerProfile>
  get copyWith => CopyWith$Mutation$UpdateInfluencerProfile(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateInfluencerProfile<TRes> {
  factory CopyWith$Mutation$UpdateInfluencerProfile(
    Mutation$UpdateInfluencerProfile instance,
    TRes Function(Mutation$UpdateInfluencerProfile) then,
  ) = _CopyWithImpl$Mutation$UpdateInfluencerProfile;

  factory CopyWith$Mutation$UpdateInfluencerProfile.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateInfluencerProfile;

  TRes call({
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile?
    updateInfluencerProfile,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<TRes>
  get updateInfluencerProfile;
}

class _CopyWithImpl$Mutation$UpdateInfluencerProfile<TRes>
    implements CopyWith$Mutation$UpdateInfluencerProfile<TRes> {
  _CopyWithImpl$Mutation$UpdateInfluencerProfile(this._instance, this._then);

  final Mutation$UpdateInfluencerProfile _instance;

  final TRes Function(Mutation$UpdateInfluencerProfile) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateInfluencerProfile = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateInfluencerProfile(
      updateInfluencerProfile: updateInfluencerProfile == _undefined
          ? _instance.updateInfluencerProfile
          : (updateInfluencerProfile
                as Mutation$UpdateInfluencerProfile$updateInfluencerProfile?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<TRes>
  get updateInfluencerProfile {
    final local$updateInfluencerProfile = _instance.updateInfluencerProfile;
    return local$updateInfluencerProfile == null
        ? CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
            local$updateInfluencerProfile,
            (e) => call(updateInfluencerProfile: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateInfluencerProfile<TRes>
    implements CopyWith$Mutation$UpdateInfluencerProfile<TRes> {
  _CopyWithStubImpl$Mutation$UpdateInfluencerProfile(this._res);

  final TRes _res;

  call({
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile?
    updateInfluencerProfile,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<TRes>
  get updateInfluencerProfile =>
      CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile.stub(
        _res,
      );
}

const documentNodeMutationUpdateInfluencerProfile = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateInfluencerProfile'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateInfluencerProfileInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateInfluencerProfile'),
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
                  name: NameNode(value: 'influencer'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'username'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'displayName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'bio'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isVerified'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'createdAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'is_liked'),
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
Mutation$UpdateInfluencerProfile _parserFn$Mutation$UpdateInfluencerProfile(
  Map<String, dynamic> data,
) => Mutation$UpdateInfluencerProfile.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateInfluencerProfile =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateInfluencerProfile?,
    );

class Options$Mutation$UpdateInfluencerProfile
    extends graphql.MutationOptions<Mutation$UpdateInfluencerProfile> {
  Options$Mutation$UpdateInfluencerProfile({
    String? operationName,
    required Variables$Mutation$UpdateInfluencerProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateInfluencerProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateInfluencerProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateInfluencerProfile>? update,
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
                     : _parserFn$Mutation$UpdateInfluencerProfile(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateInfluencerProfile,
         parserFn: _parserFn$Mutation$UpdateInfluencerProfile,
       );

  final OnMutationCompleted$Mutation$UpdateInfluencerProfile?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateInfluencerProfile
    extends graphql.WatchQueryOptions<Mutation$UpdateInfluencerProfile> {
  WatchOptions$Mutation$UpdateInfluencerProfile({
    String? operationName,
    required Variables$Mutation$UpdateInfluencerProfile variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateInfluencerProfile? typedOptimisticResult,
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
         document: documentNodeMutationUpdateInfluencerProfile,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateInfluencerProfile,
       );
}

extension ClientExtension$Mutation$UpdateInfluencerProfile
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateInfluencerProfile>>
  mutate$UpdateInfluencerProfile(
    Options$Mutation$UpdateInfluencerProfile options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$UpdateInfluencerProfile>
  watchMutation$UpdateInfluencerProfile(
    WatchOptions$Mutation$UpdateInfluencerProfile options,
  ) => watchMutation(options);
}

class Mutation$UpdateInfluencerProfile$HookResult {
  Mutation$UpdateInfluencerProfile$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateInfluencerProfile runMutation;

  final graphql.QueryResult<Mutation$UpdateInfluencerProfile> result;
}

Mutation$UpdateInfluencerProfile$HookResult
useMutation$UpdateInfluencerProfile([
  WidgetOptions$Mutation$UpdateInfluencerProfile? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateInfluencerProfile(),
  );
  return Mutation$UpdateInfluencerProfile$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateInfluencerProfile>
useWatchMutation$UpdateInfluencerProfile(
  WatchOptions$Mutation$UpdateInfluencerProfile options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateInfluencerProfile
    extends graphql.MutationOptions<Mutation$UpdateInfluencerProfile> {
  WidgetOptions$Mutation$UpdateInfluencerProfile({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateInfluencerProfile? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateInfluencerProfile? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateInfluencerProfile>? update,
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
                     : _parserFn$Mutation$UpdateInfluencerProfile(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateInfluencerProfile,
         parserFn: _parserFn$Mutation$UpdateInfluencerProfile,
       );

  final OnMutationCompleted$Mutation$UpdateInfluencerProfile?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateInfluencerProfile =
    graphql.MultiSourceResult<Mutation$UpdateInfluencerProfile> Function(
      Variables$Mutation$UpdateInfluencerProfile, {
      Object? optimisticResult,
      Mutation$UpdateInfluencerProfile? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateInfluencerProfile =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateInfluencerProfile,
      graphql.QueryResult<Mutation$UpdateInfluencerProfile>?,
    );

class Mutation$UpdateInfluencerProfile$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateInfluencerProfile> {
  Mutation$UpdateInfluencerProfile$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateInfluencerProfile? options,
    required Builder$Mutation$UpdateInfluencerProfile builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateInfluencerProfile(),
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

class Mutation$UpdateInfluencerProfile$updateInfluencerProfile {
  Mutation$UpdateInfluencerProfile$updateInfluencerProfile({
    this.success,
    this.message,
    this.influencer,
    this.$__typename = 'UpdateInfluencerProfilePayload',
  });

  factory Mutation$UpdateInfluencerProfile$updateInfluencerProfile.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$influencer = json['influencer'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
      success: l$success as bool?,
      message: l$message as String?,
      influencer: l$influencer == null
          ? null
          : Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer.fromJson(
              l$influencer as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool? success;

  final String? message;

  final Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer?
  influencer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$influencer = influencer;
    resultData['influencer'] = l$influencer?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$influencer = influencer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$influencer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateInfluencerProfile$updateInfluencerProfile ||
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
    final l$influencer = influencer;
    final lOther$influencer = other.influencer;
    if (l$influencer != lOther$influencer) {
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

extension UtilityExtension$Mutation$UpdateInfluencerProfile$updateInfluencerProfile
    on Mutation$UpdateInfluencerProfile$updateInfluencerProfile {
  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile
  >
  get copyWith =>
      CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
  TRes
> {
  factory CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile instance,
    TRes Function(Mutation$UpdateInfluencerProfile$updateInfluencerProfile)
    then,
  ) = _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile;

  factory CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile;

  TRes call({
    bool? success,
    String? message,
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer?
    influencer,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
    TRes
  >
  get influencer;
}

class _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
  TRes
>
    implements
        CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
          TRes
        > {
  _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
    this._instance,
    this._then,
  );

  final Mutation$UpdateInfluencerProfile$updateInfluencerProfile _instance;

  final TRes Function(Mutation$UpdateInfluencerProfile$updateInfluencerProfile)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? influencer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
      success: success == _undefined ? _instance.success : (success as bool?),
      message: message == _undefined ? _instance.message : (message as String?),
      influencer: influencer == _undefined
          ? _instance.influencer
          : (influencer
                as Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
    TRes
  >
  get influencer {
    final local$influencer = _instance.influencer;
    return local$influencer == null
        ? CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
            local$influencer,
            (e) => call(influencer: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
  TRes
>
    implements
        CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile<
          TRes
        > {
  _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile(
    this._res,
  );

  final TRes _res;

  call({
    bool? success,
    String? message,
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer?
    influencer,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
    TRes
  >
  get influencer =>
      CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer.stub(
        _res,
      );
}

class Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer {
  Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer({
    required this.id,
    required this.userId,
    this.firstName,
    this.lastName,
    this.username,
    this.phoneNumber,
    this.displayName,
    this.bio,
    this.isVerified,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.is_liked,
    this.$__typename = 'Influencer',
  });

  factory Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$username = json['username'];
    final l$phoneNumber = json['phoneNumber'];
    final l$displayName = json['displayName'];
    final l$bio = json['bio'];
    final l$isVerified = json['isVerified'];
    final l$status = json['status'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$is_liked = json['is_liked'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
      id: l$id as String,
      userId: l$userId as String,
      firstName: l$firstName as String?,
      lastName: l$lastName as String?,
      username: l$username as String?,
      phoneNumber: l$phoneNumber as String?,
      displayName: l$displayName as String?,
      bio: l$bio as String?,
      isVerified: l$isVerified as bool?,
      status: l$status as String?,
      createdAt: l$createdAt as String?,
      updatedAt: l$updatedAt as String?,
      is_liked: l$is_liked as bool?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String userId;

  final String? firstName;

  final String? lastName;

  final String? username;

  final String? phoneNumber;

  final String? displayName;

  final String? bio;

  final bool? isVerified;

  final String? status;

  final String? createdAt;

  final String? updatedAt;

  final bool? is_liked;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$username = username;
    resultData['username'] = l$username;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$bio = bio;
    resultData['bio'] = l$bio;
    final l$isVerified = isVerified;
    resultData['isVerified'] = l$isVerified;
    final l$status = status;
    resultData['status'] = l$status;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$is_liked = is_liked;
    resultData['is_liked'] = l$is_liked;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$username = username;
    final l$phoneNumber = phoneNumber;
    final l$displayName = displayName;
    final l$bio = bio;
    final l$isVerified = isVerified;
    final l$status = status;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$is_liked = is_liked;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$firstName,
      l$lastName,
      l$username,
      l$phoneNumber,
      l$displayName,
      l$bio,
      l$isVerified,
      l$status,
      l$createdAt,
      l$updatedAt,
      l$is_liked,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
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
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$bio = bio;
    final lOther$bio = other.bio;
    if (l$bio != lOther$bio) {
      return false;
    }
    final l$isVerified = isVerified;
    final lOther$isVerified = other.isVerified;
    if (l$isVerified != lOther$isVerified) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$is_liked = is_liked;
    final lOther$is_liked = other.is_liked;
    if (l$is_liked != lOther$is_liked) {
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

extension UtilityExtension$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer
    on Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer {
  CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer
  >
  get copyWith =>
      CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
  TRes
> {
  factory CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer
    instance,
    TRes Function(
      Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer,
    )
    then,
  ) = _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer;

  factory CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer;

  TRes call({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    String? createdAt,
    String? updatedAt,
    bool? is_liked,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
  TRes
>
    implements
        CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
          TRes
        > {
  _CopyWithImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
    this._instance,
    this._then,
  );

  final Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer
  _instance;

  final TRes Function(
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? username = _undefined,
    Object? phoneNumber = _undefined,
    Object? displayName = _undefined,
    Object? bio = _undefined,
    Object? isVerified = _undefined,
    Object? status = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? is_liked = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined || userId == null
          ? _instance.userId
          : (userId as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      bio: bio == _undefined ? _instance.bio : (bio as String?),
      isVerified: isVerified == _undefined
          ? _instance.isVerified
          : (isVerified as bool?),
      status: status == _undefined ? _instance.status : (status as String?),
      createdAt: createdAt == _undefined
          ? _instance.createdAt
          : (createdAt as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      is_liked: is_liked == _undefined
          ? _instance.is_liked
          : (is_liked as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
  TRes
>
    implements
        CopyWith$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer<
          TRes
        > {
  _CopyWithStubImpl$Mutation$UpdateInfluencerProfile$updateInfluencerProfile$influencer(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    String? createdAt,
    String? updatedAt,
    bool? is_liked,
    String? $__typename,
  }) => _res;
}
