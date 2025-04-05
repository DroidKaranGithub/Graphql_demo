import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MFASelectPage extends ConsumerWidget {
  const MFASelectPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(mfaSelectViewModelProvider);
    final viewModel = ref.read(mfaSelectViewModelProvider.notifier);
    
    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/images/icons/arrow_back.svg',
            height: 24,
            width: 24,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          onPressed: () {
            // 導航返回邏輯將在這裡添加
          },
        ),
        title: SvgPicture.asset(
          'assets/images/Logo.svg',
          height: 32,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Authentication',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF9557F1),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Please choose which of these options you\'d like us to use to send a verification code.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),

            _buildOptionCard(
              context: context,
              icon: Icons.email_outlined,
              title: 'Email',
              subtitle: 'Get a code sent to ${state.email}',
              isSelected: state.selectedMethod == 'email',
              onTap: () => viewModel.selectMethod('email'),
            ),
            const SizedBox(height: 12),

            _buildOptionCard(
              context: context,
              icon: Icons.smartphone_outlined,
              title: 'SMS',
              subtitle: 'Get a code sent to ${state.phone}',
              isSelected: state.selectedMethod == 'sms',
              onTap: () => viewModel.selectMethod('sms'),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: state.selectedMethod.isEmpty ? null : viewModel.sendCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9557F1),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  disabledBackgroundColor: const Color(0xFF663CA6),
                ),
                child: const Text(
                  'Send Code',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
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
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF663CA6).withOpacity(0.3),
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
            // 移除了選中時的打勾圖標
          ],
        ),
      ),
    );
  }
}
