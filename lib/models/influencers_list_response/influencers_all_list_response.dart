import 'package:freezed_annotation/freezed_annotation.dart';

part 'influencers_all_list_response.freezed.dart';
part 'influencers_all_list_response.g.dart';

@freezed
class GetInfluencersAllListResponse with _$GetInfluencersAllListResponse {
  const factory GetInfluencersAllListResponse({
    required Data data,
  }) = _GetInfluencersAllListResponse;

  factory GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersAllListResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    required List<Influencer> getInfluencers,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    String? agencyId,
    String? bio,
    List<String>? categories,
    String? createdAt,
    String? displayImage,
    String? displayName,
    String? firstName,
    String? id,
    List<ImageAsset>? imageAssets,
    bool? isVerified,
    bool? isLiked,
    String? lastName,
    String? phoneNumber,
    String? profilePicture,
    List<dynamic>? socialMediaLinks,
    List<dynamic>? videoAssets,
    String? username,
    String? userId,
    String? updatedAt,
    String? status,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}

@freezed
class ImageAsset with _$ImageAsset {
  const factory ImageAsset({
    String? userId,
    String? updatedAt,
    String? imageUrl,
    String? imageType,
    String? id,
    String? createdAt,
    String? alt,
  }) = _ImageAsset;

  factory ImageAsset.fromJson(Map<String, dynamic> json) =>
      _$ImageAssetFromJson(json);
}
