import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/otp/otp_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpPage extends ConsumerWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(otpViewModelProvider);
    
    return const Scaffold(
      body: Center(
        child: Text('OTP Page'),
      ),
    );
  }
}
