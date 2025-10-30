import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/signup/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$RegisterUser {
  factory Variables$Mutation$RegisterUser({
    required Input$RegisterUserInput input,
    MultipartFile? profileImage,
  }) => Variables$Mutation$RegisterUser._({
    'input': input,
    if (profileImage != null) 'profileImage': profileImage,
  });

  Variables$Mutation$RegisterUser._(this._$data);

  factory Variables$Mutation$RegisterUser.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = Input$RegisterUserInput.fromJson(
      l$input as Map<String, dynamic>,
    );
    if (data.containsKey('profileImage')) {
      final l$profileImage = data['profileImage'];
      result$data['profileImage'] = l$profileImage as MultipartFile?;
    }
    return Variables$Mutation$RegisterUser._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$RegisterUserInput get input =>
      _$data['input'] as Input$RegisterUserInput;

  MultipartFile? get profileImage => _$data['profileImage'] as MultipartFile?;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input.toJson();
    if (_$data.containsKey('profileImage')) {
      final l$profileImage = profileImage;
      result$data['profileImage'] = l$profileImage;
    }
    return result$data;
  }

  CopyWith$Variables$Mutation$RegisterUser<Variables$Mutation$RegisterUser>
  get copyWith => CopyWith$Variables$Mutation$RegisterUser(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$RegisterUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$profileImage = profileImage;
    final lOther$profileImage = other.profileImage;
    if (_$data.containsKey('profileImage') !=
        other._$data.containsKey('profileImage')) {
      return false;
    }
    if (l$profileImage != lOther$profileImage) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$profileImage = profileImage;
    return Object.hashAll([
      l$input,
      if (_$data.containsKey('profileImage')) l$profileImage else const {},
    ]);
  }
}

abstract class CopyWith$Variables$Mutation$RegisterUser<TRes> {
  factory CopyWith$Variables$Mutation$RegisterUser(
    Variables$Mutation$RegisterUser instance,
    TRes Function(Variables$Mutation$RegisterUser) then,
  ) = _CopyWithImpl$Variables$Mutation$RegisterUser;

  factory CopyWith$Variables$Mutation$RegisterUser.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$RegisterUser;

  TRes call({Input$RegisterUserInput? input, String? profileImage});
}

class _CopyWithImpl$Variables$Mutation$RegisterUser<TRes>
    implements CopyWith$Variables$Mutation$RegisterUser<TRes> {
  _CopyWithImpl$Variables$Mutation$RegisterUser(this._instance, this._then);

  final Variables$Mutation$RegisterUser _instance;

  final TRes Function(Variables$Mutation$RegisterUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined, Object? profileImage = _undefined}) =>
      _then(
        Variables$Mutation$RegisterUser._({
          ..._instance._$data,
          if (input != _undefined && input != null)
            'input': (input as Input$RegisterUserInput),
          if (profileImage != _undefined)
            'profileImage': (profileImage as String?),
        }),
      );
}

class _CopyWithStubImpl$Variables$Mutation$RegisterUser<TRes>
    implements CopyWith$Variables$Mutation$RegisterUser<TRes> {
  _CopyWithStubImpl$Variables$Mutation$RegisterUser(this._res);

  final TRes _res;

  call({Input$RegisterUserInput? input, String? profileImage}) => _res;
}

class Mutation$RegisterUser {
  Mutation$RegisterUser({this.registerUser, this.$__typename = 'Mutation'});

