import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/navigation_buttons.dart';
import 'package:flutter_avatar_connex/features/terms/confirm_age_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ConfirmAgePage extends ConsumerWidget {
  const ConfirmAgePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(confirmAgeViewModelProvider.notifier);
    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF08021E),
              Color(0xFF2A0E60),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSpacing.pagePadding,
            child: Column(
              children: [
                const SizedBox(height: 35),
                Text(
                  LocalizationService.translate('welcome_to_ivatar'),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 80),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF9557F1)),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      semanticsLabel: "'union_18_plus_icon'",
                      'assets/images/icons/Union_18_icon.svg',
                      width: 140.7,
                      height: 140.7,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF9557F1),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  LocalizationService.translate(
                    'our_content_is_meant_or_users_age_18_and_older',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  semanticsLabel: LocalizationService.translate(
                    'privacy_policy_text',
                  ),
                  LocalizationService.translate('privacy_policy_text'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF9557F1),
                  ),
                ),
                const Spacer(),
                NavigationButtons(
                  nextText: LocalizationService.translate('accept'),
                  onBack: () => vm.goBack(context),
                  onNext: () => vm.startDescopeFlow(context),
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
