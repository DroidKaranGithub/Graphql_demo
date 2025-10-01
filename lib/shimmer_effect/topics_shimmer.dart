import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class TopicShimmerList extends StatelessWidget {
  const TopicShimmerList({super.key, this.itemCount = 3});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.18),
      highlightColor: Colors.white.withValues(alpha: 0.45),
      period: const Duration(milliseconds: 1200),
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 50),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, __) => const _SkeletonRow(),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: const Row(
        children: [
          _Line(width: 20, height: 20),
          SizedBox(width: 15),
          _Line(width: 80, height: 16),
          Spacer(),
          _Line(width: 15, height: 15),
        ],
      )
      ,
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.width,
    required this.height,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
