// login_user_data.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_user_data.freezed.dart';
part 'login_user_data.g.dart';

@freezed
class LoginUserData with _$LoginUserData {
  const factory LoginUserData({
    LoginData? data,
  }) = _LoginUserData;

  factory LoginUserData.fromJson(Map<String, dynamic> json) =>
      _$LoginUserDataFromJson(json);
}

@freezed
class LoginData with _$LoginData {
  const factory LoginData({
    Me? me,
  }) = _LoginData;

  factory LoginData.fromJson(Map<String, dynamic> json) =>
      _$LoginDataFromJson(json);
}

@freezed
class Me with _$Me {
  const factory Me({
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
    List<dynamic>? interests,
    String? chatExperience,
    DateTime? createdAt,
    DateTime? updatedAt,
    dynamic fan,
    dynamic influencer,
    List<ImageAsset>? imageAssets,
  }) = _Me;

  factory Me.fromJson(Map<String, dynamic> json) => _$MeFromJson(json);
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
