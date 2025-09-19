import 'package:flutter/material.dart';

class SeverityDropdown extends StatelessWidget {
  const SeverityDropdown({
    required this.value,
    required this.onChanged,
    super.key,
  });
  final String value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final severityLevels = [
      'Low - Minor inconvenience',
      'Medium - Significant difficulty',
      'High - Major barrier',
      'Critical - Cannot use feature',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Issue Severity',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF3F3F46)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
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
            items: severityLevels.map((String severity) {
              return DropdownMenuItem<String>(
                value: severity,
                child: Text(severity),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
