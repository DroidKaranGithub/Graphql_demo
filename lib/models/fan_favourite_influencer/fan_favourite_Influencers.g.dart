// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fan_favourite_Influencers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FanFavouriteInfluencersResponseImpl
    _$$FanFavouriteInfluencersResponseImplFromJson(Map<String, dynamic> json) =>
        _$FanFavouriteInfluencersResponseImpl(
          data: json['data'] == null
              ? null
              : DataWrapper.fromJson(json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$FanFavouriteInfluencersResponseImplToJson(
        _$FanFavouriteInfluencersResponseImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$DataWrapperImpl _$$DataWrapperImplFromJson(Map<String, dynamic> json) =>
    _$DataWrapperImpl(
      fanFavouriteInfluencers: json['fanFavouriteInfluencers'] == null
          ? null
          : FanFavouriteInfluencers.fromJson(
              json['fanFavouriteInfluencers'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$DataWrapperImplToJson(_$DataWrapperImpl instance) =>
    <String, dynamic>{
      'fanFavouriteInfluencers': instance.fanFavouriteInfluencers,
    };

_$FanFavouriteInfluencersImpl _$$FanFavouriteInfluencersImplFromJson(
        Map<String, dynamic> json,) =>
    _$FanFavouriteInfluencersImpl(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      influencers: (json['influencers'] as List<dynamic>?)
          ?.map(
              (e) => MyFavoritesInfluencer.fromJson(e as Map<String, dynamic>),)
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$FanFavouriteInfluencersImplToJson(
        _$FanFavouriteInfluencersImpl instance,) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'influencers': instance.influencers,
      'pagination': instance.pagination,
    };

_$MyFavoritesInfluencerImpl _$$MyFavoritesInfluencerImplFromJson(
        Map<String, dynamic> json,) =>
    _$MyFavoritesInfluencerImpl(
      id: json['id'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      username: json['username'] as String?,
      bio: json['bio'] as String?,
      displayImage: json['displayImage'] as String?,
    );

Map<String, dynamic> _$$MyFavoritesInfluencerImplToJson(
        _$MyFavoritesInfluencerImpl instance,) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'username': instance.username,
      'bio': instance.bio,
      'displayImage': instance.displayImage,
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
