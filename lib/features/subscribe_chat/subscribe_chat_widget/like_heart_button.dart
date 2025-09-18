import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/provider/token_version_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LikeHeartButton extends ConsumerWidget {
  const LikeHeartButton({
    required this.id, // unique key per influencer/item
    required this.initialIsLiked, // e.g., listData.isLiked ?? false
    super.key,
    this.onToggle, // optional: call your API here
    this.tooltip,
    this.iconColor,
  });

  final String id;
  final bool initialIsLiked;
  final ValueChanged<bool>? onToggle;
  final String? tooltip;
  final Color? iconColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liked = ref.watch(likeStateProvider(id)) ?? initialIsLiked;
    final tick = ref.watch(likeBounceTickProvider(id)); // triggers animation

    void toggle() {
      // Update state
      ref.read(likeStateProvider(id).notifier).state = !liked;
      // Nudge the animation
      ref.read(likeBounceTickProvider(id).notifier).state = tick + 1;
      // Callback to hit your backend if needed
      onToggle?.call(!liked);
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.elasticOut,
      switchOutCurve: Curves.elasticIn,
      transitionBuilder: (child, animation) {
        // Bounce pop-in
        return ScaleTransition(scale: animation, child: child);
      },
      // Key matters: change when state OR tick changes to replay the animation
      child: _HeartShell(
        key: ValueKey('heart-$id-$liked-$tick'),
        liked: liked,
        onPressed: toggle,
        tooltip: tooltip,
        iconColor: iconColor,
      ),
    );
  }
}

class _HeartShell extends StatelessWidget {
  const _HeartShell({
    required this.liked,
    required this.onPressed,
    super.key,
    this.tooltip,
    this.iconColor,
  });

  final bool liked;
  final VoidCallback onPressed;
  final String? tooltip;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white30,
      child: IconButton(
        // `withValues` is experimental; use withOpacity for safety
        highlightColor: Colors.white.withValues(
          alpha: 0.1,
        ),
        tooltip: tooltip ?? 'Favorite',
        onPressed: onPressed,
        icon: Icon(
          liked ? Icons.favorite : Icons.favorite_border_outlined,
          color: iconColor ?? Colors.pink, // or ColorConst.gradientColor1
        ),
      ),
    );
  }
}
