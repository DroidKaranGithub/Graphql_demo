import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class SlideConfirmButton extends ConsumerWidget {
  const SlideConfirmButton({
    required this.initialText,
    required this.confirmedText,
    required this.onConfirm,
    required this.semanticLable,
    super.key,
  });

  final String initialText;
  final String confirmedText;
  final String semanticLable;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addCreditsViewModelProvider);
    final viewModel = ref.read(addCreditsViewModelProvider.notifier);

    final maxWidth = MediaQuery.of(context).size.width * 0.9;
    const double sliderSize = 60;
    final maxDrag = maxWidth - sliderSize - 0.0;

    return Semantics(
      label: semanticLable,
      child: Container(
        width: maxWidth,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  state.isConfirmed ? confirmedText : initialText,
                  key: ValueKey<bool>(state.isConfirmed),
                  style: GoogleFonts.urbanist(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            Positioned(
              left: state.dragPosition,
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  if (state.paymentMethodId != null) {
                    if (details.delta.dx > 0.88) {
                      viewModel.updateDrag(details.delta.dx, maxDrag);
                    }
                  } else {
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   SnackBar(
                    //     behavior: SnackBarBehavior.floating,
                    //     content: Text(
                    //       'Please select the payment method',
                    //       style: size16W600(
                    //         textColor: Colors.white,
                    //       ),
                    //     ),
                    //     backgroundColor: ColorConst.fontAppColor,
                    //   ),
                    // );
                  }
                },
                onHorizontalDragEnd: (details) {
                  viewModel.confirmDrag(maxDrag, onConfirm, context);
                },
                child: Container(
                  width: sliderSize,
                  height: sliderSize,
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B5CF6), Color(0xFF9333EA)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    state.isConfirmed
                        ? Icons.check_circle_outline_rounded
                        : Icons.arrow_circle_right_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
