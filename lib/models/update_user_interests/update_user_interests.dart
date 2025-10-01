import 'package:freezed_annotation/freezed_annotation.dart';
part 'update_user_interests.freezed.dart';
part 'update_user_interests.g.dart';

@freezed
class UpdateUserInterests with _$UpdateUserInterests {
  const factory UpdateUserInterests({
    required UpdateUserInterestsData updateUserInterests,
  }) = _UpdateUserInterests;

  factory UpdateUserInterests.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserInterestsFromJson(json);
}

@freezed
class UpdateUserInterestsData with _$UpdateUserInterestsData {
  const factory UpdateUserInterestsData({
    required bool success,
    required String message,
    required User user,
  }) = _UpdateUserInterestsData;

  factory UpdateUserInterestsData.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserInterestsDataFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String fullName,
    required String firstName,
    required List<Interest> interests,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Interest with _$Interest {
  const factory Interest({
    required String id,
    required String name,
    required String displayName,
    required String description,
    required String cmsCategoryId,
    required bool active,
    String? base64Icon,
    String? icon,
  }) = _Interest;

  factory Interest.fromJson(Map<String, dynamic> json) =>
      _$InterestFromJson(json);
}
