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
      profileImageTimestamp: json['profileImageTimestamp'] as String?,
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
      fan: json['fan'],
      influencer: json['influencer'],
      token: json['token'] as String?,
      refreshToken: json['refreshToken'] as String?,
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
      'profileImageTimestamp': instance.profileImageTimestamp,
      'ciamUserId': instance.ciamUserId,
      'chatExperience': instance.chatExperience,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'fanId': instance.fanId,
      'influencerId': instance.influencerId,
      'fan': instance.fan,
      'influencer': instance.influencer,
      'token': instance.token,
      'refreshToken': instance.refreshToken,
    };
