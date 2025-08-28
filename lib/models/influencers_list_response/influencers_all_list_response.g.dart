// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'influencers_all_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetInfluencersAllListResponseImpl
    _$$GetInfluencersAllListResponseImplFromJson(Map<String, dynamic> json) =>
        _$GetInfluencersAllListResponseImpl(
          data: json['data'] == null
              ? null
              : GetInfluencersAllListData.fromJson(
                  json['data'] as Map<String, dynamic>,),
        );

Map<String, dynamic> _$$GetInfluencersAllListResponseImplToJson(
        _$GetInfluencersAllListResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
    };

_$GetInfluencersAllListDataImpl _$$GetInfluencersAllListDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetInfluencersAllListDataImpl(
      getInfluencers: (json['getInfluencers'] as List<dynamic>?)
          ?.map((e) => Influencer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetInfluencersAllListDataImplToJson(
        _$GetInfluencersAllListDataImpl instance,) =>
    <String, dynamic>{
      'getInfluencers':
          instance.getInfluencers?.map((e) => e.toJson()).toList(),
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      displayName: json['displayName'] as String?,
      profilePicture: json['profilePicture'] as String?,
      bio: json['bio'] as String?,
      isVerified: json['isVerified'] as bool?,
      status: json['status'] as String?,
      agencyId: json['agencyId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      displayImage: json['displayImage'] as String?,
      isLiked: json['is_liked'] as bool?,
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
      categories: json['categories'] as List<dynamic>?,
      user: json['user'] == null
          ? null
          : InfluencerUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InfluencerImplToJson(_$InfluencerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'username': instance.username,
      'phoneNumber': instance.phoneNumber,
      'displayName': instance.displayName,
      'profilePicture': instance.profilePicture,
      'bio': instance.bio,
      'isVerified': instance.isVerified,
      'status': instance.status,
      'agencyId': instance.agencyId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'displayImage': instance.displayImage,
      'is_liked': instance.isLiked,
      'imageAssets': instance.imageAssets?.map((e) => e.toJson()).toList(),
      'categories': instance.categories,
      'user': instance.user?.toJson(),
    };

_$ImageAssetImpl _$$ImageAssetImplFromJson(Map<String, dynamic> json) =>
    _$ImageAssetImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      imageUrl: json['imageUrl'] as String?,
      imageType: json['imageType'] as String?,
      alt: json['alt'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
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
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$InfluencerUserImpl _$$InfluencerUserImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerUserImpl(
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
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$InfluencerUserImplToJson(
        _$InfluencerUserImpl instance,) =>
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
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
