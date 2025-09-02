// get_credit_log_history.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_credit_log_history.freezed.dart';
part 'get_credit_log_history.g.dart';


@freezed
class GetCreditLogHistoryEnvelope with _$GetCreditLogHistoryEnvelope {
  const factory GetCreditLogHistoryEnvelope({
     GetCreditLogHistoryData? data,
  }) = _GetCreditLogHistoryEnvelope;

  factory GetCreditLogHistoryEnvelope.fromJson(Map<String, dynamic> json) =>
      _$GetCreditLogHistoryEnvelopeFromJson(json);
}

@freezed
class GetCreditLogHistoryData with _$GetCreditLogHistoryData {
  const factory GetCreditLogHistoryData({
     GetCreditLogHistory? getCreditLogHistory,
  }) = _GetCreditLogHistoryData;

  factory GetCreditLogHistoryData.fromJson(Map<String, dynamic> json) =>
      _$GetCreditLogHistoryDataFromJson(json);
}

/// ─────────────────────────────────────────────────────────────────────────
/// Core model you asked for: getCreditLogHistory
/// ─────────────────────────────────────────────────────────────────────────

@freezed
class GetCreditLogHistory with _$GetCreditLogHistory {
  const factory GetCreditLogHistory({
     List<CreditLog>? logs,
     int? remainingCredits,
  }) = _GetCreditLogHistory;

  factory GetCreditLogHistory.fromJson(Map<String, dynamic> json) =>
      _$GetCreditLogHistoryFromJson(json);
}

/// Individual log entry
@freezed
class CreditLog with _$CreditLog {
  const factory CreditLog({
     double? amount,
    String? chatSessionId,
     DateTime? createdAt,
      int? creditsChanged,
      String? currency,
      String? description,
      String? id,
      String? logType, // e.g. "PURCHASE"
      int? remainingCredits,
      String? transactionId,
      String? userId,
  }) = _CreditLog;

  factory CreditLog.fromJson(Map<String, dynamic> json) =>
      _$CreditLogFromJson(json);
}
