// influencers_all_list_response.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'influencers_all_list_response.freezed.dart';
part 'influencers_all_list_response.g.dart';

@freezed
class InfluencersAllListResponse with _$InfluencersAllListResponse {
  const factory InfluencersAllListResponse({
    InfluencersData? data,
  }) = _InfluencersAllListResponse;

  factory InfluencersAllListResponse.fromJson(Map<String, dynamic> json) =>
      _$InfluencersAllListResponseFromJson(json);
}

@freezed
class InfluencersData with _$InfluencersData {
  const factory InfluencersData({
    List<Influencer>? getInfluencers,
  }) = _InfluencersData;

  factory InfluencersData.fromJson(Map<String, dynamic> json) =>
      _$InfluencersDataFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    String? id,
    String? userId,
    AppUser? user,

    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    String? agencyId,
    DateTime? createdAt,
    DateTime? updatedAt,

    bool? isLiked,
    List<SocialMediaLink>? socialMediaLinks,
    List<ImageAsset>? imageAssets,
    List<VideoAsset>? videoAssets,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}

@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    String? id,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? userType,
    String? status,

    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,

    String? profileImagePath,
    DateTime? profileImageTimestamp,
    String? ciamUserId,

    List<Interest>? interests,

    String? chatExperience,
    DateTime? createdAt,
    DateTime? updatedAt,

    dynamic fan,
    dynamic influencer,
    dynamic imageAssets,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}

@freezed
class Interest with _$Interest {
  const factory Interest({
    String? id,
    String? name,
    String? displayName,
    String? description,
    String? cmsCategoryId,
    String? base64Icon,
    String? icon,
    bool? active,
  }) = _Interest;

  factory Interest.fromJson(Map<String, dynamic> json) =>
      _$InterestFromJson(json);
}


@freezed
class SocialMediaLink with _$SocialMediaLink {
  const factory SocialMediaLink({
    String? id,
    String? influencerId,
    String? platform,
    String? linkOrHandler,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SocialMediaLink;

  factory SocialMediaLink.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaLinkFromJson(json);
}

@freezed
class ImageAsset with _$ImageAsset {
  const factory ImageAsset({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    String? originalFilename,
    String? contentType,
    List<ImageVariant>? variants,
    DateTime? uploadedAt,
    DateTime? updatedAt,
  }) = _ImageAsset;

  factory ImageAsset.fromJson(Map<String, dynamic> json) =>
      _$ImageAssetFromJson(json);
}

@freezed
class ImageVariant with _$ImageVariant {
  const factory ImageVariant({
    String? assetId,
    String? label,
    String? format,
    int? width,
    int? height,
    int? quality,
    int? size,
    String? blobPath,
  }) = _ImageVariant;

  factory ImageVariant.fromJson(Map<String, dynamic> json) =>
      _$ImageVariantFromJson(json);
}

@freezed
class VideoAsset with _$VideoAsset {
  const factory VideoAsset({
    String? id,
    String? userId,
    String? videoUrl,
    String? videoType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _VideoAsset;

  factory VideoAsset.fromJson(Map<String, dynamic> json) =>
      _$VideoAssetFromJson(json);
}
