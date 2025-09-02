import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PurchasesCreditsList extends ConsumerWidget {
  const PurchasesCreditsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            ListView.builder(
                padding: const EdgeInsets.only(bottom: 70),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 15,
              itemBuilder: (context, index) {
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
