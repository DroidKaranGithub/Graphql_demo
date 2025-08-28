import 'package:freezed_annotation/freezed_annotation.dart';

part 'influencers_all_list_response.freezed.dart';
part 'influencers_all_list_response.g.dart';

@freezed
class GetInfluencersAllListResponse with _$GetInfluencersAllListResponse {
  const factory GetInfluencersAllListResponse({
    GetInfluencersAllListData? data,
  }) = _GetInfluencersAllListResponse;

  factory GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersAllListResponseFromJson(json);
}

@freezed
class GetInfluencersAllListData with _$GetInfluencersAllListData {
  const factory GetInfluencersAllListData({
    List<Influencer>? getInfluencers,
  }) = _GetInfluencersAllListData;

  factory GetInfluencersAllListData.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersAllListDataFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    String? id,
    String? userId,
    String? firstName,
    String? lastName,
    String? username,
    String? phoneNumber,
    String? displayName,
    String? profilePicture,
    String? bio,
    bool? isVerified,
    String? status,
    String? agencyId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? displayImage,
    bool? isLiked,
    List<ImageAsset>? imageAssets,
    List<dynamic>? categories,
    InfluencerUser? user,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}

@freezed
class ImageAsset with _$ImageAsset {
  const factory ImageAsset({
    String? id,
    String? userId,
    String? imageUrl,
    String? imageType,
    String? alt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ImageAsset;

  factory ImageAsset.fromJson(Map<String, dynamic> json) =>
      _$ImageAssetFromJson(json);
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
    String? status,
    bool? isEmailVerified,
    bool? isPhoneNumberVerified,
    bool? isTwoFactorEnabled,
    String? profileImagePath,
    String? profileImageTimestamp,
    String? ciamUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _InfluencerUser;

  factory InfluencerUser.fromJson(Map<String, dynamic> json) =>
      _$InfluencerUserFromJson(json);
}
