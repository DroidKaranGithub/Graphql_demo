// get_subscriber_count_across_all_plans.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_subscriber_count_across_all_plans.freezed.dart';
part 'get_subscriber_count_across_all_plans.g.dart';

@freezed
class GetSubscriberCountAcrossAllPlans
    with _$GetSubscriberCountAcrossAllPlans {
  const factory GetSubscriberCountAcrossAllPlans({
    int? totalSubscribers,
  }) = _GetSubscriberCountAcrossAllPlans;

  factory GetSubscriberCountAcrossAllPlans.fromJson(
    Map<String, dynamic> json,
  ) => _$GetSubscriberCountAcrossAllPlansFromJson(json);
}
