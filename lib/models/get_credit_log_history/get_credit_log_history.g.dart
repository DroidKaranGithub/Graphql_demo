// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_credit_log_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetCreditLogHistoryEnvelopeImpl _$$GetCreditLogHistoryEnvelopeImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetCreditLogHistoryEnvelopeImpl(
      data: json['data'] == null
          ? null
          : GetCreditLogHistoryData.fromJson(
              json['data'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$GetCreditLogHistoryEnvelopeImplToJson(
        _$GetCreditLogHistoryEnvelopeImpl instance,) =>
    <String, dynamic>{
      'data': instance.data,
    };

_$GetCreditLogHistoryDataImpl _$$GetCreditLogHistoryDataImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetCreditLogHistoryDataImpl(
      getCreditLogHistory: json['getCreditLogHistory'] == null
          ? null
          : GetCreditLogHistory.fromJson(
              json['getCreditLogHistory'] as Map<String, dynamic>,),
    );

Map<String, dynamic> _$$GetCreditLogHistoryDataImplToJson(
        _$GetCreditLogHistoryDataImpl instance,) =>
    <String, dynamic>{
      'getCreditLogHistory': instance.getCreditLogHistory,
    };

_$GetCreditLogHistoryImpl _$$GetCreditLogHistoryImplFromJson(
        Map<String, dynamic> json,) =>
    _$GetCreditLogHistoryImpl(
      logs: (json['logs'] as List<dynamic>?)
          ?.map((e) => CreditLog.fromJson(e as Map<String, dynamic>))
          .toList(),
      remainingCredits: (json['remainingCredits'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$GetCreditLogHistoryImplToJson(
        _$GetCreditLogHistoryImpl instance,) =>
    <String, dynamic>{
      'logs': instance.logs,
      'remainingCredits': instance.remainingCredits,
    };

_$CreditLogImpl _$$CreditLogImplFromJson(Map<String, dynamic> json) =>
    _$CreditLogImpl(
      amount: (json['amount'] as num?)?.toDouble(),
      chatSessionId: json['chatSessionId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      creditsChanged: (json['creditsChanged'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      description: json['description'] as String?,
      id: json['id'] as String?,
      logType: json['logType'] as String?,
      remainingCredits: (json['remainingCredits'] as num?)?.toInt(),
      transactionId: json['transactionId'] as String?,
      userId: json['userId'] as String?,
    );

Map<String, dynamic> _$$CreditLogImplToJson(_$CreditLogImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'chatSessionId': instance.chatSessionId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'creditsChanged': instance.creditsChanged,
      'currency': instance.currency,
      'description': instance.description,
      'id': instance.id,
      'logType': instance.logType,
      'remainingCredits': instance.remainingCredits,
      'transactionId': instance.transactionId,
      'userId': instance.userId,
    };
