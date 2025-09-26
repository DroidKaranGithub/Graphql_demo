// lib/models/login_user_data/login_user_data.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_user_data.freezed.dart';
part 'login_user_data.g.dart';

@freezed
class LoginUserData with _$LoginUserData {
  const factory LoginUserData({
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
    String? fanId,
    String? influencerId,
    // Can be a nested object later; the API returns null in your sample
    Map<String, dynamic>? fan,
    Map<String, dynamic>? influencer,
    List<ImageAsset>? imageAssets,
    List<Interest>? interests,
  }) = _LoginUserData;

  factory LoginUserData.fromJson(Map<String, dynamic> json) =>
      _$LoginUserDataFromJson(json);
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