  factory Mutation$RegisterUser.fromJson(Map<String, dynamic> json) {
    final l$registerUser = json['registerUser'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser(
      registerUser: l$registerUser == null
          ? null
          : Mutation$RegisterUser$registerUser.fromJson(
              l$registerUser as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$RegisterUser$registerUser? registerUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$registerUser = registerUser;
    resultData['registerUser'] = l$registerUser?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$registerUser = registerUser;
    final l$$__typename = $__typename;
    return Object.hashAll([l$registerUser, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser || runtimeType != other.runtimeType) {
      return false;
    }
    final l$registerUser = registerUser;
    final lOther$registerUser = other.registerUser;
    if (l$registerUser != lOther$registerUser) {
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

extension UtilityExtension$Mutation$RegisterUser on Mutation$RegisterUser {
  CopyWith$Mutation$RegisterUser<Mutation$RegisterUser> get copyWith =>
      CopyWith$Mutation$RegisterUser(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUser<TRes> {
  factory CopyWith$Mutation$RegisterUser(
    Mutation$RegisterUser instance,
    TRes Function(Mutation$RegisterUser) then,
  ) = _CopyWithImpl$Mutation$RegisterUser;

  factory CopyWith$Mutation$RegisterUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUser;

  TRes call({
    Mutation$RegisterUser$registerUser? registerUser,
    String? $__typename,
  });
  CopyWith$Mutation$RegisterUser$registerUser<TRes> get registerUser;
}

class _CopyWithImpl$Mutation$RegisterUser<TRes>
    implements CopyWith$Mutation$RegisterUser<TRes> {
  _CopyWithImpl$Mutation$RegisterUser(this._instance, this._then);

  final Mutation$RegisterUser _instance;

  final TRes Function(Mutation$RegisterUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? registerUser = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser(
      registerUser: registerUser == _undefined
          ? _instance.registerUser
          : (registerUser as Mutation$RegisterUser$registerUser?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RegisterUser$registerUser<TRes> get registerUser {
    final local$registerUser = _instance.registerUser;
    return local$registerUser == null
        ? CopyWith$Mutation$RegisterUser$registerUser.stub(_then(_instance))
        : CopyWith$Mutation$RegisterUser$registerUser(
            local$registerUser,
            (e) => call(registerUser: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$RegisterUser<TRes>
    implements CopyWith$Mutation$RegisterUser<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser(this._res);

  final TRes _res;

  call({
    Mutation$RegisterUser$registerUser? registerUser,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RegisterUser$registerUser<TRes> get registerUser =>
      CopyWith$Mutation$RegisterUser$registerUser.stub(_res);
}

const documentNodeMutationRegisterUser = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RegisterUser'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'input')),
          type: NamedTypeNode(
            name: NameNode(value: 'RegisterUserInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'profileImage')),
          type: NamedTypeNode(
            name: NameNode(value: 'Upload'),
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'registerUser'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'input'),
                value: VariableNode(name: NameNode(value: 'input')),
              ),
              ArgumentNode(
                name: NameNode(value: 'profileImage'),
                value: VariableNode(name: NameNode(value: 'profileImage')),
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
                        name: NameNode(value: 'firstName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'fullName'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'email'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'userType'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isEmailVerified'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isPhoneNumberVerified'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'isTwoFactorEnabled'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'profileImagePath'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'ciamUserId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'interests'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'name'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'displayName'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'description'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'cms_category_id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'base64Icon'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'icon'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'active'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'chatExperience'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'updatedAt'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'fan'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'userId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'name'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'username'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'status'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'profileImage'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageAssets'),
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'id'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'userId'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'imageUrl'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'imageType'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'alt'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'originalFilename'),
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'contentType'),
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
                        name: NameNode(value: 'imageAssets'),
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'id'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'userId'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageUrl'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'imageType'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'alt'),
                            ),
                            FieldNode(
                              name: NameNode(value: 'originalFilename'),
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: 'fanId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'influencerId'),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'credits'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'credits'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'currency'),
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
          FieldNode(
            name: NameNode(value: '__typename'),
          ),
        ],
      ),
    ),
  ],
);
Mutation$RegisterUser _parserFn$Mutation$RegisterUser(
  Map<String, dynamic> data,
) => Mutation$RegisterUser.fromJson(data);
typedef OnMutationCompleted$Mutation$RegisterUser =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$RegisterUser?);

class Options$Mutation$RegisterUser
    extends graphql.MutationOptions<Mutation$RegisterUser> {
  Options$Mutation$RegisterUser({
    String? operationName,
    required Variables$Mutation$RegisterUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RegisterUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$RegisterUser>? update,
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
                 data == null ? null : _parserFn$Mutation$RegisterUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegisterUser,
         parserFn: _parserFn$Mutation$RegisterUser,
       );

  final OnMutationCompleted$Mutation$RegisterUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RegisterUser
    extends graphql.WatchQueryOptions<Mutation$RegisterUser> {
  WatchOptions$Mutation$RegisterUser({
    String? operationName,
    required Variables$Mutation$RegisterUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUser? typedOptimisticResult,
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
         document: documentNodeMutationRegisterUser,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RegisterUser,
       );
}

extension ClientExtension$Mutation$RegisterUser on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RegisterUser>> mutate$RegisterUser(
    Options$Mutation$RegisterUser options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$RegisterUser> watchMutation$RegisterUser(
    WatchOptions$Mutation$RegisterUser options,
  ) => watchMutation(options);
}

class Mutation$RegisterUser$HookResult {
  Mutation$RegisterUser$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$RegisterUser runMutation;

  final graphql.QueryResult<Mutation$RegisterUser> result;
}

Mutation$RegisterUser$HookResult useMutation$RegisterUser([
  WidgetOptions$Mutation$RegisterUser? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$RegisterUser(),
  );
  return Mutation$RegisterUser$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$RegisterUser> useWatchMutation$RegisterUser(
  WatchOptions$Mutation$RegisterUser options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$RegisterUser
    extends graphql.MutationOptions<Mutation$RegisterUser> {
  WidgetOptions$Mutation$RegisterUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RegisterUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$RegisterUser>? update,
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
                 data == null ? null : _parserFn$Mutation$RegisterUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegisterUser,
         parserFn: _parserFn$Mutation$RegisterUser,
       );

  final OnMutationCompleted$Mutation$RegisterUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$RegisterUser =
    graphql.MultiSourceResult<Mutation$RegisterUser> Function(
      Variables$Mutation$RegisterUser, {
      Object? optimisticResult,
      Mutation$RegisterUser? typedOptimisticResult,
    });
typedef Builder$Mutation$RegisterUser =
    widgets.Widget Function(
      RunMutation$Mutation$RegisterUser,
      graphql.QueryResult<Mutation$RegisterUser>?,
    );

class Mutation$RegisterUser$Widget
    extends graphql_flutter.Mutation<Mutation$RegisterUser> {
  Mutation$RegisterUser$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$RegisterUser? options,
    required Builder$Mutation$RegisterUser builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$RegisterUser(),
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

class Mutation$RegisterUser$registerUser {
  Mutation$RegisterUser$registerUser({
    this.success,
    this.message,
    this.user,
    this.credits,
    this.$__typename = 'RegisterUserPayload',
  });

  factory Mutation$RegisterUser$registerUser.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$user = json['user'];
    final l$credits = json['credits'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser(
      success: l$success as bool?,
      message: l$message as String?,
      user: l$user == null
          ? null
          : Mutation$RegisterUser$registerUser$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      credits: l$credits == null
          ? null
          : Mutation$RegisterUser$registerUser$credits.fromJson(
              l$credits as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool? success;

  final String? message;

  final Mutation$RegisterUser$registerUser$user? user;

  final Mutation$RegisterUser$registerUser$credits? credits;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$user = user;
    resultData['user'] = l$user?.toJson();
    final l$credits = credits;
    resultData['credits'] = l$credits?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$user = user;
    final l$credits = credits;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$user,
      l$credits,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser ||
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
    final l$credits = credits;
    final lOther$credits = other.credits;
    if (l$credits != lOther$credits) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser
    on Mutation$RegisterUser$registerUser {
  CopyWith$Mutation$RegisterUser$registerUser<
    Mutation$RegisterUser$registerUser
  >
  get copyWith => CopyWith$Mutation$RegisterUser$registerUser(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUser$registerUser<TRes> {
  factory CopyWith$Mutation$RegisterUser$registerUser(
    Mutation$RegisterUser$registerUser instance,
    TRes Function(Mutation$RegisterUser$registerUser) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser;

  factory CopyWith$Mutation$RegisterUser$registerUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUser$registerUser;

  TRes call({
    bool? success,
    String? message,
    Mutation$RegisterUser$registerUser$user? user,
    Mutation$RegisterUser$registerUser$credits? credits,
    String? $__typename,
  });
  CopyWith$Mutation$RegisterUser$registerUser$user<TRes> get user;
  CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> get credits;
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser(this._instance, this._then);

  final Mutation$RegisterUser$registerUser _instance;

  final TRes Function(Mutation$RegisterUser$registerUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? user = _undefined,
    Object? credits = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser(
      success: success == _undefined ? _instance.success : (success as bool?),
      message: message == _undefined ? _instance.message : (message as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$RegisterUser$registerUser$user?),
      credits: credits == _undefined
          ? _instance.credits
          : (credits as Mutation$RegisterUser$registerUser$credits?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RegisterUser$registerUser$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$RegisterUser$registerUser$user.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$RegisterUser$registerUser$user(
            local$user,
            (e) => call(user: e),
          );
  }

  CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> get credits {
    final local$credits = _instance.credits;
    return local$credits == null
        ? CopyWith$Mutation$RegisterUser$registerUser$credits.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$RegisterUser$registerUser$credits(
            local$credits,
            (e) => call(credits: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    Mutation$RegisterUser$registerUser$user? user,
    Mutation$RegisterUser$registerUser$credits? credits,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RegisterUser$registerUser$user<TRes> get user =>
      CopyWith$Mutation$RegisterUser$registerUser$user.stub(_res);

  CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> get credits =>
      CopyWith$Mutation$RegisterUser$registerUser$credits.stub(_res);
}

class Mutation$RegisterUser$registerUser$user {
  Mutation$RegisterUser$registerUser$user({
    required this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.userType,
    this.status,
    this.isEmailVerified,
    this.isPhoneNumberVerified,
    this.isTwoFactorEnabled,
    this.profileImagePath,
    this.ciamUserId,
    required this.interests,
    this.chatExperience,
    this.updatedAt,
    this.fan,
    required this.imageAssets,
    this.fanId,
    this.influencerId,
    this.$__typename = 'User',
  });

  factory Mutation$RegisterUser$registerUser$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$fullName = json['fullName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$userType = json['userType'];
    final l$status = json['status'];
    final l$isEmailVerified = json['isEmailVerified'];
    final l$isPhoneNumberVerified = json['isPhoneNumberVerified'];
    final l$isTwoFactorEnabled = json['isTwoFactorEnabled'];
    final l$profileImagePath = json['profileImagePath'];
    final l$ciamUserId = json['ciamUserId'];
    final l$interests = json['interests'];
    final l$chatExperience = json['chatExperience'];
    final l$updatedAt = json['updatedAt'];
    final l$fan = json['fan'];
    final l$imageAssets = json['imageAssets'];
    final l$fanId = json['fanId'];
    final l$influencerId = json['influencerId'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$user(
      id: l$id as String,
      firstName: l$firstName as String?,
      lastName: l$lastName as String?,
      fullName: l$fullName as String?,
      email: l$email as String?,
      phoneNumber: l$phoneNumber as String?,
      userType: l$userType == null
          ? null
          : fromJson$Enum$UserType(l$userType as String),
      status: l$status as String?,
      isEmailVerified: l$isEmailVerified as bool?,
      isPhoneNumberVerified: l$isPhoneNumberVerified as bool?,
      isTwoFactorEnabled: l$isTwoFactorEnabled as bool?,
      profileImagePath: l$profileImagePath as String?,
      ciamUserId: l$ciamUserId as String?,
      interests: (l$interests as List<dynamic>)
          .map(
            (e) => Mutation$RegisterUser$registerUser$user$interests.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      chatExperience: l$chatExperience as String?,
      updatedAt: l$updatedAt as String?,
      fan: l$fan == null
          ? null
          : Mutation$RegisterUser$registerUser$user$fan.fromJson(
              l$fan as Map<String, dynamic>,
            ),
      imageAssets: (l$imageAssets as List<dynamic>)
          .map(
            (e) => Mutation$RegisterUser$registerUser$user$imageAssets.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      fanId: l$fanId as String?,
      influencerId: l$influencerId as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? firstName;

  final String? lastName;

  final String? fullName;

  final String? email;

  final String? phoneNumber;

  final Enum$UserType? userType;

  final String? status;

  final bool? isEmailVerified;

  final bool? isPhoneNumberVerified;

  final bool? isTwoFactorEnabled;

  final String? profileImagePath;

  final String? ciamUserId;

  final List<Mutation$RegisterUser$registerUser$user$interests> interests;

  final String? chatExperience;

  final String? updatedAt;

  final Mutation$RegisterUser$registerUser$user$fan? fan;

  final List<Mutation$RegisterUser$registerUser$user$imageAssets> imageAssets;

  final String? fanId;

  final String? influencerId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    resultData['lastName'] = l$lastName;
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$email = email;
    resultData['email'] = l$email;
    final l$phoneNumber = phoneNumber;
    resultData['phoneNumber'] = l$phoneNumber;
    final l$userType = userType;
    resultData['userType'] = l$userType == null
        ? null
        : toJson$Enum$UserType(l$userType);
    final l$status = status;
    resultData['status'] = l$status;
    final l$isEmailVerified = isEmailVerified;
    resultData['isEmailVerified'] = l$isEmailVerified;
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    resultData['isPhoneNumberVerified'] = l$isPhoneNumberVerified;
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    resultData['isTwoFactorEnabled'] = l$isTwoFactorEnabled;
    final l$profileImagePath = profileImagePath;
    resultData['profileImagePath'] = l$profileImagePath;
    final l$ciamUserId = ciamUserId;
    resultData['ciamUserId'] = l$ciamUserId;
    final l$interests = interests;
    resultData['interests'] = l$interests.map((e) => e.toJson()).toList();
    final l$chatExperience = chatExperience;
    resultData['chatExperience'] = l$chatExperience;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$fan = fan;
    resultData['fan'] = l$fan?.toJson();
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets.map((e) => e.toJson()).toList();
    final l$fanId = fanId;
    resultData['fanId'] = l$fanId;
    final l$influencerId = influencerId;
    resultData['influencerId'] = l$influencerId;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$fullName = fullName;
    final l$email = email;
    final l$phoneNumber = phoneNumber;
    final l$userType = userType;
    final l$status = status;
    final l$isEmailVerified = isEmailVerified;
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    final l$profileImagePath = profileImagePath;
    final l$ciamUserId = ciamUserId;
    final l$interests = interests;
    final l$chatExperience = chatExperience;
    final l$updatedAt = updatedAt;
    final l$fan = fan;
    final l$imageAssets = imageAssets;
    final l$fanId = fanId;
    final l$influencerId = influencerId;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$fullName,
      l$email,
      l$phoneNumber,
      l$userType,
      l$status,
      l$isEmailVerified,
      l$isPhoneNumberVerified,
      l$isTwoFactorEnabled,
      l$profileImagePath,
      l$ciamUserId,
      Object.hashAll(l$interests.map((v) => v)),
      l$chatExperience,
      l$updatedAt,
      l$fan,
      Object.hashAll(l$imageAssets.map((v) => v)),
      l$fanId,
      l$influencerId,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$userType = userType;
    final lOther$userType = other.userType;
    if (l$userType != lOther$userType) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$isEmailVerified = isEmailVerified;
    final lOther$isEmailVerified = other.isEmailVerified;
    if (l$isEmailVerified != lOther$isEmailVerified) {
      return false;
    }
    final l$isPhoneNumberVerified = isPhoneNumberVerified;
    final lOther$isPhoneNumberVerified = other.isPhoneNumberVerified;
    if (l$isPhoneNumberVerified != lOther$isPhoneNumberVerified) {
      return false;
    }
    final l$isTwoFactorEnabled = isTwoFactorEnabled;
    final lOther$isTwoFactorEnabled = other.isTwoFactorEnabled;
    if (l$isTwoFactorEnabled != lOther$isTwoFactorEnabled) {
      return false;
    }
    final l$profileImagePath = profileImagePath;
    final lOther$profileImagePath = other.profileImagePath;
    if (l$profileImagePath != lOther$profileImagePath) {
      return false;
    }
    final l$ciamUserId = ciamUserId;
    final lOther$ciamUserId = other.ciamUserId;
    if (l$ciamUserId != lOther$ciamUserId) {
      return false;
    }
    final l$interests = interests;
    final lOther$interests = other.interests;
    if (l$interests.length != lOther$interests.length) {
      return false;
    }
    for (var i = 0; i < l$interests.length; i++) {
      final l$interests$entry = l$interests[i];
      final lOther$interests$entry = lOther$interests[i];
      if (l$interests$entry != lOther$interests$entry) {
        return false;
      }
    }
    final l$chatExperience = chatExperience;
    final lOther$chatExperience = other.chatExperience;
    if (l$chatExperience != lOther$chatExperience) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$fan = fan;
    final lOther$fan = other.fan;
    if (l$fan != lOther$fan) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets.length != lOther$imageAssets.length) {
      return false;
    }
    for (var i = 0; i < l$imageAssets.length; i++) {
      final l$imageAssets$entry = l$imageAssets[i];
      final lOther$imageAssets$entry = lOther$imageAssets[i];
      if (l$imageAssets$entry != lOther$imageAssets$entry) {
        return false;
      }
    }
    final l$fanId = fanId;
    final lOther$fanId = other.fanId;
    if (l$fanId != lOther$fanId) {
      return false;
    }
    final l$influencerId = influencerId;
    final lOther$influencerId = other.influencerId;
    if (l$influencerId != lOther$influencerId) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser$user
    on Mutation$RegisterUser$registerUser$user {
  CopyWith$Mutation$RegisterUser$registerUser$user<
    Mutation$RegisterUser$registerUser$user
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUser$registerUser$user(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$user<TRes> {
  factory CopyWith$Mutation$RegisterUser$registerUser$user(
    Mutation$RegisterUser$registerUser$user instance,
    TRes Function(Mutation$RegisterUser$registerUser$user) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$user;

  factory CopyWith$Mutation$RegisterUser$registerUser$user.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    Enum$UserType? userType,
    String? status,
    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,
    String? profileImagePath,
    String? ciamUserId,
    List<Mutation$RegisterUser$registerUser$user$interests>? interests,
    String? chatExperience,
    String? updatedAt,
    Mutation$RegisterUser$registerUser$user$fan? fan,
    List<Mutation$RegisterUser$registerUser$user$imageAssets>? imageAssets,
    String? fanId,
    String? influencerId,
    String? $__typename,
  });
  TRes interests(
    Iterable<Mutation$RegisterUser$registerUser$user$interests> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$interests<
          Mutation$RegisterUser$registerUser$user$interests
        >
      >,
    )
    fn,
  );
  CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> get fan;
  TRes imageAssets(
    Iterable<Mutation$RegisterUser$registerUser$user$imageAssets> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<
          Mutation$RegisterUser$registerUser$user$imageAssets
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$user<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$user<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$user(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$user _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? fullName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? userType = _undefined,
    Object? status = _undefined,
    Object? isEmailVerified = _undefined,
    Object? isPhoneNumberVerified = _undefined,
    Object? isTwoFactorEnabled = _undefined,
    Object? profileImagePath = _undefined,
    Object? ciamUserId = _undefined,
    Object? interests = _undefined,
    Object? chatExperience = _undefined,
    Object? updatedAt = _undefined,
    Object? fan = _undefined,
    Object? imageAssets = _undefined,
    Object? fanId = _undefined,
    Object? influencerId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      lastName: lastName == _undefined
          ? _instance.lastName
          : (lastName as String?),
      fullName: fullName == _undefined
          ? _instance.fullName
          : (fullName as String?),
      email: email == _undefined ? _instance.email : (email as String?),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      userType: userType == _undefined
          ? _instance.userType
          : (userType as Enum$UserType?),
      status: status == _undefined ? _instance.status : (status as String?),
      isEmailVerified: isEmailVerified == _undefined
          ? _instance.isEmailVerified
          : (isEmailVerified as bool?),
      isPhoneNumberVerified: isPhoneNumberVerified == _undefined
          ? _instance.isPhoneNumberVerified
          : (isPhoneNumberVerified as bool?),
      isTwoFactorEnabled: isTwoFactorEnabled == _undefined
          ? _instance.isTwoFactorEnabled
          : (isTwoFactorEnabled as bool?),
      profileImagePath: profileImagePath == _undefined
          ? _instance.profileImagePath
          : (profileImagePath as String?),
      ciamUserId: ciamUserId == _undefined
          ? _instance.ciamUserId
          : (ciamUserId as String?),
      interests: interests == _undefined || interests == null
          ? _instance.interests
          : (interests
                as List<Mutation$RegisterUser$registerUser$user$interests>),
      chatExperience: chatExperience == _undefined
          ? _instance.chatExperience
          : (chatExperience as String?),
      updatedAt: updatedAt == _undefined
          ? _instance.updatedAt
          : (updatedAt as String?),
      fan: fan == _undefined
          ? _instance.fan
          : (fan as Mutation$RegisterUser$registerUser$user$fan?),
      imageAssets: imageAssets == _undefined || imageAssets == null
          ? _instance.imageAssets
          : (imageAssets
                as List<Mutation$RegisterUser$registerUser$user$imageAssets>),
      fanId: fanId == _undefined ? _instance.fanId : (fanId as String?),
      influencerId: influencerId == _undefined
          ? _instance.influencerId
          : (influencerId as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes interests(
    Iterable<Mutation$RegisterUser$registerUser$user$interests> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$interests<
          Mutation$RegisterUser$registerUser$user$interests
        >
      >,
    )
    fn,
  ) => call(
    interests: fn(
      _instance.interests.map(
        (e) => CopyWith$Mutation$RegisterUser$registerUser$user$interests(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );

  CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> get fan {
    final local$fan = _instance.fan;
    return local$fan == null
        ? CopyWith$Mutation$RegisterUser$registerUser$user$fan.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$RegisterUser$registerUser$user$fan(
            local$fan,
            (e) => call(fan: e),
          );
  }

  TRes imageAssets(
    Iterable<Mutation$RegisterUser$registerUser$user$imageAssets> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<
          Mutation$RegisterUser$registerUser$user$imageAssets
        >
      >,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets.map(
        (e) => CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$user<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user(this._res);

  final TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    Enum$UserType? userType,
    String? status,
    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,
    String? profileImagePath,
    String? ciamUserId,
    List<Mutation$RegisterUser$registerUser$user$interests>? interests,
    String? chatExperience,
    String? updatedAt,
    Mutation$RegisterUser$registerUser$user$fan? fan,
    List<Mutation$RegisterUser$registerUser$user$imageAssets>? imageAssets,
    String? fanId,
    String? influencerId,
    String? $__typename,
  }) => _res;

  interests(fn) => _res;

  CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> get fan =>
      CopyWith$Mutation$RegisterUser$registerUser$user$fan.stub(_res);

  imageAssets(fn) => _res;
}

class Mutation$RegisterUser$registerUser$user$interests {
  Mutation$RegisterUser$registerUser$user$interests({
    required this.id,
    this.name,
    this.displayName,
    this.description,
    this.cms_category_id,
    this.base64Icon,
    this.icon,
    this.active,
    this.$__typename = 'Interest',
  });

  factory Mutation$RegisterUser$registerUser$user$interests.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$name = json['name'];
    final l$displayName = json['displayName'];
    final l$description = json['description'];
    final l$cms_category_id = json['cms_category_id'];
    final l$base64Icon = json['base64Icon'];
    final l$icon = json['icon'];
    final l$active = json['active'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$user$interests(
      id: l$id as String,
      name: l$name as String?,
      displayName: l$displayName as String?,
      description: l$description as String?,
      cms_category_id: l$cms_category_id as String?,
      base64Icon: l$base64Icon as String?,
      icon: l$icon as String?,
      active: l$active as bool?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? name;

  final String? displayName;

  final String? description;

  final String? cms_category_id;

  final String? base64Icon;

  final String? icon;

  final bool? active;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$name = name;
    resultData['name'] = l$name;
    final l$displayName = displayName;
    resultData['displayName'] = l$displayName;
    final l$description = description;
    resultData['description'] = l$description;
    final l$cms_category_id = cms_category_id;
    resultData['cms_category_id'] = l$cms_category_id;
    final l$base64Icon = base64Icon;
    resultData['base64Icon'] = l$base64Icon;
    final l$icon = icon;
    resultData['icon'] = l$icon;
    final l$active = active;
    resultData['active'] = l$active;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$name = name;
    final l$displayName = displayName;
    final l$description = description;
    final l$cms_category_id = cms_category_id;
    final l$base64Icon = base64Icon;
    final l$icon = icon;
    final l$active = active;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$name,
      l$displayName,
      l$description,
      l$cms_category_id,
      l$base64Icon,
      l$icon,
      l$active,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$user$interests ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$displayName = displayName;
    final lOther$displayName = other.displayName;
    if (l$displayName != lOther$displayName) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (l$description != lOther$description) {
      return false;
    }
    final l$cms_category_id = cms_category_id;
    final lOther$cms_category_id = other.cms_category_id;
    if (l$cms_category_id != lOther$cms_category_id) {
      return false;
    }
    final l$base64Icon = base64Icon;
    final lOther$base64Icon = other.base64Icon;
    if (l$base64Icon != lOther$base64Icon) {
      return false;
    }
    final l$icon = icon;
    final lOther$icon = other.icon;
    if (l$icon != lOther$icon) {
      return false;
    }
    final l$active = active;
    final lOther$active = other.active;
    if (l$active != lOther$active) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser$user$interests
    on Mutation$RegisterUser$registerUser$user$interests {
  CopyWith$Mutation$RegisterUser$registerUser$user$interests<
    Mutation$RegisterUser$registerUser$user$interests
  >
  get copyWith => CopyWith$Mutation$RegisterUser$registerUser$user$interests(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$user$interests<
  TRes
> {
  factory CopyWith$Mutation$RegisterUser$registerUser$user$interests(
    Mutation$RegisterUser$registerUser$user$interests instance,
    TRes Function(Mutation$RegisterUser$registerUser$user$interests) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$user$interests;

  factory CopyWith$Mutation$RegisterUser$registerUser$user$interests.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$interests;

  TRes call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    String? icon,
    bool? active,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$user$interests<TRes>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$interests<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$user$interests(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$user$interests _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$user$interests) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? name = _undefined,
    Object? displayName = _undefined,
    Object? description = _undefined,
    Object? cms_category_id = _undefined,
    Object? base64Icon = _undefined,
    Object? icon = _undefined,
    Object? active = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$user$interests(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      name: name == _undefined ? _instance.name : (name as String?),
      displayName: displayName == _undefined
          ? _instance.displayName
          : (displayName as String?),
      description: description == _undefined
          ? _instance.description
          : (description as String?),
      cms_category_id: cms_category_id == _undefined
          ? _instance.cms_category_id
          : (cms_category_id as String?),
      base64Icon: base64Icon == _undefined
          ? _instance.base64Icon
          : (base64Icon as String?),
      icon: icon == _undefined ? _instance.icon : (icon as String?),
      active: active == _undefined ? _instance.active : (active as bool?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$interests<TRes>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$interests<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$interests(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cms_category_id,
    String? base64Icon,
    String? icon,
    bool? active,
    String? $__typename,
  }) => _res;
}

class Mutation$RegisterUser$registerUser$user$fan {
  Mutation$RegisterUser$registerUser$user$fan({
    required this.id,
    this.userId,
    this.name,
    this.username,
    this.status,
    this.profileImage,
    required this.imageAssets,
    this.$__typename = 'Fan',
  });

  factory Mutation$RegisterUser$registerUser$user$fan.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$name = json['name'];
    final l$username = json['username'];
    final l$status = json['status'];
    final l$profileImage = json['profileImage'];
    final l$imageAssets = json['imageAssets'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$user$fan(
      id: l$id as String,
      userId: l$userId as String?,
      name: l$name as String?,
      username: l$username as String?,
      status: l$status as String?,
      profileImage: l$profileImage as String?,
      imageAssets: (l$imageAssets as List<dynamic>)
          .map(
            (e) =>
                Mutation$RegisterUser$registerUser$user$fan$imageAssets.fromJson(
                  e as Map<String, dynamic>,
                ),
          )
          .toList(),
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? name;

  final String? username;

  final String? status;

  final String? profileImage;

  final List<Mutation$RegisterUser$registerUser$user$fan$imageAssets>
  imageAssets;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$name = name;
    resultData['name'] = l$name;
    final l$username = username;
    resultData['username'] = l$username;
    final l$status = status;
    resultData['status'] = l$status;
    final l$profileImage = profileImage;
    resultData['profileImage'] = l$profileImage;
    final l$imageAssets = imageAssets;
    resultData['imageAssets'] = l$imageAssets.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$name = name;
    final l$username = username;
    final l$status = status;
    final l$profileImage = profileImage;
    final l$imageAssets = imageAssets;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$name,
      l$username,
      l$status,
      l$profileImage,
      Object.hashAll(l$imageAssets.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$user$fan ||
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
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$username = username;
    final lOther$username = other.username;
    if (l$username != lOther$username) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$profileImage = profileImage;
    final lOther$profileImage = other.profileImage;
    if (l$profileImage != lOther$profileImage) {
      return false;
    }
    final l$imageAssets = imageAssets;
    final lOther$imageAssets = other.imageAssets;
    if (l$imageAssets.length != lOther$imageAssets.length) {
      return false;
    }
    for (var i = 0; i < l$imageAssets.length; i++) {
      final l$imageAssets$entry = l$imageAssets[i];
      final lOther$imageAssets$entry = lOther$imageAssets[i];
      if (l$imageAssets$entry != lOther$imageAssets$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RegisterUser$registerUser$user$fan
    on Mutation$RegisterUser$registerUser$user$fan {
  CopyWith$Mutation$RegisterUser$registerUser$user$fan<
    Mutation$RegisterUser$registerUser$user$fan
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUser$registerUser$user$fan(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> {
  factory CopyWith$Mutation$RegisterUser$registerUser$user$fan(
    Mutation$RegisterUser$registerUser$user$fan instance,
    TRes Function(Mutation$RegisterUser$registerUser$user$fan) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan;

  factory CopyWith$Mutation$RegisterUser$registerUser$user$fan.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan;

  TRes call({
    String? id,
    String? userId,
    String? name,
    String? username,
    String? status,
    String? profileImage,
    List<Mutation$RegisterUser$registerUser$user$fan$imageAssets>? imageAssets,
    String? $__typename,
  });
  TRes imageAssets(
    Iterable<Mutation$RegisterUser$registerUser$user$fan$imageAssets> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
          Mutation$RegisterUser$registerUser$user$fan$imageAssets
        >
      >,
    )
    fn,
  );
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$user$fan _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$user$fan) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? name = _undefined,
    Object? username = _undefined,
    Object? status = _undefined,
    Object? profileImage = _undefined,
    Object? imageAssets = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$user$fan(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      name: name == _undefined ? _instance.name : (name as String?),
      username: username == _undefined
          ? _instance.username
          : (username as String?),
      status: status == _undefined ? _instance.status : (status as String?),
      profileImage: profileImage == _undefined
          ? _instance.profileImage
          : (profileImage as String?),
      imageAssets: imageAssets == _undefined || imageAssets == null
          ? _instance.imageAssets
          : (imageAssets
                as List<
                  Mutation$RegisterUser$registerUser$user$fan$imageAssets
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes imageAssets(
    Iterable<Mutation$RegisterUser$registerUser$user$fan$imageAssets> Function(
      Iterable<
        CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
          Mutation$RegisterUser$registerUser$user$fan$imageAssets
        >
      >,
    )
    fn,
  ) => call(
    imageAssets: fn(
      _instance.imageAssets.map(
        (e) => CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$user$fan<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan(this._res);

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? name,
    String? username,
    String? status,
    String? profileImage,
    List<Mutation$RegisterUser$registerUser$user$fan$imageAssets>? imageAssets,
    String? $__typename,
  }) => _res;

  imageAssets(fn) => _res;
}

class Mutation$RegisterUser$registerUser$user$fan$imageAssets {
  Mutation$RegisterUser$registerUser$user$fan$imageAssets({
    required this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.contentType,
    this.$__typename = 'ImageAsset',
  });

  factory Mutation$RegisterUser$registerUser$user$fan$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$contentType = json['contentType'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$user$fan$imageAssets(
      id: l$id as String,
      userId: l$userId as String?,
      imageUrl: l$imageUrl as String?,
      imageType: l$imageType as String?,
      alt: l$alt as String?,
      originalFilename: l$originalFilename as String?,
      contentType: l$contentType as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String? contentType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    resultData['imageType'] = l$imageType;
    final l$alt = alt;
    resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    resultData['originalFilename'] = l$originalFilename;
    final l$contentType = contentType;
    resultData['contentType'] = l$contentType;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$imageUrl = imageUrl;
    final l$imageType = imageType;
    final l$alt = alt;
    final l$originalFilename = originalFilename;
    final l$contentType = contentType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$contentType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$user$fan$imageAssets ||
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
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
      return false;
    }
    final l$imageType = imageType;
    final lOther$imageType = other.imageType;
    if (l$imageType != lOther$imageType) {
      return false;
    }
    final l$alt = alt;
    final lOther$alt = other.alt;
    if (l$alt != lOther$alt) {
      return false;
    }
    final l$originalFilename = originalFilename;
    final lOther$originalFilename = other.originalFilename;
    if (l$originalFilename != lOther$originalFilename) {
      return false;
    }
    final l$contentType = contentType;
    final lOther$contentType = other.contentType;
    if (l$contentType != lOther$contentType) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser$user$fan$imageAssets
    on Mutation$RegisterUser$registerUser$user$fan$imageAssets {
  CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
    Mutation$RegisterUser$registerUser$user$fan$imageAssets
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
  TRes
> {
  factory CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets(
    Mutation$RegisterUser$registerUser$user$fan$imageAssets instance,
    TRes Function(Mutation$RegisterUser$registerUser$user$fan$imageAssets) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets;

  factory CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
  TRes
>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$user$fan$imageAssets _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$user$fan$imageAssets)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? contentType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$user$fan$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      imageType: imageType == _undefined
          ? _instance.imageType
          : (imageType as String?),
      alt: alt == _undefined ? _instance.alt : (alt as String?),
      originalFilename: originalFilename == _undefined
          ? _instance.originalFilename
          : (originalFilename as String?),
      contentType: contentType == _undefined
          ? _instance.contentType
          : (contentType as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets<
  TRes
>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$fan$imageAssets<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$fan$imageAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    String? $__typename,
  }) => _res;
}

class Mutation$RegisterUser$registerUser$user$imageAssets {
  Mutation$RegisterUser$registerUser$user$imageAssets({
    required this.id,
    this.userId,
    this.imageUrl,
    this.imageType,
    this.alt,
    this.originalFilename,
    this.$__typename = 'ImageAsset',
  });

  factory Mutation$RegisterUser$registerUser$user$imageAssets.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$userId = json['userId'];
    final l$imageUrl = json['imageUrl'];
    final l$imageType = json['imageType'];
    final l$alt = json['alt'];
    final l$originalFilename = json['originalFilename'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$user$imageAssets(
      id: l$id as String,
      userId: l$userId as String?,
      imageUrl: l$imageUrl as String?,
      imageType: l$imageType as String?,
      alt: l$alt as String?,
      originalFilename: l$originalFilename as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String? userId;

  final String? imageUrl;

  final String? imageType;

  final String? alt;

  final String? originalFilename;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$userId = userId;
    resultData['userId'] = l$userId;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
    final l$imageType = imageType;
    resultData['imageType'] = l$imageType;
    final l$alt = alt;
    resultData['alt'] = l$alt;
    final l$originalFilename = originalFilename;
    resultData['originalFilename'] = l$originalFilename;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$userId = userId;
    final l$imageUrl = imageUrl;
    final l$imageType = imageType;
    final l$alt = alt;
    final l$originalFilename = originalFilename;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$userId,
      l$imageUrl,
      l$imageType,
      l$alt,
      l$originalFilename,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$user$imageAssets ||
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
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
      return false;
    }
    final l$imageType = imageType;
    final lOther$imageType = other.imageType;
    if (l$imageType != lOther$imageType) {
      return false;
    }
    final l$alt = alt;
    final lOther$alt = other.alt;
    if (l$alt != lOther$alt) {
      return false;
    }
    final l$originalFilename = originalFilename;
    final lOther$originalFilename = other.originalFilename;
    if (l$originalFilename != lOther$originalFilename) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser$user$imageAssets
    on Mutation$RegisterUser$registerUser$user$imageAssets {
  CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<
    Mutation$RegisterUser$registerUser$user$imageAssets
  >
  get copyWith => CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<
  TRes
> {
  factory CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets(
    Mutation$RegisterUser$registerUser$user$imageAssets instance,
    TRes Function(Mutation$RegisterUser$registerUser$user$imageAssets) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$user$imageAssets;

  factory CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$imageAssets;

  TRes call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$user$imageAssets<TRes>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$user$imageAssets(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$user$imageAssets _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$user$imageAssets)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? userId = _undefined,
    Object? imageUrl = _undefined,
    Object? imageType = _undefined,
    Object? alt = _undefined,
    Object? originalFilename = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$user$imageAssets(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      userId: userId == _undefined ? _instance.userId : (userId as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      imageType: imageType == _undefined
          ? _instance.imageType
          : (imageType as String?),
      alt: alt == _undefined ? _instance.alt : (alt as String?),
      originalFilename: originalFilename == _undefined
          ? _instance.originalFilename
          : (originalFilename as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$imageAssets<
  TRes
>
    implements
        CopyWith$Mutation$RegisterUser$registerUser$user$imageAssets<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$user$imageAssets(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? $__typename,
  }) => _res;
}

class Mutation$RegisterUser$registerUser$credits {
  Mutation$RegisterUser$registerUser$credits({
    this.credits,
    this.currency,
    this.message,
    this.$__typename = 'UserCredits',
  });

  factory Mutation$RegisterUser$registerUser$credits.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$credits = json['credits'];
    final l$currency = json['currency'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUser$registerUser$credits(
      credits: l$credits as int?,
      currency: l$currency as String?,
      message: l$message as String?,
      $__typename: l$$__typename as String,
    );
  }

  final int? credits;

  final String? currency;

  final String? message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$credits = credits;
    resultData['credits'] = l$credits;
    final l$currency = currency;
    resultData['currency'] = l$currency;
    final l$message = message;
    resultData['message'] = l$message;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$credits = credits;
    final l$currency = currency;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$credits, l$currency, l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUser$registerUser$credits ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$credits = credits;
    final lOther$credits = other.credits;
    if (l$credits != lOther$credits) {
      return false;
    }
    final l$currency = currency;
    final lOther$currency = other.currency;
    if (l$currency != lOther$currency) {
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

extension UtilityExtension$Mutation$RegisterUser$registerUser$credits
    on Mutation$RegisterUser$registerUser$credits {
  CopyWith$Mutation$RegisterUser$registerUser$credits<
    Mutation$RegisterUser$registerUser$credits
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUser$registerUser$credits(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> {
  factory CopyWith$Mutation$RegisterUser$registerUser$credits(
    Mutation$RegisterUser$registerUser$credits instance,
    TRes Function(Mutation$RegisterUser$registerUser$credits) then,
  ) = _CopyWithImpl$Mutation$RegisterUser$registerUser$credits;

  factory CopyWith$Mutation$RegisterUser$registerUser$credits.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUser$registerUser$credits;

  TRes call({
    int? credits,
    String? currency,
    String? message,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RegisterUser$registerUser$credits<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> {
  _CopyWithImpl$Mutation$RegisterUser$registerUser$credits(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUser$registerUser$credits _instance;

  final TRes Function(Mutation$RegisterUser$registerUser$credits) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? credits = _undefined,
    Object? currency = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUser$registerUser$credits(
      credits: credits == _undefined ? _instance.credits : (credits as int?),
      currency: currency == _undefined
          ? _instance.currency
          : (currency as String?),
      message: message == _undefined ? _instance.message : (message as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUser$registerUser$credits<TRes>
    implements CopyWith$Mutation$RegisterUser$registerUser$credits<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUser$registerUser$credits(this._res);

  final TRes _res;

  call({
    int? credits,
    String? currency,
    String? message,
    String? $__typename,
  }) => _res;
}
