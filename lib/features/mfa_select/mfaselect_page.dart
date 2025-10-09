// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_viewmodel.dart'
    as mfa_viewmodel;
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MFASelectPage extends ConsumerWidget {
  const MFASelectPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = mfa_viewmodel.mfaSelectViewModelProvider;
    final mfaSelectState = ref.watch(provider);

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
        appBar: CommonAppBar(
          key: const Key('mfa_select_app_bar'),
          onBackPressed: () {},
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                LocalizationService.translate('authentication'),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9557F1),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                LocalizationService.translate('authentication_subtitle'),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 24),
              _buildOptionCard(
                context: context,
                icon: Icons.email_outlined,
                title: LocalizationService.translate('email'),
                subtitle:
                    '''${LocalizationService.translate('get_code_send_to')} ${mfaSelectState.email}''',
                isSelected: mfaSelectState.selectedMethod == 'email',
                onTap: () => ref.read(provider.notifier).selectMethod('email'),
              ),
              const SizedBox(height: 12),
              _buildOptionCard(
                context: context,
                icon: Icons.smartphone_outlined,
                title: LocalizationService.translate('sms'),
                subtitle:
                    '''${LocalizationService.translate('get_code_send_to')} ${mfaSelectState.phone}''',
                isSelected: mfaSelectState.selectedMethod == 'sms',
                onTap: () => ref.read(provider.notifier).selectMethod('sms'),
              ),
              const SizedBox(height: 12),
              _buildOptionCard(
                context: context,
                icon: Icons.security_outlined,
                title: LocalizationService.translate('totp'),
                subtitle: LocalizationService.translate(
                  'get_code_from_yopur_authenticated_app',
                ),
                isSelected: mfaSelectState.selectedMethod == 'totp',
                onTap: () => ref.read(provider.notifier).selectMethod('totp'),
              ),
              const SizedBox(height: 32),
              CommonButton(
                semanticsLabel: LocalizationService.translate(
                  'send_code_button',
                ),
                text: LocalizationService.translate('send_code'),
                buttonKey: const Key('send_code_button'),
                backgroundColor: mfaSelectState.selectedMethod.isEmpty
                    ? const Color(0xFF381F66)
                    : const Color(0xFF9557F1),
                onPressed: mfaSelectState.selectedMethod.isEmpty
                    ? () {}
                    : () => ref.read(provider.notifier).sendCode(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF663CA6) : const Color(0xFF100430),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF663CA6).withValues(
                  alpha: 0.3,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF9557F1),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
