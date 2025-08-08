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
              : GetInfluencersData.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetInfluencersAllListResponseImplToJson(
        _$GetInfluencersAllListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$GetInfluencersDataImpl _$$GetInfluencersDataImplFromJson(
        Map<String, dynamic> json) =>
    _$GetInfluencersDataImpl(
      getInfluencers: (json['getInfluencers'] as List<dynamic>?)
          ?.map((e) => Influencer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetInfluencersDataImplToJson(
        _$GetInfluencersDataImpl instance) =>
    <String, dynamic>{
      'getInfluencers': instance.getInfluencers,
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      id: json['id'] as String?,
      displayImage: json['displayImage'] as String?,
      displayName: json['displayName'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      profilePicture: json['profilePicture'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      is_liked: json['is_liked'] as bool?,
      isVerified: json['isVerified'] as bool?,
      image: json['image'] as String?,
      username: json['username'] as String?,
      video: json['video'] as String?,
      bio: json['bio'] as String?,
      agencyId: json['agencyId'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      userId: json['userId'] as String?,
      socialMediaLinks: (json['socialMediaLinks'] as List<dynamic>?)
          ?.map((e) => SocialMediaLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      agency: json['agency'],
      categories: json['categories'],
      user: json['user'] == null
          ? null
          : InfluencerUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$InfluencerImplToJson(_$InfluencerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayImage': instance.displayImage,
      'displayName': instance.displayName,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'profilePicture': instance.profilePicture,
      'phoneNumber': instance.phoneNumber,
      'is_liked': instance.is_liked,
      'isVerified': instance.isVerified,
      'image': instance.image,
      'username': instance.username,
      'video': instance.video,
      'bio': instance.bio,
      'agencyId': instance.agencyId,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'userId': instance.userId,
      'socialMediaLinks': instance.socialMediaLinks,
      'agency': instance.agency,
      'categories': instance.categories,
      'user': instance.user,
    };

_$SocialMediaLinkImpl _$$SocialMediaLinkImplFromJson(
        Map<String, dynamic> json) =>
    _$SocialMediaLinkImpl(
      id: json['id'] as String?,
      influencerId: json['influencerId'] as String?,
      linkOrHandler: json['linkOrHandler'] as String?,
      platform: json['platform'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$$SocialMediaLinkImplToJson(
        _$SocialMediaLinkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'influencerId': instance.influencerId,
      'linkOrHandler': instance.linkOrHandler,
      'platform': instance.platform,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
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
      profileImagePath: json['profileImagePath'] as String?,
      profileImageTimestamp: json['profileImageTimestamp'] as String?,
      isTwoFactorEnabled: json['isTwoFactorEnabled'] as bool?,
      isPhoneNumberVerified: json['isPhoneNumberVerified'] as bool?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      ciamUserId: json['ciamUserId'] as String?,
    );

Map<String, dynamic> _$$InfluencerUserImplToJson(
        _$InfluencerUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'fullName': instance.fullName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'userType': instance.userType,
      'profileImagePath': instance.profileImagePath,
      'profileImageTimestamp': instance.profileImageTimestamp,
      'isTwoFactorEnabled': instance.isTwoFactorEnabled,
      'isPhoneNumberVerified': instance.isPhoneNumberVerified,
      'isEmailVerified': instance.isEmailVerified,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'ciamUserId': instance.ciamUserId,
    };
