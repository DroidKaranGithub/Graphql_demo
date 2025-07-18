import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class TermsOfUsePage extends ConsumerWidget {
  const TermsOfUsePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.go(RoutePath.ageConfirmation),
        ),
        title: Center(
          child: SvgPicture.asset(
            semanticsLabel: LocalizationService.translate('new_app_bar_icon'),
            'assets/images/Logo.svg',
            height: 24,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        actions: const [
          SizedBox(width: 48),
        ],
      ),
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
        child: Container(
          margin: const EdgeInsets.only(top: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF100430),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        semanticsLabel:
                            LocalizationService.translate('terms_of_use'),
                        LocalizationService.translate('terms_of_use'),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9557F1),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'terms_of_use_text',
                        ),
                        LocalizationService.translate('terms_of_use_text'),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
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
                          color: Color(0xFF9557F1),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'terms_of_use_description',
                        ),
                        LocalizationService.translate(
                          'terms_of_use_description',
                        ),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        semanticsLabel: LocalizationService.translate(
                          'changes_to_talent_terms_and_services',
                        ),
                        LocalizationService.translate(
                          'changes_to_talent_terms_and_services',
                        ),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9557F1),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        LocalizationService.translate('text1'),
                        semanticsLabel: LocalizationService.translate('text1'),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
