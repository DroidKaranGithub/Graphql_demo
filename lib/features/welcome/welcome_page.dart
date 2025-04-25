import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_viewmodel.dart';
import 'package:flutter_avatar_connex/theme/spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(welcomeViewModelProvider);
    final vm = ref.read(welcomeViewModelProvider.notifier);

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
          onBackPressed: () {},
        ),
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.pagePadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF9557F1),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 80),
                Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color.fromARGB(255, 228, 162, 239),
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/icons/profile_img.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Spacer(),
                CommonButton(
                  text: 'Logout',
                  onPressed: () => vm.logout(context),
                  buttonKey: const Key('welcome_logout_button'),
                  backgroundColor: Colors.transparent,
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
