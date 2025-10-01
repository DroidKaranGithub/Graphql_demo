// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'influencers_all_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InfluencersAllListResponseImpl _$$InfluencersAllListResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$InfluencersAllListResponseImpl(
      data: json['data'] == null
          ? null
          : InfluencersData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InfluencersAllListResponseImplToJson(
        _$InfluencersAllListResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$InfluencersDataImpl _$$InfluencersDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$InfluencersDataImpl(
      getInfluencers: (json['getInfluencers'] as List<dynamic>?)
          ?.map((e) => Influencer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InfluencersDataImplToJson(
        _$InfluencersDataImpl instance,) =>
    <String, dynamic>{
      'getInfluencers': instance.getInfluencers,
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      user: json['user'] == null
          ? null
          : AppUser.fromJson(json['user'] as Map<String, dynamic>),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      displayName: json['displayName'] as String?,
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
      isLiked: json['is_liked'] as bool?,
      socialMediaLinks: (json['socialMediaLinks'] as List<dynamic>?)
          ?.map((e) => SocialMediaLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
      videoAssets: (json['videoAssets'] as List<dynamic>?)
          ?.map((e) => VideoAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InfluencerImplToJson(_$InfluencerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'user': instance.user,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'username': instance.username,
      'phoneNumber': instance.phoneNumber,
      'displayName': instance.displayName,
      'bio': instance.bio,
      'isVerified': instance.isVerified,
      'status': instance.status,
      'agencyId': instance.agencyId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'is_liked': instance.isLiked,
      'socialMediaLinks': instance.socialMediaLinks,
      'imageAssets': instance.imageAssets,
      'videoAssets': instance.videoAssets,
    };

_$AppUserImpl _$$AppUserImplFromJson(Map<String, dynamic> json) =>
    _$AppUserImpl(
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
      interests: (json['interests'] as List<dynamic>?)
          ?.map((e) => Interest.fromJson(e as Map<String, dynamic>))
          .toList(),
      chatExperience: json['chatExperience'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      fan: json['fan'],
      influencer: json['influencer'],
      imageAssets: json['imageAssets'],
    );

Map<String, dynamic> _$$AppUserImplToJson(_$AppUserImpl instance) =>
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
      'interests': instance.interests,
      'chatExperience': instance.chatExperience,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'fan': instance.fan,
      'influencer': instance.influencer,
      'imageAssets': instance.imageAssets,
    };

_$InterestImpl _$$InterestImplFromJson(Map<String, dynamic> json) =>
    _$InterestImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      displayName: json['displayName'] as String?,
      description: json['description'] as String?,
      cmsCategoryId: json['cmsCategoryId'] as String?,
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
      'cmsCategoryId': instance.cmsCategoryId,
      'base64Icon': instance.base64Icon,
      'icon': instance.icon,
      'active': instance.active,
    };

_$SocialMediaLinkImpl _$$SocialMediaLinkImplFromJson(
        Map<String, dynamic> json,) =>
    _$SocialMediaLinkImpl(
      id: json['id'] as String?,
      influencerId: json['influencerId'] as String?,
      platform: json['platform'] as String?,
      linkOrHandler: json['linkOrHandler'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SocialMediaLinkImplToJson(
        _$SocialMediaLinkImpl instance,) =>
    <String, dynamic>{
      'id': instance.id,
      'influencerId': instance.influencerId,
      'platform': instance.platform,
      'linkOrHandler': instance.linkOrHandler,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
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
      variants: (json['variants'] as List<dynamic>?)
          ?.map((e) => ImageVariant.fromJson(e as Map<String, dynamic>))
          .toList(),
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
      'variants': instance.variants,
      'uploadedAt': instance.uploadedAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$ImageVariantImpl _$$ImageVariantImplFromJson(Map<String, dynamic> json) =>
    _$ImageVariantImpl(
      assetId: json['assetId'] as String?,
      label: json['label'] as String?,
      format: json['format'] as String?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      quality: (json['quality'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      blobPath: json['blobPath'] as String?,
    );

Map<String, dynamic> _$$ImageVariantImplToJson(_$ImageVariantImpl instance) =>
    <String, dynamic>{
      'assetId': instance.assetId,
      'label': instance.label,
      'format': instance.format,
      'width': instance.width,
      'height': instance.height,
      'quality': instance.quality,
      'size': instance.size,
      'blobPath': instance.blobPath,
    };

_$VideoAssetImpl _$$VideoAssetImplFromJson(Map<String, dynamic> json) =>
    _$VideoAssetImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      videoUrl: json['videoUrl'] as String?,
      videoType: json['videoType'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$VideoAssetImplToJson(_$VideoAssetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'videoUrl': instance.videoUrl,
      'videoType': instance.videoType,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
