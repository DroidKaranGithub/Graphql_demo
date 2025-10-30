import 'dart:async';

import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_avatar_connex/features/signup/graphql_schema/schema.graphql.dart';
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$RegisterUserDevice {
  factory Variables$Mutation$RegisterUserDevice({
    required String deviceId,
    required Enum$DeviceType deviceType,
  }) => Variables$Mutation$RegisterUserDevice._({
    'deviceId': deviceId,
    'deviceType': deviceType,
  });

  Variables$Mutation$RegisterUserDevice._(this._$data);

  factory Variables$Mutation$RegisterUserDevice.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deviceId = data['deviceId'];
    result$data['deviceId'] = l$deviceId as String;
    final l$deviceType = data['deviceType'];
    result$data['deviceType'] = fromJson$Enum$DeviceType(
      l$deviceType as String,
    );
    return Variables$Mutation$RegisterUserDevice._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deviceId => _$data['deviceId'] as String;

  Enum$DeviceType get deviceType => _$data['deviceType'] as Enum$DeviceType;

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deviceId = deviceId;
    result$data['deviceId'] = l$deviceId;
    final l$deviceType = deviceType;
    result$data['deviceType'] = toJson$Enum$DeviceType(l$deviceType);
    return result$data;
  }

  CopyWith$Variables$Mutation$RegisterUserDevice<
    Variables$Mutation$RegisterUserDevice
  >
  get copyWith =>
      CopyWith$Variables$Mutation$RegisterUserDevice(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$RegisterUserDevice ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deviceId = deviceId;
    final lOther$deviceId = other.deviceId;
    if (l$deviceId != lOther$deviceId) {
      return false;
    }
    final l$deviceType = deviceType;
    final lOther$deviceType = other.deviceType;
    if (l$deviceType != lOther$deviceType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deviceId = deviceId;
    final l$deviceType = deviceType;
    return Object.hashAll([l$deviceId, l$deviceType]);
  }
}

abstract class CopyWith$Variables$Mutation$RegisterUserDevice<TRes> {
  factory CopyWith$Variables$Mutation$RegisterUserDevice(
    Variables$Mutation$RegisterUserDevice instance,
    TRes Function(Variables$Mutation$RegisterUserDevice) then,
  ) = _CopyWithImpl$Variables$Mutation$RegisterUserDevice;

  factory CopyWith$Variables$Mutation$RegisterUserDevice.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$RegisterUserDevice;

  TRes call({String? deviceId, Enum$DeviceType? deviceType});
}

class _CopyWithImpl$Variables$Mutation$RegisterUserDevice<TRes>
    implements CopyWith$Variables$Mutation$RegisterUserDevice<TRes> {
  _CopyWithImpl$Variables$Mutation$RegisterUserDevice(
    this._instance,
    this._then,
  );

  final Variables$Mutation$RegisterUserDevice _instance;

  final TRes Function(Variables$Mutation$RegisterUserDevice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deviceId = _undefined, Object? deviceType = _undefined}) =>
      _then(
        Variables$Mutation$RegisterUserDevice._({
          ..._instance._$data,
          if (deviceId != _undefined && deviceId != null)
            'deviceId': (deviceId as String),
          if (deviceType != _undefined && deviceType != null)
            'deviceType': (deviceType as Enum$DeviceType),
        }),
      );
}

class _CopyWithStubImpl$Variables$Mutation$RegisterUserDevice<TRes>
    implements CopyWith$Variables$Mutation$RegisterUserDevice<TRes> {
  _CopyWithStubImpl$Variables$Mutation$RegisterUserDevice(this._res);

  final TRes _res;

  call({String? deviceId, Enum$DeviceType? deviceType}) => _res;
}

