import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(welcomeViewModelProvider);
    final vm = ref.read(welcomeViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A1E), // 深紫色背景
      appBar: const CommonAppBar(
        key: Key('welcome_app_bar'),
        showBackButton: false,
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(height: 40),
                    // 圆形头像
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.purple, width: 2),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/welcome_icon.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // 用户名称
                    Text(
                      state.userName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // 用户 handle
                    Text(
                      state.userHandle,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.purple,
                      ),
                    ),
                    const Spacer(),

                    CommonButton(
                      text: 'Continue',
                      buttonKey: const Key('continue_button'),
                      padding: const EdgeInsets.only(bottom: 40),
                      onPressed: () => vm.continueToMainApp(context),
                    ),

                    CommonButton(
                      text: 'Logout',
                      buttonKey: const Key('logout_button'),
                      padding: const EdgeInsets.only(bottom: 40),
                      onPressed: () => vm.logout(context),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
