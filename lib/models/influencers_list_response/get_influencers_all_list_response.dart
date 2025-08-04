import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_influencers_all_list_response.freezed.dart';
part 'get_influencers_all_list_response.g.dart';

@freezed
class GetInfluencersAllListResponse with _$GetInfluencersAllListResponse {
  const factory GetInfluencersAllListResponse({
    required List<Influencer> getInfluencers,
  }) = _GetInfluencersAllListResponse;

  factory GetInfluencersAllListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetInfluencersAllListResponseFromJson(json);
}

@freezed
class Influencer with _$Influencer {
  const factory Influencer({
    required String username,
    required String userId,
    required DateTime updatedAt,
    required String status,
    required String profilePicture,
    required String lastName, required bool isVerified, required String id, required String firstName, required String displayName, required DateTime createdAt, required String bio, String? phoneNumber,
    String? agencyId,
  }) = _Influencer;

  factory Influencer.fromJson(Map<String, dynamic> json) =>
      _$InfluencerFromJson(json);
}
