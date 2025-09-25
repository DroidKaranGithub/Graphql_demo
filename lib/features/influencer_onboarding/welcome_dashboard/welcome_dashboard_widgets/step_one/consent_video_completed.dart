import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/custom_button_with_gradient.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/influencer_onboarding_viewmodel.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/welcome_dashboard_widgets/step_one/id_verification_widget.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ConsentVideoCompleted extends ConsumerStatefulWidget {
  const ConsentVideoCompleted({super.key});

  @override
  ConsumerState<ConsentVideoCompleted> createState() =>
      _ConsentVideoCompletedState();
}

class _ConsentVideoCompletedState extends ConsumerState<ConsentVideoCompleted>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final gradientColors = [const Color(0xFF9557F1), const Color(0xFF792CEC)];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..forward();

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildCheckmark() {
    return Semantics(
      label: LocalizationService.translate(
        'success_animation_icon',
      ),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return CustomPaint(
            painter: CheckmarkPainter(
              progress: _animation.value,
              colors: gradientColors,
            ),
            size: const Size(120, 120),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.watch(creatorsOnboardingViewmodelProvider.notifier);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCheckmark(),
              const SizedBox(height: 32),
              Text(
                semanticsLabel: 'Your consent video has been uploaded.',
                'Your consent video has been uploaded.',
                style: size20W500(
                  textColor: Colors.white,
                  lineHeight: 1.6,
                  // letterSpacing: 0
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 100),
                child: Text(
                  textAlign: TextAlign.center,
                  semanticsLabel: '''
              The video is securely uploaded and only used for verification purposes.''',
                  '''The video is securely uploaded and only used for verification purposes.''',
                  style: size16W400(
                    textColor: Colors.white70,
                    lineHeight: 1.6,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: CustomButtonWithGradient(
              text: LocalizationService.translate(
                'continue',
              ),
              onPressed: () {
                debugPrint('CLICK');
                
                context..pop()
                ..pop();
               
              },
              useGradient: true,
            ),
          ),
        ],
      ),
    );
  }
}

class CheckmarkPainter extends CustomPainter {
  CheckmarkPainter({required this.progress, required this.colors});
  final double progress;
  final List<Color> colors;
  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    const strokeWidth = 6.0;

    final rect =
        Rect.fromCircle(center: Offset(radius, radius), radius: radius);
    final gradient = SweepGradient(
      endAngle: 3.14 * 2,
      colors: colors,
    );

    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw circle
    canvas.drawArc(
      Rect.fromLTWH(
        strokeWidth / 2,
        strokeWidth / 2,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      -3.14 / 2,
      3.14 * 2 * progress,
      false,
      paint,
    );

    // Draw checkmark
    if (progress > 0.7) {
      final checkProgress = (progress - 0.7) / 0.3;
      final path = Path()
        ..moveTo(size.width * 0.32, size.height * 0.53)
        ..lineTo(size.width * 0.45, size.height * 0.65)
        ..lineTo(size.width * 0.68, size.height * 0.4);

      final checkPaint = Paint()
        ..color = colors.last
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      final totalLength = path.computeMetrics().first.length * checkProgress;
      final extractPath = Path();
      for (final metric in path.computeMetrics()) {
        extractPath.addPath(metric.extractPath(0, totalLength), Offset.zero);
      }
      canvas.drawPath(extractPath, checkPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
