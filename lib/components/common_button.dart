import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.backgroundColor = Colors.purple,
    this.textColor = Colors.white,
    this.height = 48,
    this.fontSize = 18,
    this.fontWeight = FontWeight.bold,
    this.borderRadius = 8,
    this.padding = EdgeInsets.zero,
    this.isFullWidth = true,
    this.buttonKey,
    this.semanticsLabel = '',
  });
  final String text;
  final String semanticsLabel;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final double fontSize;
  final FontWeight fontWeight;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final bool isFullWidth;
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: SizedBox(
        width: isFullWidth ? double.infinity : null,
        height: height,
        child: Semantics(
          label: semanticsLabel,
          child: ElevatedButton(
            key: buttonKey,
            onPressed: onPressed,
            
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            child: Text(
              text,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: fontWeight,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
