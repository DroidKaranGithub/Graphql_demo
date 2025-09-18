import 'package:flutter/material.dart';

class IssueTypeDropdown extends StatelessWidget {
  const IssueTypeDropdown({
    required this.onChanged,
    super.key,
    this.value,
    this.errorText,
  });
  final String? value;
  final ValueChanged<String?> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final issueTypes = [
      'Screen Reader Compatibility',
      'Keyboard Navigation',
      'Color Contrast',
      'Text Size/Font Issues',
      'Voice Control',
      'Switch Control',
      'Focus Management',
      'Alternative Text Missing',
      'Other',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Type of Accessibility Issue',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: errorText != null ? Colors.red : const Color(0xFF3F3F46),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value?.isEmpty != true ? value : null,
            hint: const Text(
              'Select an issue type...',
              style: TextStyle(color: Color(0xFF9CA3AF)),
            ),
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              border: InputBorder.none,
              fillColor: Color(0xFF1F2937),
              filled: true,
            ),
            dropdownColor: const Color(0xFF1F2937),
            style: const TextStyle(color: Colors.white),
            items: issueTypes.map((String type) {
              return DropdownMenuItem<String>(
                value: type,
                child: Text(type),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ],
      ],
    );
  }
}
