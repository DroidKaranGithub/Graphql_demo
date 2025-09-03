import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    required this.gradient,
    this.style,
    this.textAlign,
    this.maxLines,
    super.key,
  });

  final String text;
  final Gradient gradient;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      blendMode: BlendMode.srcIn, // keep only the gradient where text is drawn
      child: Text(
        text,
        maxLines: maxLines,
        textAlign: textAlign,
        style: (style ?? const TextStyle(fontSize: 32))
            .copyWith(color: Colors.white), // color is used as mask
      ),
    );
  }
}
