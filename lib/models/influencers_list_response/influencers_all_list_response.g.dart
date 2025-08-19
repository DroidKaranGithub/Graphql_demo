// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'influencers_all_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetInfluencersAllListResponseImpl
    _$$GetInfluencersAllListResponseImplFromJson(Map<String, dynamic> json) =>
        _$GetInfluencersAllListResponseImpl(
          data: Data.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetInfluencersAllListResponseImplToJson(
        _$GetInfluencersAllListResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
      getInfluencers: (json['getInfluencers'] as List<dynamic>)
          .map((e) => Influencer.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'getInfluencers': instance.getInfluencers,
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      agencyId: json['agencyId'] as String?,
      bio: json['bio'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      createdAt: json['createdAt'] as String?,
      displayImage: json['displayImage'] as String?,
      displayName: json['displayName'] as String?,
      firstName: json['firstName'] as String?,
      id: json['id'] as String?,
      imageAssets: (json['imageAssets'] as List<dynamic>?)
          ?.map((e) => ImageAsset.fromJson(e as Map<String, dynamic>))
          .toList(),
      isVerified: json['isVerified'] as bool?,
      isLiked: json['is_liked'] as bool?,
      lastName: json['lastName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      profilePicture: json['profilePicture'] as String?,
      socialMediaLinks: json['socialMediaLinks'] as List<dynamic>?,
      videoAssets: json['videoAssets'] as List<dynamic>?,
      username: json['username'] as String?,
      userId: json['userId'] as String?,
      updatedAt: json['updatedAt'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$InfluencerImplToJson(_$InfluencerImpl instance) =>
    <String, dynamic>{
      'agencyId': instance.agencyId,
      'bio': instance.bio,
      'categories': instance.categories,
      'createdAt': instance.createdAt,
      'displayImage': instance.displayImage,
      'displayName': instance.displayName,
      'firstName': instance.firstName,
      'id': instance.id,
      'imageAssets': instance.imageAssets,
      'isVerified': instance.isVerified,
      'is_liked': instance.isLiked,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'profilePicture': instance.profilePicture,
      'socialMediaLinks': instance.socialMediaLinks,
      'videoAssets': instance.videoAssets,
      'username': instance.username,
      'userId': instance.userId,
      'updatedAt': instance.updatedAt,
      'status': instance.status,
    };

_$ImageAssetImpl _$$ImageAssetImplFromJson(Map<String, dynamic> json) =>
    _$ImageAssetImpl(
      userId: json['userId'] as String?,
      updatedAt: json['updatedAt'] as String?,
      imageUrl: json['imageUrl'] as String?,
      imageType: json['imageType'] as String?,
      id: json['id'] as String?,
      createdAt: json['createdAt'] as String?,
      alt: json['alt'] as String?,
    );

Map<String, dynamic> _$$ImageAssetImplToJson(_$ImageAssetImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'updatedAt': instance.updatedAt,
      'imageUrl': instance.imageUrl,
      'imageType': instance.imageType,
      'id': instance.id,
      'createdAt': instance.createdAt,
      'alt': instance.alt,
    };
