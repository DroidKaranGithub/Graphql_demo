import 'package:freezed_annotation/freezed_annotation.dart';

part 'influencer_profile_data.freezed.dart';
part 'influencer_profile_data.g.dart';

@freezed
class InfluencerProfileData with _$InfluencerProfileData {
  const factory InfluencerProfileData({
    Influencer? getInfluencerByUserId,
  }) = _InfluencerProfileData;

  factory InfluencerProfileData.fromJson(Map<String, dynamic> json) =>
      _$InfluencerProfileDataFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    String? id,
    String? userId,
    User? user,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? bio,
    bool? isVerified,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isLiked,
    @Default(<String>[]) List<String>? socialMediaLinks,
    @Default(<ImageAsset>[]) List<ImageAsset>? imageAssets,
    @Default(<VideoAsset>[]) List<VideoAsset>? videoAssets,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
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
    String? chatExperience,
    DateTime? createdAt,
    DateTime? updatedAt,
    Influencer? influencer,
    List<ImageAsset>? imageAssets,
    String? fanId,
    String? influencerId,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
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
    DateTime? uploadedAt,
    DateTime? updatedAt,
  }) = _ImageAsset;

  factory ImageAsset.fromJson(Map<String, dynamic> json) =>
      _$ImageAssetFromJson(json);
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
