import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_avatar_connex/features/mfa_select/mfaselect_state.dart';

class MFASelectViewModel extends StateNotifier<MFASelectState> {
  MFASelectViewModel() : super(const MFASelectState());
  
  // No repository dependency as requested
}

final mfaSelectViewModelProvider = StateNotifierProvider<MFASelectViewModel, MFASelectState>((ref) {
  return MFASelectViewModel();
});
