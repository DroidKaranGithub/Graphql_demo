import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/welcome/welcome_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(welcomeViewModelProvider);
    
    return const Scaffold(
      body: Center(
        child: Text('Welcome to Flutter Avatar Connex'),
      ),
    );
  }
}
