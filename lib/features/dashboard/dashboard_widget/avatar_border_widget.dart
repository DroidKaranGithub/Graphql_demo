import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';

class GradientBorderAvatar extends StatelessWidget {
  const GradientBorderAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 80,
        height: 80,
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(width: 0.2, color: Colors.transparent),
            left: BorderSide(width: 0.2, color: Colors.transparent),
            right: BorderSide(width: 0.2, color: Colors.transparent),
            bottom: BorderSide(width: 0.2, color: Colors.transparent),
          ),
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF9557F1),
              Color(0xFFFFFFFF),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorConst.cardBgColor,
            ),
            // child: ClipOval(
            //   child: SvgPicture.asset(
            //     ImageConst.demoAvatar,
            //     fit: BoxFit.cover,
            //   ),
            // ),
          ),
        ),
      ),
    );
  }
}
