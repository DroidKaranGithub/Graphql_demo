import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/manage_subscription_page/graphql/queries/get_my_subscriptions.graphql.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_avatar_connex/widgets/format_date_iso.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TransactionsList extends ConsumerWidget {
  const TransactionsList({
    required this.transactionList,
    super.key,
  });
  final List<
          Query$GetMySubscriptions$getMySubscriptions$subscriptions$transactions>
      transactionList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      child: transactionList.isEmpty
          ? Center(
              child: Text(
                'No transactions found',
                style: size18W700(
                  textColor: Colors.white,
                ),
              ),
            )
          : ListView.builder(
              shrinkWrap: true,
              itemCount: transactionList.length,
              itemBuilder: (context, index) {
                final transactionListData = transactionList[index];
                debugPrint('BRAND NAME -> ${transactionListData.brandName}');
                return GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 15,
                    ),
                    margin: const EdgeInsets.only(top: 10),
                    decoration: const BoxDecoration(
                      color: ColorConst.cardBgColor,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          8,
                        ),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 20,
                          width: 28,
                          padding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: SvgPicture.asset(
                            semanticsLabel: LocalizationService.translate(
                              'payment_card_logo',
                            ),
                            transactionListData.brandName != null &&
                                    transactionListData.brandName!
                                        .contains('mastercard')
                                ? ImageConst.masterCardLogo
                                : ImageConst.visaCardLogo,
                            height: 22,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 2),
                              Text(
                                formatDateISO(
                                  transactionListData.transactionDate
                                      .toString(),
                                ),
                                style: size14W700(
                                  textColor: Colors.white,
                                  lineHeight: 1.28,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                transactionListData.maskedCardNumber ?? '',
                                style: size14W400(
                                  textColor: Colors.white70,
                                  lineHeight: 1.28,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Row(
                          children: [
                            Text(
                              '-\$${transactionListData.amount?.toStringAsFixed(2)}',
                              style: size14W700(
                                textColor: ColorConst.greenColor,
                                lineHeight: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
