import 'package:flutter/material.dart';

/// A horizontal progress bar component that shows the current step in a
/// multi-step process.
///
/// The [totalSteps] parameter defines how many steps are in the process.
/// The [currentStep] parameter (1-based) indicates which step
///  is currently active.
class ProgressBar extends StatelessWidget {
  /// Creates a progress bar.
  ///
  /// The [currentStep] must be between 1 and [totalSteps], inclusive.
  /// The [totalSteps] must be at least 1.
  const ProgressBar({
    required this.currentStep,
    required this.totalSteps,
    super.key,
    this.activeColor = Colors.white,
    this.inactiveColor,
    this.height = 4.0,
    this.spacing = 4.0,
    this.borderRadius = 2.0,
  })  : assert(
          currentStep >= 1 && currentStep <= totalSteps,
          'currentStep must be between 1 and totalSteps',
        ),
        assert(totalSteps >= 1, 'totalSteps must be at least 1');

  /// The current step (1-based index).
  final int currentStep;

  /// The total number of steps.
  final int totalSteps;

  /// The color of the active step indicators.
  final Color activeColor;

  /// The color of the inactive step indicators.
  /// If null, it will use [activeColor] with 30% opacity.
  final Color? inactiveColor;

  /// The height of each step indicator.
  final double height;

  /// The spacing between step indicators.
  final double spacing;

  /// The border radius of each step indicator.
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final effectiveInactiveColor =
        inactiveColor ?? activeColor.withValues(alpha: 0.3);

    return Row(
      children: List.generate(totalSteps * 2 - 1, (index) {
        // If it's an even index, it's a spacer
        if (index % 2 == 1) {
          return SizedBox(width: spacing);
        }

        // Otherwise it's a step indicator
        final stepIndex = (index ~/ 2) + 1; // Convert to 1-based index
        final isActive = stepIndex <= currentStep;

        return Expanded(
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: isActive ? activeColor : effectiveInactiveColor,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        );
      }),
    );
  }
}
