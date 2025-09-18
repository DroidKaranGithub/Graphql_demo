// popular_influencer_response.dart
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'popular_influencer_response.freezed.dart';
part 'popular_influencer_response.g.dart';

@freezed
class PopularInfluencerResponse with _$PopularInfluencerResponse {
  const factory PopularInfluencerResponse({
    PopularInfluencerData? data,
  }) = _PopularInfluencerResponse;

  factory PopularInfluencerResponse.fromJson(Map<String, dynamic> json) =>
      _$PopularInfluencerResponseFromJson(json);
}

@freezed
class PopularInfluencerData with _$PopularInfluencerData {
  const factory PopularInfluencerData({
    PopularInfluencers? popularInfluencers,
  }) = _PopularInfluencerData;

  factory PopularInfluencerData.fromJson(Map<String, dynamic> json) =>
      _$PopularInfluencerDataFromJson(json);
}

@freezed
class PopularInfluencers with _$PopularInfluencers {
  const factory PopularInfluencers({
    bool? success,
    String? message,
    List<Influencer>? influencers,
    Pagination? pagination,
  }) = _PopularInfluencers;

  factory PopularInfluencers.fromJson(Map<String, dynamic> json) =>
      _$PopularInfluencersFromJson(json);
}

// @freezed
// class Influencer with _$Influencer {
//   const factory Influencer({
//     String? id,
//     String? userId,
//     String? firstName,
//     String? lastName,
//     String? username,
//     String? phoneNumber,
//     String? displayName,
//     String? bio,
//     bool? isVerified,
//     String? status,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     @JsonKey(name: 'is_liked') bool? isLiked,
//     List<String>? socialMediaLinks,
//     List<ImageAsset>? imageAssets,
//     List<VideoAsset>? videoAssets,
//   }) = _Influencer;

//   factory Influencer.fromJson(Map<String, dynamic> json) =>
//       _$InfluencerFromJson(json);
// }

// @freezed
// class ImageAsset with _$ImageAsset {
//   const factory ImageAsset({
//     String? id,
//     String? userId,
//     String? imageUrl,
//     String? imageType,
//     String? alt,
//     String? originalFilename,
//     String? contentType,
//     DateTime? uploadedAt,
//     DateTime? updatedAt,
//   }) = _ImageAsset;

//   factory ImageAsset.fromJson(Map<String, dynamic> json) =>
//       _$ImageAssetFromJson(json);
// }

// @freezed
// class VideoAsset with _$VideoAsset {
//   const factory VideoAsset({
//     String? id,
//     String? userId,
//     String? videoUrl,
//     String? videoType,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//   }) = _VideoAsset;

//   factory VideoAsset.fromJson(Map<String, dynamic> json) =>
//       _$VideoAssetFromJson(json);
// }

@freezed
class Pagination with _$Pagination {
  const factory Pagination({
    int? page,
    int? limit,
    int? totalItems,
    int? totalPages,
    bool? hasNextPage,
    bool? hasPreviousPage,
  }) = _Pagination;

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);
}
