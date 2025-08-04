// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_influencers_all_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetInfluencersAllListResponseImpl
    _$$GetInfluencersAllListResponseImplFromJson(Map<String, dynamic> json) =>
        _$GetInfluencersAllListResponseImpl(
          getInfluencers: (json['getInfluencers'] as List<dynamic>)
              .map((e) => Influencer.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetInfluencersAllListResponseImplToJson(
        _$GetInfluencersAllListResponseImpl instance) =>
    <String, dynamic>{
      'getInfluencers': instance.getInfluencers,
    };

_$InfluencerImpl _$$InfluencerImplFromJson(Map<String, dynamic> json) =>
    _$InfluencerImpl(
      username: json['username'] as String,
      userId: json['userId'] as String,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      status: json['status'] as String,
      profilePicture: json['profilePicture'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      lastName: json['lastName'] as String,
      isVerified: json['isVerified'] as bool,
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      displayName: json['displayName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      bio: json['bio'] as String,
      agencyId: json['agencyId'] as String?,
    );

Map<String, dynamic> _$$InfluencerImplToJson(_$InfluencerImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'userId': instance.userId,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'status': instance.status,
      'profilePicture': instance.profilePicture,
      'phoneNumber': instance.phoneNumber,
      'lastName': instance.lastName,
      'isVerified': instance.isVerified,
      'id': instance.id,
      'firstName': instance.firstName,
      'displayName': instance.displayName,
      'createdAt': instance.createdAt.toIso8601String(),
      'bio': instance.bio,
      'agencyId': instance.agencyId,
    };
