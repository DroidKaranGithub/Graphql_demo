import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/video_audio_call_page/video_audi_call_viewmodel.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class RoundBorderWidget extends ConsumerWidget {
  const RoundBorderWidget({
    this.svgIcon,
    this.icon,
    this.callback,
    super.key,
  });
  final String? svgIcon;
  final IconData? icon;
  final VoidCallback? callback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(videoAudiCallViewModelProvider);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.white.withValues(
          alpha: 0.1,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 20,
        ),
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.white.withValues(
            alpha: 0.1,
          ),
        ),
        child: svgIcon == null
            ? Icon(
                icon,
                color: state.videoCamOn
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.5),
              )
            : SvgPicture.asset(
                semanticsLabel: LocalizationService.translate(
                          'video_cam_icon',
                        ),
                svgIcon!,
                colorFilter: ColorFilter.mode(
                    state.videoCamOn
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.5),
                    BlendMode.srcIn,),
              ),
      ),
    );
  }
}
