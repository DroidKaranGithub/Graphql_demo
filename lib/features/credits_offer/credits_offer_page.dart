import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/credits_offer/credits_offer_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CreditsOfferPage extends ConsumerWidget {
  const CreditsOfferPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creditsOfferState = ref.watch(creditsOfferViewModelProvider);
    final viewModel = ref.read(creditsOfferViewModelProvider.notifier);
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0118),
            Color(0xFF2A0E60),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const Spacer(flex: 2),
                
                // 標題
                const Text(
                  "First One's\nOn Us",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 16),
                
                // 副標題
                const Text(
                  "Enjoy 500 free trial credits to\nget started on AvatarConnex!",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const Spacer(flex: 2),
                
                // 中間的正方形容器
                LayoutBuilder(
                  builder: (context, constraints) {
                    final containerSize = constraints.maxWidth - 32; // 考慮內邊距
                    return Container(
                      width: containerSize,
                      height: containerSize,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFF9557F1),
                          width: 1,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFF381F66), Color(0xFF100430)],
                          ),
                        ),
                        child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 三個星星圖標
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/images/icons/stars.svg',
                                width: 32,
                                height: 32,
                                color: const Color(0xFF9557F1),
                              ),
                              const SizedBox(width: 16),
                              SvgPicture.asset(
                                'assets/images/icons/stars.svg',
                                width: 32,
                                height: 32,
                                color: const Color(0xFF9557F1),
                              ),
                              const SizedBox(width: 16),
                              SvgPicture.asset(
                                'assets/images/icons/stars.svg',
                                width: 32,
                                height: 32,
                                color: const Color(0xFF9557F1),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // 額度文字
                          Text(
                            "${creditsOfferState.credits} Credits",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF9557F1),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        ),
                      ),
                    );
                  },
                ),
                
                const Spacer(flex: 3),
                
                // 底部按鈕
                CommonButton(
                  text: 'Continue',
                  onPressed: () {
                    if (!creditsOfferState.isLoading) {
                      viewModel.acceptCredits();
                      // 在實際應用中，這裡可能會導航到下一個頁面
                      // 例如：context.go('/next-page');
                      Navigator.of(context).pop();
                    }
                  },
                  backgroundColor: const Color(0xFF9557F1),
                  textColor: Colors.white,
                  borderRadius: 8,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
