import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;
import 'package:http/http.dart';

class Variables$Mutation$UpdateProfileImage {
  factory Variables$Mutation$UpdateProfileImage({
    required MultipartFile profileImage,
  }) =>
      Variables$Mutation$UpdateProfileImage._({'profileImage': profileImage});

  Variables$Mutation$UpdateProfileImage._(this._$data);

  factory Variables$Mutation$UpdateProfileImage.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$profileImage = data['profileImage'];
    result$data['profileImage'] = l$profileImage as MultipartFile;
    return Variables$Mutation$UpdateProfileImage._(result$data);
  }

  Map<String, dynamic> _$data;

  MultipartFile get profileImage => _$data['profileImage'] as MultipartFile;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$profileImage = profileImage;
    result$data['profileImage'] = l$profileImage;
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateProfileImage<
    Variables$Mutation$UpdateProfileImage
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateProfileImage(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateProfileImage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$profileImage = profileImage;
    final lOther$profileImage = other.profileImage;
    if (l$profileImage != lOther$profileImage) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$profileImage = profileImage;
    return Object.hashAll([l$profileImage]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateProfileImage<TRes> {
  factory CopyWith$Variables$Mutation$UpdateProfileImage(
    Variables$Mutation$UpdateProfileImage instance,
    TRes Function(Variables$Mutation$UpdateProfileImage) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateProfileImage;

  factory CopyWith$Variables$Mutation$UpdateProfileImage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateProfileImage;

  TRes call({String? profileImage});
}

class _CopyWithImpl$Variables$Mutation$UpdateProfileImage<TRes>
    implements CopyWith$Variables$Mutation$UpdateProfileImage<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateProfileImage(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateProfileImage _instance;

  final TRes Function(Variables$Mutation$UpdateProfileImage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? profileImage = _undefined}) => _then(
    Variables$Mutation$UpdateProfileImage._({
      ..._instance._$data,
      if (profileImage != _undefined && profileImage != null)
        'profileImage': (profileImage as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateProfileImage<TRes>
    implements CopyWith$Variables$Mutation$UpdateProfileImage<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateProfileImage(this._res);

  final TRes _res;

  call({String? profileImage}) => _res;
}

class Mutation$UpdateProfileImage {
  Mutation$UpdateProfileImage({
    this.updateProfileImage,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateProfileImage.fromJson(Map<String, dynamic> json) {
    final l$updateProfileImage = json['updateProfileImage'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateProfileImage(
      updateProfileImage: l$updateProfileImage == null
          ? null
          : Mutation$UpdateProfileImage$updateProfileImage.fromJson(
              l$updateProfileImage as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$UpdateProfileImage$updateProfileImage? updateProfileImage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$updateProfileImage = updateProfileImage;
    resultData['updateProfileImage'] = l$updateProfileImage?.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$updateProfileImage = updateProfileImage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateProfileImage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateProfileImage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateProfileImage = updateProfileImage;
    final lOther$updateProfileImage = other.updateProfileImage;
    if (l$updateProfileImage != lOther$updateProfileImage) {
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

extension UtilityExtension$Mutation$UpdateProfileImage
    on Mutation$UpdateProfileImage {
  CopyWith$Mutation$UpdateProfileImage<Mutation$UpdateProfileImage>
  get copyWith => CopyWith$Mutation$UpdateProfileImage(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateProfileImage<TRes> {
  factory CopyWith$Mutation$UpdateProfileImage(
    Mutation$UpdateProfileImage instance,
    TRes Function(Mutation$UpdateProfileImage) then,
  ) = _CopyWithImpl$Mutation$UpdateProfileImage;

  factory CopyWith$Mutation$UpdateProfileImage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateProfileImage;

  TRes call({
    Mutation$UpdateProfileImage$updateProfileImage? updateProfileImage,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes>
  get updateProfileImage;
}

class _CopyWithImpl$Mutation$UpdateProfileImage<TRes>
    implements CopyWith$Mutation$UpdateProfileImage<TRes> {
  _CopyWithImpl$Mutation$UpdateProfileImage(this._instance, this._then);

  final Mutation$UpdateProfileImage _instance;

  final TRes Function(Mutation$UpdateProfileImage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateProfileImage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateProfileImage(
      updateProfileImage: updateProfileImage == _undefined
          ? _instance.updateProfileImage
          : (updateProfileImage
                as Mutation$UpdateProfileImage$updateProfileImage?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes>
  get updateProfileImage {
    final local$updateProfileImage = _instance.updateProfileImage;
    return local$updateProfileImage == null
        ? CopyWith$Mutation$UpdateProfileImage$updateProfileImage.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UpdateProfileImage$updateProfileImage(
            local$updateProfileImage,
            (e) => call(updateProfileImage: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateProfileImage<TRes>
    implements CopyWith$Mutation$UpdateProfileImage<TRes> {
  _CopyWithStubImpl$Mutation$UpdateProfileImage(this._res);

  final TRes _res;

  call({
    Mutation$UpdateProfileImage$updateProfileImage? updateProfileImage,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes>
  get updateProfileImage =>
      CopyWith$Mutation$UpdateProfileImage$updateProfileImage.stub(_res);
}

const documentNodeMutationUpdateProfileImage = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateProfileImage'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'profileImage')),
          type: NamedTypeNode(name: NameNode(value: 'Upload'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateProfileImage'),
            arguments: [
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
                  name: NameNode(value: 'imageUrl'),
                ),
                FieldNode(
                  name: NameNode(value: 'user'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'email'),
                      ),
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
                        name: NameNode(value: 'profileImagePath'),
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
Mutation$UpdateProfileImage _parserFn$Mutation$UpdateProfileImage(
  Map<String, dynamic> data,
) => Mutation$UpdateProfileImage.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateProfileImage =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateProfileImage?,
    );

class Options$Mutation$UpdateProfileImage
    extends graphql.MutationOptions<Mutation$UpdateProfileImage> {
  Options$Mutation$UpdateProfileImage({
    String? operationName,
    required Variables$Mutation$UpdateProfileImage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateProfileImage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateProfileImage? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateProfileImage>? update,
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
                     : _parserFn$Mutation$UpdateProfileImage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateProfileImage,
         parserFn: _parserFn$Mutation$UpdateProfileImage,
       );

  final OnMutationCompleted$Mutation$UpdateProfileImage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateProfileImage
    extends graphql.WatchQueryOptions<Mutation$UpdateProfileImage> {
  WatchOptions$Mutation$UpdateProfileImage({
    String? operationName,
    required Variables$Mutation$UpdateProfileImage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateProfileImage? typedOptimisticResult,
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
         document: documentNodeMutationUpdateProfileImage,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateProfileImage,
       );
}

extension ClientExtension$Mutation$UpdateProfileImage on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateProfileImage>>
  mutate$UpdateProfileImage(
    Options$Mutation$UpdateProfileImage options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$UpdateProfileImage>
  watchMutation$UpdateProfileImage(
    WatchOptions$Mutation$UpdateProfileImage options,
  ) => watchMutation(options);
}

class Mutation$UpdateProfileImage$HookResult {
  Mutation$UpdateProfileImage$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateProfileImage runMutation;

  final graphql.QueryResult<Mutation$UpdateProfileImage> result;
}

Mutation$UpdateProfileImage$HookResult useMutation$UpdateProfileImage([
  WidgetOptions$Mutation$UpdateProfileImage? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateProfileImage(),
  );
  return Mutation$UpdateProfileImage$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateProfileImage>
useWatchMutation$UpdateProfileImage(
  WatchOptions$Mutation$UpdateProfileImage options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateProfileImage
    extends graphql.MutationOptions<Mutation$UpdateProfileImage> {
  WidgetOptions$Mutation$UpdateProfileImage({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateProfileImage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateProfileImage? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateProfileImage>? update,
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
                     : _parserFn$Mutation$UpdateProfileImage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateProfileImage,
         parserFn: _parserFn$Mutation$UpdateProfileImage,
       );

  final OnMutationCompleted$Mutation$UpdateProfileImage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateProfileImage =
    graphql.MultiSourceResult<Mutation$UpdateProfileImage> Function(
      Variables$Mutation$UpdateProfileImage, {
      Object? optimisticResult,
      Mutation$UpdateProfileImage? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateProfileImage =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateProfileImage,
      graphql.QueryResult<Mutation$UpdateProfileImage>?,
    );

class Mutation$UpdateProfileImage$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateProfileImage> {
  Mutation$UpdateProfileImage$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateProfileImage? options,
    required Builder$Mutation$UpdateProfileImage builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateProfileImage(),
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

class Mutation$UpdateProfileImage$updateProfileImage {
  Mutation$UpdateProfileImage$updateProfileImage({
    this.success,
    this.message,
    this.imageUrl,
    this.user,
    this.$__typename = 'UpdateProfileImagePayload',
  });

  factory Mutation$UpdateProfileImage$updateProfileImage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$imageUrl = json['imageUrl'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateProfileImage$updateProfileImage(
      success: l$success as bool?,
      message: l$message as String?,
      imageUrl: l$imageUrl as String?,
      user: l$user == null
          ? null
          : Mutation$UpdateProfileImage$updateProfileImage$user.fromJson(
              l$user as Map<String, dynamic>,
            ),
      $__typename: l$$__typename as String,
    );
  }

  final bool? success;

  final String? message;

  final String? imageUrl;

  final Mutation$UpdateProfileImage$updateProfileImage$user? user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$imageUrl = imageUrl;
    resultData['imageUrl'] = l$imageUrl;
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
    final l$imageUrl = imageUrl;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$success,
      l$message,
      l$imageUrl,
      l$user,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateProfileImage$updateProfileImage ||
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
    final l$imageUrl = imageUrl;
    final lOther$imageUrl = other.imageUrl;
    if (l$imageUrl != lOther$imageUrl) {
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

extension UtilityExtension$Mutation$UpdateProfileImage$updateProfileImage
    on Mutation$UpdateProfileImage$updateProfileImage {
  CopyWith$Mutation$UpdateProfileImage$updateProfileImage<
    Mutation$UpdateProfileImage$updateProfileImage
  >
  get copyWith =>
      CopyWith$Mutation$UpdateProfileImage$updateProfileImage(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes> {
  factory CopyWith$Mutation$UpdateProfileImage$updateProfileImage(
    Mutation$UpdateProfileImage$updateProfileImage instance,
    TRes Function(Mutation$UpdateProfileImage$updateProfileImage) then,
  ) = _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage;

  factory CopyWith$Mutation$UpdateProfileImage$updateProfileImage.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage;

  TRes call({
    bool? success,
    String? message,
    String? imageUrl,
    Mutation$UpdateProfileImage$updateProfileImage$user? user,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<TRes> get user;
}

class _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage<TRes>
    implements CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes> {
  _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage(
    this._instance,
    this._then,
  );

  final Mutation$UpdateProfileImage$updateProfileImage _instance;

  final TRes Function(Mutation$UpdateProfileImage$updateProfileImage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? imageUrl = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateProfileImage$updateProfileImage(
      success: success == _undefined ? _instance.success : (success as bool?),
      message: message == _undefined ? _instance.message : (message as String?),
      imageUrl: imageUrl == _undefined
          ? _instance.imageUrl
          : (imageUrl as String?),
      user: user == _undefined
          ? _instance.user
          : (user as Mutation$UpdateProfileImage$updateProfileImage$user?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<TRes> get user {
    final local$user = _instance.user;
    return local$user == null
        ? CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user(
            local$user,
            (e) => call(user: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage<TRes>
    implements CopyWith$Mutation$UpdateProfileImage$updateProfileImage<TRes> {
  _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    String? imageUrl,
    Mutation$UpdateProfileImage$updateProfileImage$user? user,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<TRes> get user =>
      CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user.stub(_res);
}

class Mutation$UpdateProfileImage$updateProfileImage$user {
  Mutation$UpdateProfileImage$updateProfileImage$user({
    this.email,
    this.id,
    this.fullName,
    this.firstName,
    this.profileImagePath,
    this.$__typename = 'User',
  });

  factory Mutation$UpdateProfileImage$updateProfileImage$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$email = json['email'];
    final l$id = json['id'];
    final l$fullName = json['fullName'];
    final l$firstName = json['firstName'];
    final l$profileImagePath = json['profileImagePath'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateProfileImage$updateProfileImage$user(
      email: l$email as String?,
      id: l$id as String?,
      fullName: l$fullName as String?,
      firstName: l$firstName as String?,
      profileImagePath: l$profileImagePath as String?,
      $__typename: l$$__typename as String,
    );
  }

  final String? email;

  final String? id;

  final String? fullName;

  final String? firstName;

  final String? profileImagePath;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$email = email;
    resultData['email'] = l$email;
    final l$id = id;
    resultData['id'] = l$id;
    final l$fullName = fullName;
    resultData['fullName'] = l$fullName;
    final l$firstName = firstName;
    resultData['firstName'] = l$firstName;
    final l$profileImagePath = profileImagePath;
    resultData['profileImagePath'] = l$profileImagePath;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$id = id;
    final l$fullName = fullName;
    final l$firstName = firstName;
    final l$profileImagePath = profileImagePath;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$email,
      l$id,
      l$fullName,
      l$firstName,
      l$profileImagePath,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateProfileImage$updateProfileImage$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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
    final l$profileImagePath = profileImagePath;
    final lOther$profileImagePath = other.profileImagePath;
    if (l$profileImagePath != lOther$profileImagePath) {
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

extension UtilityExtension$Mutation$UpdateProfileImage$updateProfileImage$user
    on Mutation$UpdateProfileImage$updateProfileImage$user {
  CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<
    Mutation$UpdateProfileImage$updateProfileImage$user
  >
  get copyWith => CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<
  TRes
> {
  factory CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user(
    Mutation$UpdateProfileImage$updateProfileImage$user instance,
    TRes Function(Mutation$UpdateProfileImage$updateProfileImage$user) then,
  ) = _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage$user;

  factory CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage$user;

  TRes call({
    String? email,
    String? id,
    String? fullName,
    String? firstName,
    String? profileImagePath,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage$user<TRes>
    implements
        CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<TRes> {
  _CopyWithImpl$Mutation$UpdateProfileImage$updateProfileImage$user(
    this._instance,
    this._then,
  );

  final Mutation$UpdateProfileImage$updateProfileImage$user _instance;

  final TRes Function(Mutation$UpdateProfileImage$updateProfileImage$user)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? id = _undefined,
    Object? fullName = _undefined,
    Object? firstName = _undefined,
    Object? profileImagePath = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateProfileImage$updateProfileImage$user(
      email: email == _undefined ? _instance.email : (email as String?),
      id: id == _undefined ? _instance.id : (id as String?),
      fullName: fullName == _undefined
          ? _instance.fullName
          : (fullName as String?),
      firstName: firstName == _undefined
          ? _instance.firstName
          : (firstName as String?),
      profileImagePath: profileImagePath == _undefined
          ? _instance.profileImagePath
          : (profileImagePath as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage$user<
  TRes
>
    implements
        CopyWith$Mutation$UpdateProfileImage$updateProfileImage$user<TRes> {
  _CopyWithStubImpl$Mutation$UpdateProfileImage$updateProfileImage$user(
    this._res,
  );

  final TRes _res;

  call({
    String? email,
    String? id,
    String? fullName,
    String? firstName,
    String? profileImagePath,
    String? $__typename,
  }) => _res;
}
