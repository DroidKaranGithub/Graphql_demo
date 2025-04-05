import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/login/login_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 监听 LoginViewModel 的状态
    ref.watch(loginViewModelProvider);

    return const Scaffold(
      body: Center(
        child: Text(
          'Login Page',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
