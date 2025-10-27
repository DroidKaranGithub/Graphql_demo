import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/shimmer_effect/purchase_credit_list_shimmer.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/date_formate.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/utils/time_formate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PurchasesCreditsList extends ConsumerWidget {
  const PurchasesCreditsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(myCreditPageViewmodelProvider);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Activity',
              style: size14W700(
                textColor: Colors.white,
                lineHeight: 1.29,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            if (vm.isLoading == false &&
                (vm.getCreditLogHistoryResponse == null ||
                    vm.getCreditLogHistoryResponse?.getCreditLogHistory.logs ==
                        null ||
                    vm.getCreditLogHistoryResponse!.getCreditLogHistory.logs
                        .isEmpty))
              Center(
                child: Text(
                  LocalizationService.translate(
                    'no_purchases_found',
                  ),
                  style: size18W700(
                    textColor: Colors.white,
                  ),
                ),
              )
            else if (vm.isLoading)
              const PurchaseCreditListShimmer()
            else
              ListView.builder(
                padding: const EdgeInsets.only(bottom: 70),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: vm.getCreditLogHistoryResponse?.getCreditLogHistory
                        .logs.length ??
                    0,
                itemBuilder: (context, index) {
                  final creditsLogData = vm.getCreditLogHistoryResponse
                      ?.getCreditLogHistory.logs[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 5,
                    ),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorConst.cardBgColor,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formattedDate(
                                creditsLogData!.createdAt.toString(),
                                'MMM dd, yyyy',
                              ),
                              style: size14W400(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                                letterSpacing: 0.28,
                              ),
                            ),
                            Text(
                              formateTime(
                                creditsLogData.createdAt.toString(),
                                'h:mm a',
                              ),
                              style: size10W400(
                                textColor: Colors.white.withValues(
                                  alpha: 0.5,
                                ),
                                lineHeight: 1.6,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${creditsLogData.creditsChanged} Credits',
                              style: size14W400(
                                textColor: Colors.white,
                                lineHeight: 1.29,
                                letterSpacing: 0.28,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Text(
                          '-\$${creditsLogData.amount}',
                          style: size14W700(
                            textColor: ColorConst.greenColor,
                            lineHeight: 1.286,
                            letterSpacing: 0.28,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
