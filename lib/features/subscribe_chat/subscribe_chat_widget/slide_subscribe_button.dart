import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/subscribe_chat_viewmodel.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class SlideSubscribeButton extends ConsumerWidget {
  const SlideSubscribeButton({
    required this.initialText,
    required this.confirmedText,
    required this.onConfirm,
    super.key,
  });

  final String initialText;
  final String confirmedText;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscribeChatViewModelProvider);
    final viewModel = ref.read(subscribeChatViewModelProvider.notifier);

    final maxWidth = MediaQuery.of(context).size.width * 0.95;
    const double sliderSize = 60;
    final maxDrag = maxWidth - sliderSize - 0.0;

    return Container(
      width: maxWidth,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1F1731), Color(0xFF3D2761)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: state.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: ColorConst.gradientColor1,
                      ),
                    )
                  : Text(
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
                if (details.delta.dx > 0.88) {
                  viewModel.updateDrag(details.delta.dx, maxDrag);
                }
              },
              onHorizontalDragEnd: (details) {
                viewModel.confirmDrag(maxDrag, onConfirm, context);
                
              },
              child: Container(
                width: sliderSize,
                height: sliderSize,
                decoration: BoxDecoration(
                  color: ColorConst.gradientColor1,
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
    );
  }
}
