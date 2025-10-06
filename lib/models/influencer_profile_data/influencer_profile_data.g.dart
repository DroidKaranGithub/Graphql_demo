// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'influencer_profile_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InfluencerProfileDataImpl _$$InfluencerProfileDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$InfluencerProfileDataImpl(
      getInfluencerByUserId: json['getInfluencerByUserId'] == null
          ? null
          : Influencer.fromJson(
              json['getInfluencerByUserId'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$InfluencerProfileDataImplToJson(
        _$InfluencerProfileDataImpl instance,) =>
    <String, dynamic>{
      'getInfluencerByUserId': instance.getInfluencerByUserId,
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      displayName: json['displayName'] as String?,
      bio: json['bio'] as String?,
      isVerified: json['isVerified'] as bool?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      isLiked: json['is_liked'] as bool?,
      socialMediaLinks: (json['socialMediaLinks'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      imageAssets: (json['imageAssets'] as List<dynamic>?)
              ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ImageAsset>[],
      videoAssets: (json['videoAssets'] as List<dynamic>?)
              ?.map((e) => VideoAsset.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <VideoAsset>[],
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
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'is_liked': instance.isLiked,
      'socialMediaLinks': instance.socialMediaLinks,
      'imageAssets': instance.imageAssets,
      'videoAssets': instance.videoAssets,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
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
      influencer: json['influencer'] == null
          ? null
          : Influencer.fromJson(json['influencer'] as Map<String, dynamic>),
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
      fanId: json['fanId'] as String?,
      influencerId: json['influencerId'] as String?,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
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
      'influencer': instance.influencer,
      'imageAssets': instance.imageAssets,
      'fanId': instance.fanId,
      'influencerId': instance.influencerId,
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
