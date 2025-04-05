import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_viewmodel.dart';

class MFASelectPage extends ConsumerWidget {
  const MFASelectPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Using the viewmodel provider but not doing anything with it since we just need a simple text
    ref.watch(mfaSelectViewModelProvider);
    
    return const Scaffold(
      body: Center(
        child: Text('MFA Select Page'),
      ),
    );
  }
}
