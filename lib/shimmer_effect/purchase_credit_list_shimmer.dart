import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PurchaseCreditListShimmer extends StatelessWidget {
  const PurchaseCreditListShimmer({super.key, this.itemCount = 10});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.18),
      highlightColor: Colors.white.withValues(alpha: 0.45),
      period: const Duration(milliseconds: 1200),
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 70),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount:  itemCount,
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
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Line(width: 110, height: 14),
              SizedBox(height: 8),
              _Line(width: 50, height: 10, alpha: 0.6),
            ],
          ),
          SizedBox(width: 12),
          _Line(width: 100, height: 14),
          SizedBox(width: 12),
          _Line(width: 50, height: 16),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.width,
    required this.height,
    this.alpha = 0.9,
  });

  final double width;
  final double height;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
