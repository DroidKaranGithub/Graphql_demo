// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_consent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateConsentImpl _$$CreateConsentImplFromJson(Map<String, dynamic> json) =>
    _$CreateConsentImpl(
      createConsent: CreateConsentData.fromJson(
          json['createConsent'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$CreateConsentImplToJson(_$CreateConsentImpl instance) =>
    <String, dynamic>{
      'createConsent': instance.createConsent,
    };

_$CreateConsentDataImpl _$$CreateConsentDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$CreateConsentDataImpl(
      consentId: json['consentId'] as String,
      consentText: json['consentText'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$$CreateConsentDataImplToJson(
        _$CreateConsentDataImpl instance,) =>
    <String, dynamic>{
      'consentId': instance.consentId,
      'consentText': instance.consentText,
      'message': instance.message,
    };
