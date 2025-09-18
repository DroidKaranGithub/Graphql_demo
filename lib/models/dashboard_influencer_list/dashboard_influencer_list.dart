// dashboard_influencer_list.dart
import 'package:flutter_avatar_connex/models/influencers_list_response/influencers_all_list_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_influencer_list.freezed.dart';
part 'dashboard_influencer_list.g.dart';

@freezed
class DashboardInfluencerList with _$DashboardInfluencerList {
  const factory DashboardInfluencerList({
    DashboardData? data,
  }) = _DashboardInfluencerList;

  factory DashboardInfluencerList.fromJson(Map<String, dynamic> json) =>
      _$DashboardInfluencerListFromJson(json);
}

@freezed
class DashboardData with _$DashboardData {
  const factory DashboardData({
    GetDashboard? getDashboard,
  }) = _DashboardData;

  factory DashboardData.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataFromJson(json);
}

@freezed
class GetDashboard with _$GetDashboard {
  const factory GetDashboard({
    String? message,
    bool? success,
    InfluencerCategoryWise? influencerCategoryWise,
  }) = _GetDashboard;

  factory GetDashboard.fromJson(Map<String, dynamic> json) =>
      _$GetDashboardFromJson(json);
}

@freezed
class InfluencerCategoryWise with _$InfluencerCategoryWise {
  const factory InfluencerCategoryWise({
    List<Influencer>? popular,
    List<Influencer>? technology,
    List<Influencer>? travel,
    List<Influencer>? lifestyle,
    List<Influencer>? food,
    List<Influencer>? fitness,
  }) = _InfluencerCategoryWise;

  factory InfluencerCategoryWise.fromJson(Map<String, dynamic> json) =>
      _$InfluencerCategoryWiseFromJson(json);
}

// @freezed
// class DashboardInfluencer with _$DashboardInfluencer {
//   const factory DashboardInfluencer({
//     String? id,
//     String? userId,
//     AppUser? user,

//     String? firstName,
//     String? lastName,
//     String? username,
//     String? phoneNumber,
//     String? displayName,
//     String? bio,
//     bool? isVerified,
//     String? status,
//     String? agencyId,
//     DateTime? createdAt,
//     DateTime? updatedAt,

//     bool? isLiked,
//     List<String>? socialMediaLinks,
//     List<ImageAsset>? imageAssets,
//     List<VideoAsset>? videoAssets,
//   }) = _DashboardInfluencer;

//   factory DashboardInfluencer.fromJson(Map<String, dynamic> json) =>
//       _$DashboardInfluencerFromJson(json);
// }

// @freezed
// class AppUser with _$AppUser {
//   const factory AppUser({
//     String? id,
//     String? firstName,
//     String? lastName,
//     String? fullName,
//     String? email,
//     String? phoneNumber,
//     String? userType,
//     String? status,

//     bool? isEmailVerified,
//     bool? isPhoneNumberVerified,
//     bool? isTwoFactorEnabled,

//     String? profileImagePath,
//     DateTime? profileImageTimestamp,
//     String? ciamUserId,

//     List<Interest>? interests,

//     String? chatExperience,
//     DateTime? createdAt,
//     DateTime? updatedAt,

//     // Present in payloads as null, kept for completeness
//     dynamic fan,
//     dynamic influencer,
//     dynamic imageAssets,
//   }) = _AppUser;

//   factory AppUser.fromJson(Map<String, dynamic> json) =>
//       _$AppUserFromJson(json);
// }

// @freezed
// class Interest with _$Interest {
//   const factory Interest({
//     String? id,
//     String? name,
//     String? displayName,
//     String? description,
//     @JsonKey(name: 'cms_category_id') String? cmsCategoryId,
//     String? base64Icon,
//     String? icon,
//     bool? active,
//   }) = _Interest;

//   factory Interest.fromJson(Map<String, dynamic> json) =>
//       _$InterestFromJson(json);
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