class Mutation$RegisterUserDevice {
  Mutation$RegisterUserDevice({
    required this.registerUserDevice,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RegisterUserDevice.fromJson(Map<String, dynamic> json) {
    final l$registerUserDevice = json['registerUserDevice'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUserDevice(
      registerUserDevice:
          Mutation$RegisterUserDevice$registerUserDevice.fromJson(
            l$registerUserDevice as Map<String, dynamic>,
          ),
      $__typename: l$$__typename as String,
    );
  }

  final Mutation$RegisterUserDevice$registerUserDevice registerUserDevice;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$registerUserDevice = registerUserDevice;
    resultData['registerUserDevice'] = l$registerUserDevice.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$registerUserDevice = registerUserDevice;
    final l$$__typename = $__typename;
    return Object.hashAll([l$registerUserDevice, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUserDevice ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$registerUserDevice = registerUserDevice;
    final lOther$registerUserDevice = other.registerUserDevice;
    if (l$registerUserDevice != lOther$registerUserDevice) {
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

extension UtilityExtension$Mutation$RegisterUserDevice
    on Mutation$RegisterUserDevice {
  CopyWith$Mutation$RegisterUserDevice<Mutation$RegisterUserDevice>
  get copyWith => CopyWith$Mutation$RegisterUserDevice(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUserDevice<TRes> {
  factory CopyWith$Mutation$RegisterUserDevice(
    Mutation$RegisterUserDevice instance,
    TRes Function(Mutation$RegisterUserDevice) then,
  ) = _CopyWithImpl$Mutation$RegisterUserDevice;

  factory CopyWith$Mutation$RegisterUserDevice.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RegisterUserDevice;

  TRes call({
    Mutation$RegisterUserDevice$registerUserDevice? registerUserDevice,
    String? $__typename,
  });
  CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes>
  get registerUserDevice;
}

class _CopyWithImpl$Mutation$RegisterUserDevice<TRes>
    implements CopyWith$Mutation$RegisterUserDevice<TRes> {
  _CopyWithImpl$Mutation$RegisterUserDevice(this._instance, this._then);

  final Mutation$RegisterUserDevice _instance;

  final TRes Function(Mutation$RegisterUserDevice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? registerUserDevice = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUserDevice(
      registerUserDevice:
          registerUserDevice == _undefined || registerUserDevice == null
          ? _instance.registerUserDevice
          : (registerUserDevice
                as Mutation$RegisterUserDevice$registerUserDevice),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes>
  get registerUserDevice {
    final local$registerUserDevice = _instance.registerUserDevice;
    return CopyWith$Mutation$RegisterUserDevice$registerUserDevice(
      local$registerUserDevice,
      (e) => call(registerUserDevice: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RegisterUserDevice<TRes>
    implements CopyWith$Mutation$RegisterUserDevice<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUserDevice(this._res);

  final TRes _res;

  call({
    Mutation$RegisterUserDevice$registerUserDevice? registerUserDevice,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes>
  get registerUserDevice =>
      CopyWith$Mutation$RegisterUserDevice$registerUserDevice.stub(_res);
}

const documentNodeMutationRegisterUserDevice = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RegisterUserDevice'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'deviceId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'deviceType')),
          type: NamedTypeNode(
            name: NameNode(value: 'DeviceType'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
        ),
      ],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'registerUserDevice'),
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'deviceId'),
                value: VariableNode(name: NameNode(value: 'deviceId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'deviceType'),
                value: VariableNode(name: NameNode(value: 'deviceType')),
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
                  name: NameNode(value: 'device'),
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'ciamUserId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'deviceId'),
                      ),
                      FieldNode(
                        name: NameNode(value: 'deviceType'),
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
Mutation$RegisterUserDevice _parserFn$Mutation$RegisterUserDevice(
  Map<String, dynamic> data,
) => Mutation$RegisterUserDevice.fromJson(data);
typedef OnMutationCompleted$Mutation$RegisterUserDevice =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$RegisterUserDevice?,
    );

class Options$Mutation$RegisterUserDevice
    extends graphql.MutationOptions<Mutation$RegisterUserDevice> {
  Options$Mutation$RegisterUserDevice({
    String? operationName,
    required Variables$Mutation$RegisterUserDevice variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUserDevice? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RegisterUserDevice? onCompleted,
    graphql.OnMutationUpdate<Mutation$RegisterUserDevice>? update,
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
                     : _parserFn$Mutation$RegisterUserDevice(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegisterUserDevice,
         parserFn: _parserFn$Mutation$RegisterUserDevice,
       );

  final OnMutationCompleted$Mutation$RegisterUserDevice? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RegisterUserDevice
    extends graphql.WatchQueryOptions<Mutation$RegisterUserDevice> {
  WatchOptions$Mutation$RegisterUserDevice({
    String? operationName,
    required Variables$Mutation$RegisterUserDevice variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUserDevice? typedOptimisticResult,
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
         document: documentNodeMutationRegisterUserDevice,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RegisterUserDevice,
       );
}

extension ClientExtension$Mutation$RegisterUserDevice on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RegisterUserDevice>>
  mutate$RegisterUserDevice(
    Options$Mutation$RegisterUserDevice options,
  ) async => mutate(options);

  graphql.ObservableQuery<Mutation$RegisterUserDevice>
  watchMutation$RegisterUserDevice(
    WatchOptions$Mutation$RegisterUserDevice options,
  ) => watchMutation(options);
}

class Mutation$RegisterUserDevice$HookResult {
  Mutation$RegisterUserDevice$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$RegisterUserDevice runMutation;

  final graphql.QueryResult<Mutation$RegisterUserDevice> result;
}

Mutation$RegisterUserDevice$HookResult useMutation$RegisterUserDevice([
  WidgetOptions$Mutation$RegisterUserDevice? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$RegisterUserDevice(),
  );
  return Mutation$RegisterUserDevice$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$RegisterUserDevice>
useWatchMutation$RegisterUserDevice(
  WatchOptions$Mutation$RegisterUserDevice options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$RegisterUserDevice
    extends graphql.MutationOptions<Mutation$RegisterUserDevice> {
  WidgetOptions$Mutation$RegisterUserDevice({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RegisterUserDevice? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RegisterUserDevice? onCompleted,
    graphql.OnMutationUpdate<Mutation$RegisterUserDevice>? update,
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
                     : _parserFn$Mutation$RegisterUserDevice(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegisterUserDevice,
         parserFn: _parserFn$Mutation$RegisterUserDevice,
       );

  final OnMutationCompleted$Mutation$RegisterUserDevice? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$RegisterUserDevice =
    graphql.MultiSourceResult<Mutation$RegisterUserDevice> Function(
      Variables$Mutation$RegisterUserDevice, {
      Object? optimisticResult,
      Mutation$RegisterUserDevice? typedOptimisticResult,
    });
typedef Builder$Mutation$RegisterUserDevice =
    widgets.Widget Function(
      RunMutation$Mutation$RegisterUserDevice,
      graphql.QueryResult<Mutation$RegisterUserDevice>?,
    );

class Mutation$RegisterUserDevice$Widget
    extends graphql_flutter.Mutation<Mutation$RegisterUserDevice> {
  Mutation$RegisterUserDevice$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$RegisterUserDevice? options,
    required Builder$Mutation$RegisterUserDevice builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$RegisterUserDevice(),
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

class Mutation$RegisterUserDevice$registerUserDevice {
  Mutation$RegisterUserDevice$registerUserDevice({
    required this.success,
    required this.message,
    required this.device,
    this.$__typename = 'RegisterUserDevicePayload',
  });

  factory Mutation$RegisterUserDevice$registerUserDevice.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$success = json['success'];
    final l$message = json['message'];
    final l$device = json['device'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUserDevice$registerUserDevice(
      success: l$success as bool,
      message: l$message as String,
      device: Mutation$RegisterUserDevice$registerUserDevice$device.fromJson(
        l$device as Map<String, dynamic>,
      ),
      $__typename: l$$__typename as String,
    );
  }

  final bool success;

  final String message;

  final Mutation$RegisterUserDevice$registerUserDevice$device device;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$success = success;
    resultData['success'] = l$success;
    final l$message = message;
    resultData['message'] = l$message;
    final l$device = device;
    resultData['device'] = l$device.toJson();
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$success = success;
    final l$message = message;
    final l$device = device;
    final l$$__typename = $__typename;
    return Object.hashAll([l$success, l$message, l$device, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUserDevice$registerUserDevice ||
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
    final l$device = device;
    final lOther$device = other.device;
    if (l$device != lOther$device) {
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

extension UtilityExtension$Mutation$RegisterUserDevice$registerUserDevice
    on Mutation$RegisterUserDevice$registerUserDevice {
  CopyWith$Mutation$RegisterUserDevice$registerUserDevice<
    Mutation$RegisterUserDevice$registerUserDevice
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUserDevice$registerUserDevice(this, (i) => i);
}

abstract class CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes> {
  factory CopyWith$Mutation$RegisterUserDevice$registerUserDevice(
    Mutation$RegisterUserDevice$registerUserDevice instance,
    TRes Function(Mutation$RegisterUserDevice$registerUserDevice) then,
  ) = _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice;

  factory CopyWith$Mutation$RegisterUserDevice$registerUserDevice.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice;

  TRes call({
    bool? success,
    String? message,
    Mutation$RegisterUserDevice$registerUserDevice$device? device,
    String? $__typename,
  });
  CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<TRes>
  get device;
}

class _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice<TRes>
    implements CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes> {
  _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUserDevice$registerUserDevice _instance;

  final TRes Function(Mutation$RegisterUserDevice$registerUserDevice) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? success = _undefined,
    Object? message = _undefined,
    Object? device = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUserDevice$registerUserDevice(
      success: success == _undefined || success == null
          ? _instance.success
          : (success as bool),
      message: message == _undefined || message == null
          ? _instance.message
          : (message as String),
      device: device == _undefined || device == null
          ? _instance.device
          : (device as Mutation$RegisterUserDevice$registerUserDevice$device),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<TRes>
  get device {
    final local$device = _instance.device;
    return CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device(
      local$device,
      (e) => call(device: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice<TRes>
    implements CopyWith$Mutation$RegisterUserDevice$registerUserDevice<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice(this._res);

  final TRes _res;

  call({
    bool? success,
    String? message,
    Mutation$RegisterUserDevice$registerUserDevice$device? device,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<TRes>
  get device =>
      CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device.stub(_res);
}

class Mutation$RegisterUserDevice$registerUserDevice$device {
  Mutation$RegisterUserDevice$registerUserDevice$device({
    required this.id,
    required this.ciamUserId,
    required this.deviceId,
    required this.deviceType,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'Device',
  });

  factory Mutation$RegisterUserDevice$registerUserDevice$device.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$ciamUserId = json['ciamUserId'];
    final l$deviceId = json['deviceId'];
    final l$deviceType = json['deviceType'];
    final l$status = json['status'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Mutation$RegisterUserDevice$registerUserDevice$device(
      id: l$id as String,
      ciamUserId: l$ciamUserId as String,
      deviceId: l$deviceId as String,
      deviceType: fromJson$Enum$DeviceType(l$deviceType as String),
      status: l$status as String,
      createdAt: l$createdAt as String,
      updatedAt: l$updatedAt as String,
      $__typename: l$$__typename as String,
    );
  }

  final String id;

  final String ciamUserId;

  final String deviceId;

  final Enum$DeviceType deviceType;

  final String status;

  final String createdAt;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final resultData = <String, dynamic>{};
    final l$id = id;
    resultData['id'] = l$id;
    final l$ciamUserId = ciamUserId;
    resultData['ciamUserId'] = l$ciamUserId;
    final l$deviceId = deviceId;
    resultData['deviceId'] = l$deviceId;
    final l$deviceType = deviceType;
    resultData['deviceType'] = toJson$Enum$DeviceType(l$deviceType);
    final l$status = status;
    resultData['status'] = l$status;
    final l$createdAt = createdAt;
    resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    resultData['__typename'] = l$$__typename;
    return resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$ciamUserId = ciamUserId;
    final l$deviceId = deviceId;
    final l$deviceType = deviceType;
    final l$status = status;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$ciamUserId,
      l$deviceId,
      l$deviceType,
      l$status,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RegisterUserDevice$registerUserDevice$device ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$ciamUserId = ciamUserId;
    final lOther$ciamUserId = other.ciamUserId;
    if (l$ciamUserId != lOther$ciamUserId) {
      return false;
    }
    final l$deviceId = deviceId;
    final lOther$deviceId = other.deviceId;
    if (l$deviceId != lOther$deviceId) {
      return false;
    }
    final l$deviceType = deviceType;
    final lOther$deviceType = other.deviceType;
    if (l$deviceType != lOther$deviceType) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$RegisterUserDevice$registerUserDevice$device
    on Mutation$RegisterUserDevice$registerUserDevice$device {
  CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<
    Mutation$RegisterUserDevice$registerUserDevice$device
  >
  get copyWith =>
      CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<
  TRes
> {
  factory CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device(
    Mutation$RegisterUserDevice$registerUserDevice$device instance,
    TRes Function(Mutation$RegisterUserDevice$registerUserDevice$device) then,
  ) = _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice$device;

  factory CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice$device;

  TRes call({
    String? id,
    String? ciamUserId,
    String? deviceId,
    Enum$DeviceType? deviceType,
    String? status,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice$device<TRes>
    implements
        CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<TRes> {
  _CopyWithImpl$Mutation$RegisterUserDevice$registerUserDevice$device(
    this._instance,
    this._then,
  );

  final Mutation$RegisterUserDevice$registerUserDevice$device _instance;

  final TRes Function(Mutation$RegisterUserDevice$registerUserDevice$device)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? ciamUserId = _undefined,
    Object? deviceId = _undefined,
    Object? deviceType = _undefined,
    Object? status = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RegisterUserDevice$registerUserDevice$device(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      ciamUserId: ciamUserId == _undefined || ciamUserId == null
          ? _instance.ciamUserId
          : (ciamUserId as String),
      deviceId: deviceId == _undefined || deviceId == null
          ? _instance.deviceId
          : (deviceId as String),
      deviceType: deviceType == _undefined || deviceType == null
          ? _instance.deviceType
          : (deviceType as Enum$DeviceType),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice$device<
  TRes
>
    implements
        CopyWith$Mutation$RegisterUserDevice$registerUserDevice$device<TRes> {
  _CopyWithStubImpl$Mutation$RegisterUserDevice$registerUserDevice$device(
    this._res,
  );

  final TRes _res;

  call({
    String? id,
    String? ciamUserId,
    String? deviceId,
    Enum$DeviceType? deviceType,
    String? status,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
