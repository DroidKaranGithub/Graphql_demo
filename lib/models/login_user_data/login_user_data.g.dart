// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_user_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginUserDataImpl _$$LoginUserDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginUserDataImpl(
      id: json['id'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      userType: json['userType'] as String?,
      status: json['status'] as String?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      isPhoneNumberVerified: json['isPhoneNumberVerified'] as bool?,
      isTwoFactorEnabled: json['isTwoFactorEnabled'] as bool?,
      profileImagePath: json['profileImagePath'] as String?,
      profileImageTimestamp: json['profileImageTimestamp'] == null
          ? null
          : DateTime.parse(json['profileImageTimestamp'] as String),
      ciamUserId: json['ciamUserId'] as String?,
      chatExperience: json['chatExperience'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      fanId: json['fanId'] as String?,
      influencerId: json['influencerId'] as String?,
      fan: json['fan'] as Map<String, dynamic>?,
      influencer: json['influencer'] as Map<String, dynamic>?,
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
      interests: (json['interests'] as List<dynamic>?)
          ?.map((e) => Interest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$LoginUserDataImplToJson(_$LoginUserDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'fullName': instance.fullName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'userType': instance.userType,
      'status': instance.status,
      'isEmailVerified': instance.isEmailVerified,
      'isPhoneNumberVerified': instance.isPhoneNumberVerified,
      'isTwoFactorEnabled': instance.isTwoFactorEnabled,
      'profileImagePath': instance.profileImagePath,
      'profileImageTimestamp':
          instance.profileImageTimestamp?.toIso8601String(),
      'ciamUserId': instance.ciamUserId,
      'chatExperience': instance.chatExperience,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'fanId': instance.fanId,
      'influencerId': instance.influencerId,
      'fan': instance.fan,
      'influencer': instance.influencer,
      'imageAssets': instance.imageAssets,
      'interests': instance.interests,
    };

_$ImageAssetImpl _$$ImageAssetImplFromJson(Map<String, dynamic> json) =>
    _$ImageAssetImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      imageUrl: json['imageUrl'] as String?,
      imageType: json['imageType'] as String?,
      alt: json['alt'] as String?,
      originalFilename: json['originalFilename'] as String?,
      contentType: json['contentType'] as String?,
      uploadedAt: json['uploadedAt'] == null
          ? null
          : DateTime.parse(json['uploadedAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ImageAssetImplToJson(_$ImageAssetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'imageUrl': instance.imageUrl,
      'imageType': instance.imageType,
      'alt': instance.alt,
      'originalFilename': instance.originalFilename,
      'contentType': instance.contentType,
      'uploadedAt': instance.uploadedAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$InterestImpl _$$InterestImplFromJson(Map<String, dynamic> json) =>
    _$InterestImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      displayName: json['displayName'] as String?,
      description: json['description'] as String?,
      cmsCategoryId: json['cms_category_id'] as String?,
      base64Icon: json['base64Icon'] as String?,
      icon: json['icon'] as String?,
      active: json['active'] as bool?,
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
