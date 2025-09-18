// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_user_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginUserDataImpl _$$LoginUserDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginUserDataImpl(
      data: json['data'] == null
          ? null
          : LoginData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LoginUserDataImplToJson(_$LoginUserDataImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$LoginDataImpl _$$LoginDataImplFromJson(Map<String, dynamic> json) =>
    _$LoginDataImpl(
      me: json['me'] == null
          ? null
          : Me.fromJson(json['me'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LoginDataImplToJson(_$LoginDataImpl instance) =>
    <String, dynamic>{
      'me': instance.me,
    };

_$MeImpl _$$MeImplFromJson(Map<String, dynamic> json) => _$MeImpl(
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
      interests: json['interests'] as List<dynamic>?,
      chatExperience: json['chatExperience'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      fan: json['fan'],
      influencer: json['influencer'],
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MeImplToJson(_$MeImpl instance) => <String, dynamic>{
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
      'interests': instance.interests,
      'chatExperience': instance.chatExperience,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'fan': instance.fan,
      'influencer': instance.influencer,
      'imageAssets': instance.imageAssets,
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
