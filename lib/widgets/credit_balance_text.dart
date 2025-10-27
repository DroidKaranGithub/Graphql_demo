import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreditBalanceText extends ConsumerWidget {
  const CreditBalanceText({
    required this.style,
    super.key,
  });
  final TextStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final credits = ref.watch(
      myCreditPageViewmodelProvider.select(
        (s) =>
            s.getCreditLogHistoryResponse?.getCreditLogHistory.remainingCredits,
      ),
    );
    return Text(
      credits?.toString() ?? '0',
      style: style,
    );
  }
}
