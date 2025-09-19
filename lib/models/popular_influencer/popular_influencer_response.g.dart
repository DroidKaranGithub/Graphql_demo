// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popular_influencer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PopularInfluencerResponseImpl _$$PopularInfluencerResponseImplFromJson(
        Map<String, dynamic> json,) =>
    _$PopularInfluencerResponseImpl(
      data: json['data'] == null
          ? null
          : PopularInfluencerData.fromJson(
              json['data'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$PopularInfluencerResponseImplToJson(
        _$PopularInfluencerResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$PopularInfluencerDataImpl _$$PopularInfluencerDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$PopularInfluencerDataImpl(
      popularInfluencers: json['popularInfluencers'] == null
          ? null
          : PopularInfluencers.fromJson(
              json['popularInfluencers'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$PopularInfluencerDataImplToJson(
        _$PopularInfluencerDataImpl instance,) =>
    <String, dynamic>{
      'popularInfluencers': instance.popularInfluencers,
    };

_$PopularInfluencersImpl _$$PopularInfluencersImplFromJson(
        Map<String, dynamic> json,) =>
    _$PopularInfluencersImpl(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      influencers: (json['influencers'] as List<dynamic>?)
          ?.map((e) => Influencer.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PopularInfluencersImplToJson(
        _$PopularInfluencersImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'influencers': instance.influencers,
      'pagination': instance.pagination,
    };

_$PaginationImpl _$$PaginationImplFromJson(Map<String, dynamic> json) =>
    _$PaginationImpl(
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      totalItems: (json['totalItems'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      hasNextPage: json['hasNextPage'] as bool?,
      hasPreviousPage: json['hasPreviousPage'] as bool?,
    );

Map<String, dynamic> _$$PaginationImplToJson(_$PaginationImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'totalItems': instance.totalItems,
      'totalPages': instance.totalPages,
      'hasNextPage': instance.hasNextPage,
      'hasPreviousPage': instance.hasPreviousPage,
    };
