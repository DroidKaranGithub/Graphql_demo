import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/navigation_buttons.dart';
import 'package:flutter_avatar_connex/features/terms/terms_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TermsPage extends ConsumerWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final termsState = ref.watch(termsViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      appBar: CommonAppBar(
        key: const Key('terms_app_bar'),
        onBackPressed: () =>
            ref.read(termsViewModelProvider.notifier).goBack(context),
      ),
      body: Row(
        children: [
          Expanded(
            child: _buildAgeConfirmationSection(context, ref, termsState),
          ),
          Expanded(
            child: _buildTermsSection(context, ref, termsState),
          ),
        ],
      ),
    );
  }

  Widget _buildAgeConfirmationSection(
    BuildContext context,
    WidgetRef ref,
    termsState,
  ) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            semanticsLabel: LocalizationService.translate('welcome_to'),
            LocalizationService.translate('welcome_to'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            semanticsLabel: LocalizationService.translate('avatar_connex'),
            LocalizationService.translate('avatar_connex'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
          ),
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF9557F1)),
            ),
            child: Center(
              child: Text(
                semanticsLabel: LocalizationService.translate('18+'),
                LocalizationService.translate('18+'),
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9557F1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            semanticsLabel: LocalizationService.translate(
              'our_content_is_meant_for',
            ),
            LocalizationService.translate('our_content_is_meant_for'),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          Text(
            semanticsLabel: LocalizationService.translate(
              'users_age_18_and_older',
            ),
            LocalizationService.translate(
              'users_age_18_and_older',
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
             behavior: HitTestBehavior.translucent,
            onTap: () => ref
                .read(termsViewModelProvider.notifier)
                .toggleAgeConfirmation(),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    semanticsLabel: LocalizationService.translate(
                      'by_continuing_you_agree_to_our',
                    ),
                    text: LocalizationService.translate(
                      'by_continuing_you_agree_to_our',
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  TextSpan(
                    text: LocalizationService.translate('terms_of_use'),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF9557F1),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(
                    text: LocalizationService.translate(
                      'and_acknowledge_that_you_understand_the',
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  TextSpan(
                    text: LocalizationService.translate('privacy_policy'),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF9557F1),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(
                    text: '.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          NavigationButtons(
            nextText: LocalizationService.translate('accept'),
            onBack: () =>
                ref.read(termsViewModelProvider.notifier).goBack(context),
            onNext: () =>
                ref.read(termsViewModelProvider.notifier).acceptTerms(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsSection(BuildContext context, WidgetRef ref, termsState) {
    return Container(
      color: const Color(0xFF100430),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: LocalizationService.translate('back_arrow'),
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              Text(
                semanticsLabel: LocalizationService.translate('terms_of_use'),
                LocalizationService.translate('terms_of_use'),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    semanticsLabel: LocalizationService.translate(
                      'terms_of_use_text',
                    ),
                    LocalizationService.translate('terms_of_use_text'),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    semanticsLabel: LocalizationService.translate(
                      'important_notice_regarding_arbitration',
                    ),
                    LocalizationService.translate(
                      'important_notice_regarding_arbitration',
                    ),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    semanticsLabel: LocalizationService.translate(
                      'terms_of_use_description',
                    ),
                    LocalizationService.translate(
                      'terms_of_use_description',
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
