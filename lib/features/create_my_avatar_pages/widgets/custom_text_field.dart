import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
 
class CustomTextField extends StatefulWidget {
  const CustomTextField({
    required this.hintText,
    required this.controller,
    required this.focusNode,
    required this.maxLines,
    required this.minLines,
    this.onChanged,
    this.suffixText,
    this.inputFormatters,
    this.textInputAction,
    this.textInputType,
    super.key,
  });
  final String hintText;
  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function(String)? onChanged;
  final int maxLines;
  final int minLines;
  final String? suffixText;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
 
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}
 
class _CustomTextFieldState extends State<CustomTextField> {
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
      padding: const EdgeInsets.all(1), // Border thickness
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: ColorConst.textFieldDenseColr,
        ),
        child: TextField(
          keyboardType: widget.textInputType,
          textInputAction: widget.textInputAction,
          controller: widget.controller,
          focusNode: _focusNode,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          onChanged: widget.onChanged,
          inputFormatters: widget.inputFormatters,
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
            suffixText: widget.suffixText,
          ),
          style: size14W400(
            textColor: Colors.white,
            lineHeight: 1.28,
            letterSpacing: 0.28,
          ),
        ),
      ),
    );
  }
}
