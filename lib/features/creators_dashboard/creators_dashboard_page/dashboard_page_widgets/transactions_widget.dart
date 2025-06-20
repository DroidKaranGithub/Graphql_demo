import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TransactionsWidget extends ConsumerWidget {
  const TransactionsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: ColorConst.cardBgColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Transactions',
                style: size14W700(
                  textColor: Colors.white,
                  lineHeight: 1.29,
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  context.push(RoutePath.transactionsListPage);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                  child: Text(
                    'View All',
                    style: size14W700(
                      textColor: ColorConst.labelColor,
                      lineHeight: 1.29,
                      letterSpacing: 0.28,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dec 20, 2024',
                            style: size14W400(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                              letterSpacing: 0.28,
                            ),
                          ),
                          Text(
                            '8:55PM',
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
                            'David Jones',
                            style: size14W400(
                              textColor: Colors.white,
                              lineHeight: 1.29,
                              letterSpacing: 0.28,
                            ),
                          ),
                          Text(
                            '**** **** **** 0123',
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
                      const SizedBox(
                        width: 20,
                      ),
                      Text(
                        r'+$5.99',
                        style: size14W700(
                          textColor: ColorConst.greenColor,
                          lineHeight: 1.29,
                          letterSpacing: 0.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Divider(
                    color: ColorConst.lineBgColor,
                    height: 2,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
