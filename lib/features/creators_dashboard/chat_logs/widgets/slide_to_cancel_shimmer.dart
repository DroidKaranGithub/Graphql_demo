import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:shimmer/shimmer.dart';

class SlideToCancelShimmer extends StatefulWidget {
  const SlideToCancelShimmer({super.key});

  @override
  State<SlideToCancelShimmer> createState() => SlideToCancelShimmerState();
}

class SlideToCancelShimmerState extends State<SlideToCancelShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.4, 0), // Start slightly to the right
      end: Offset.zero, // Slide to original position
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Shimmer.fromColors(
        direction: ShimmerDirection.rtl,
        baseColor: Colors.white.withValues(
          alpha: 0.4,
        ),
        highlightColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Text(
            '',
            textDirection: TextDirection.rtl,
            style: size18W700(
              textColor: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}
