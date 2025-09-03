import 'package:flutter/services.dart';

class MinLengthTextInputFormatter extends TextInputFormatter {
  MinLengthTextInputFormatter(this.minLength);
  final int minLength;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.length < minLength && newValue.text.isNotEmpty) {
      return oldValue;
    }
    return newValue;
  }
}
