import 'package:freezed_annotation/freezed_annotation.dart';

part 'influencers_all_list_response.freezed.dart';
part 'influencers_all_list_response.g.dart';

@freezed
class GetInfluencersAllListResponse with _$GetInfluencersAllListResponse {
  const factory GetInfluencersAllListResponse({
    GetInfluencersData? data,
  }) = _GetInfluencersAllListResponse;

  factory GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersAllListResponseFromJson(json);
}

@freezed
class GetInfluencersData with _$GetInfluencersData {
  const factory GetInfluencersData({
    List<Influencer>? getInfluencers,
  }) = _GetInfluencersData;

  factory GetInfluencersData.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersDataFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    String? id,
    String? displayImage,
    String? displayName,
    String? firstName,
    String? lastName,
    String? profilePicture,
    String? phoneNumber,
    bool? is_liked,
    bool? isVerified,
    String? image,
    String? username,
    String? video,
    String? bio,
    String? agencyId,
    String? status,
    String? createdAt,
    String? updatedAt,
    String? userId,
    List<SocialMediaLink>? socialMediaLinks,
    dynamic agency,
    dynamic categories,
    InfluencerUser? user,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}

@freezed
class SocialMediaLink with _$SocialMediaLink {
  const factory SocialMediaLink({
    String? id,
    String? influencerId,
    String? linkOrHandler,
    String? platform,
    String? createdAt,
    String? updatedAt,
  }) = _SocialMediaLink;

  factory SocialMediaLink.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaLinkFromJson(json);
}

@freezed
class InfluencerUser with _$InfluencerUser {
  const factory InfluencerUser({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? userType,
    String? profileImagePath,
    String? profileImageTimestamp,
    bool? isTwoFactorEnabled,
    bool? isPhoneNumberVerified,
    bool? isEmailVerified,
    String? status,
    String? createdAt,
    String? updatedAt,
    String? ciamUserId,
  }) = _InfluencerUser;

  factory InfluencerUser.fromJson(Map<String, dynamic> json) =>
      _$InfluencerUserFromJson(json);
}

