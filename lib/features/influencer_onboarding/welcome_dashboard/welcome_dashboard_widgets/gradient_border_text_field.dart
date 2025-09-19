import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
 
class GradientBorderTextField extends StatefulWidget {
  const GradientBorderTextField({
    required this.hintText,
    required this.controller,
    required this.focusNode,
    this.onChanged,
    this.inputFormatters,
    this.textInputAction,
    super.key,
  });
  final String hintText;
  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
 
  @override
  State<GradientBorderTextField> createState() =>
      _GradientBorderTextFieldState();
}
 
class _GradientBorderTextFieldState extends State<GradientBorderTextField> {
  late FocusNode _focusNode;
  bool isFocused = false;
 
  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
 
    _focusNode.addListener(() {
      if (mounted) {
        setState(() {
          isFocused = _focusNode.hasFocus;
        });
      }
    });
  }
 
  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: isFocused
            ? const LinearGradient(
                colors: [
                  ColorConst.gradientColor1,
                  Colors.white,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
        border: isFocused ? null : Border.all(color: ColorConst.lineBgColor),
      ),
      padding: const EdgeInsets.all(1.5), // Border thickness
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: ColorConst.cardBgColor,
        ),
        child: TextField(
          textInputAction: widget.textInputAction,
          controller: widget.controller,
          focusNode: _focusNode,
          maxLines: 5,
          minLines: 3,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: size14W400(
              textColor: ColorConst.labelColor,
              lineHeight: 1.28,
              letterSpacing: 0.28,
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
            border: InputBorder.none,
          ),
          style: size14W400(textColor: Colors.white),
        ),
      ),
    );
  }
}
