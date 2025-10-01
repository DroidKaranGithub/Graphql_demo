// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_user_interests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateUserInterestsImpl _$$UpdateUserInterestsImplFromJson(
        Map<String, dynamic> json,) =>
    _$UpdateUserInterestsImpl(
      updateUserInterests: UpdateUserInterestsData.fromJson(
          json['updateUserInterests'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$UpdateUserInterestsImplToJson(
        _$UpdateUserInterestsImpl instance,) =>
    <String, dynamic>{
      'updateUserInterests': instance.updateUserInterests,
    };

_$UpdateUserInterestsDataImpl _$$UpdateUserInterestsDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$UpdateUserInterestsDataImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UpdateUserInterestsDataImplToJson(
        _$UpdateUserInterestsDataImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'user': instance.user,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      firstName: json['firstName'] as String,
      interests: (json['interests'] as List<dynamic>)
          .map((e) => Interest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullName': instance.fullName,
      'firstName': instance.firstName,
      'interests': instance.interests,
    };

_$InterestImpl _$$InterestImplFromJson(Map<String, dynamic> json) =>
    _$InterestImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      displayName: json['displayName'] as String,
      description: json['description'] as String,
      cmsCategoryId: json['cms_category_id'] as String,
      base64Icon: json['base64Icon'] as String?,
      icon: json['icon'] as String?,
      active: json['active'] as bool,
    );

Map<String, dynamic> _$$InterestImplToJson(_$InterestImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'displayName': instance.displayName,
      'description': instance.description,
      'cms_category_id': instance.cmsCategoryId,
      'base64Icon': instance.base64Icon,
      'icon': instance.icon,
      'active': instance.active,
    };
