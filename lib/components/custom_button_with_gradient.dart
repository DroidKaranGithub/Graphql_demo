import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButtonWithGradient extends StatelessWidget {
  const CustomButtonWithGradient({
    required this.text,
    required this.useGradient,
    required this.onPressed,
    this.margin = 20,
    super.key,
  });
  final String text;
  final bool useGradient;
  final VoidCallback onPressed;
  final double? margin;

  @override
  Widget build(BuildContext context) {
    final gradientColors = [const Color(0xFF9557F1), const Color(0xFF792CEC)];

    return GestureDetector(
       behavior: HitTestBehavior.translucent,
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 55,
        margin: EdgeInsets.symmetric(horizontal: margin!),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: useGradient ? null : ColorConst.btnBgColor,
          gradient: useGradient
              ? LinearGradient(
                  colors: gradientColors,
                )
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.urbanist(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
