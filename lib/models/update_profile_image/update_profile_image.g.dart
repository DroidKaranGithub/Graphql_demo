// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_image.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateProfileImageGqlResponseImpl
    _$$UpdateProfileImageGqlResponseImplFromJson(Map<String, dynamic> json) =>
        _$UpdateProfileImageGqlResponseImpl(
          data: UpdateProfileImageData.fromJson(
              json['data'] as Map<String, dynamic>,),
        );

Map<String, dynamic> _$$UpdateProfileImageGqlResponseImplToJson(
        _$UpdateProfileImageGqlResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$UpdateProfileImageDataImpl _$$UpdateProfileImageDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$UpdateProfileImageDataImpl(
      updateProfileImage: UpdateProfileImage.fromJson(
          json['updateProfileImage'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$UpdateProfileImageDataImplToJson(
        _$UpdateProfileImageDataImpl instance,) =>
    <String, dynamic>{
      'updateProfileImage': instance.updateProfileImage,
    };

_$UpdateProfileImageImpl _$$UpdateProfileImageImplFromJson(
        Map<String, dynamic> json,) =>
    _$UpdateProfileImageImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      imageUrl: json['imageUrl'] as String?,
      user: json['user'] == null
          ? null
          : UpdateProfileImageUser.fromJson(
              json['user'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$UpdateProfileImageImplToJson(
        _$UpdateProfileImageImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'imageUrl': instance.imageUrl,
      'user': instance.user,
    };

_$UpdateProfileImageUserImpl _$$UpdateProfileImageUserImplFromJson(
        Map<String, dynamic> json,) =>
    _$UpdateProfileImageUserImpl(
      profileImagePath: json['profileImagePath'] as String?,
      profileImageTimestamp: json['profileImageTimestamp'] == null
          ? null
          : DateTime.parse(json['profileImageTimestamp'] as String),
    );

Map<String, dynamic> _$$UpdateProfileImageUserImplToJson(
        _$UpdateProfileImageUserImpl instance,) =>
    <String, dynamic>{
      'profileImagePath': instance.profileImagePath,
      'profileImageTimestamp':
          instance.profileImageTimestamp?.toIso8601String(),
    };
