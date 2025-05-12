// Text style

import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle appTextsyle = const TextStyle();

TextStyle size14W700({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 14,
      fontWeight: FontWeight.w700,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size14W500({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size14W400({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size32W700({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 32,
      fontWeight: FontWeight.w700,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size32W600({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 32,
      fontWeight: FontWeight.w600,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size20W500({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );

TextStyle size12W900({
  Color? textColor,
  double? letterSpacing,
  double? lineHeight,
}) =>
    GoogleFonts.urbanist(
      textStyle: appTextsyle,
      color: textColor ?? ColorConst.fontAppColor,
      fontSize: 12,
      fontWeight: FontWeight.w900,
      letterSpacing: letterSpacing ?? 0,
      height: lineHeight ?? 0,
    );
