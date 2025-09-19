import 'package:freezed_annotation/freezed_annotation.dart';

part 'fan_favourite_Influencers.freezed.dart';
part 'fan_favourite_Influencers.g.dart';

@freezed
class FanFavouriteInfluencersResponse with _$FanFavouriteInfluencersResponse {
  const factory FanFavouriteInfluencersResponse({
    DataWrapper? data,
  }) = _FanFavouriteInfluencersResponse;

  factory FanFavouriteInfluencersResponse.fromJson(Map<String, dynamic> json) =>
      _$FanFavouriteInfluencersResponseFromJson(json);
}

@freezed
class DataWrapper with _$DataWrapper {
  const factory DataWrapper({
    FanFavouriteInfluencers? fanFavouriteInfluencers,
  }) = _DataWrapper;

  factory DataWrapper.fromJson(Map<String, dynamic> json) =>
      _$DataWrapperFromJson(json);
}

@freezed
class FanFavouriteInfluencers with _$FanFavouriteInfluencers {
  const factory FanFavouriteInfluencers({
    bool? success,
    String? message,
    List<MyFavoritesInfluencer>? influencers,
    Pagination? pagination,
  }) = _FanFavouriteInfluencers;

  factory FanFavouriteInfluencers.fromJson(Map<String, dynamic> json) =>
      _$FanFavouriteInfluencersFromJson(json);
}

@freezed
class MyFavoritesInfluencer with _$MyFavoritesInfluencer {
  const factory MyFavoritesInfluencer({
    String? id,
    String? firstName,
    String? lastName,
    String? username,
    String? bio,
    String? displayImage,
  }) = _MyFavoritesInfluencer;

  factory MyFavoritesInfluencer.fromJson(Map<String, dynamic> json) =>
      _$MyFavoritesInfluencerFromJson(json);
}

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
