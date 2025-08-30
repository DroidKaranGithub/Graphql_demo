// step_two_update_influencer_profile.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_two_update_influencer_profile.freezed.dart';
part 'step_two_update_influencer_profile.g.dart';

@freezed
class StepTwoUpdateInfluencerProfile with _$StepTwoUpdateInfluencerProfile {
  const factory StepTwoUpdateInfluencerProfile({
    required String message,
    required bool success,
  }) = _StepTwoUpdateInfluencerProfile;

  factory StepTwoUpdateInfluencerProfile.fromJson(Map<String, dynamic> json) =>
      _$StepTwoUpdateInfluencerProfileFromJson(json);

  /// Convenience helper to parse the full GraphQL response:
  /// {
  ///   "data": { "stepTwoUpdateInfluencerProfile":
  /// { "message": "...", "success": true } }
  /// }
  factory StepTwoUpdateInfluencerProfile.fromGraphql(
    Map<String, dynamic> json,
  ) {
    final inner = (json['data']?['stepTwoUpdateInfluencerProfile']
            as Map<String, dynamic>?) ??
        <String, dynamic>{};
    return StepTwoUpdateInfluencerProfile.fromJson(inner);
  }
}
