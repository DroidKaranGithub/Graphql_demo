// influencers_list_shimmer.dart
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class InfluencersListShimmer extends StatelessWidget {
  const InfluencersListShimmer({super.key, this.count = 6});
  final int count;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(
        alpha: 0.18,
      ),
      highlightColor: Colors.white.withValues(
        alpha: 0.45,
      ),
      period: const Duration(milliseconds: 1200),
      child: GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true, // <- use inside Column
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
        ),
        itemCount: count,
        itemBuilder: (_, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
                child: Row(
                  children: [
                    // avatar circle
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(width: 90, height: 10, color: Colors.white),
                          const SizedBox(height: 6),
                          Container(width: 70, height: 10, color: Colors.white),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    // trailing menu dot (square placeholder)
                    Container(width: 18, height: 10, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // image area
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
