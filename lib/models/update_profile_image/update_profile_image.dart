// lib/models/update_profile_image/update_profile_image.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_image.freezed.dart';
part 'update_profile_image.g.dart';

/// Top-level GraphQL response:
/// {
///   "data": { "updateProfileImage": { ... } }
/// }
@freezed
class UpdateProfileImageGqlResponse with _$UpdateProfileImageGqlResponse {
  const factory UpdateProfileImageGqlResponse({
    required UpdateProfileImageData data,
  }) = _UpdateProfileImageGqlResponse;

  factory UpdateProfileImageGqlResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileImageGqlResponseFromJson(json);
}

@freezed
class UpdateProfileImageData with _$UpdateProfileImageData {
  const factory UpdateProfileImageData({
    required UpdateProfileImage updateProfileImage,
  }) = _UpdateProfileImageData;

  factory UpdateProfileImageData.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileImageDataFromJson(json);
}

/// ===== The model you asked for: updateProfileImage =====
@freezed
class UpdateProfileImage with _$UpdateProfileImage {
  const factory UpdateProfileImage({
    required bool success,
    required String message,
    String? imageUrl,
    UpdateProfileImageUser? user,
  }) = _UpdateProfileImage;

  factory UpdateProfileImage.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileImageFromJson(json);
}

@freezed
class UpdateProfileImageUser with _$UpdateProfileImageUser {
  const factory UpdateProfileImageUser({
    String? profileImagePath,
    DateTime? profileImageTimestamp,
  }) = _UpdateProfileImageUser;

  factory UpdateProfileImageUser.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileImageUserFromJson(json);
}
