// lib/models/login_user_data.dart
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
    num? profileImageTimestamp,

    String? ciamUserId,

    List<String>? interests,     
    String? chatExperience,      

    DateTime? createdAt,
    DateTime? updatedAt,

    Map<String, dynamic>? fan,
    Map<String, dynamic>? influencer,
    Map<String, dynamic>? agency,
  }) = _LoginUserData;

  factory LoginUserData.fromJson(Map<String, dynamic> json) =>
      _$LoginUserDataFromJson(json);
}
