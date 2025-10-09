import 'package:intl/intl.dart';

String formatDateISO(String inputDate) {
  try {
    // Parse input ISO string (e.g. 2025-09-19T05:37:36.000Z)
    final dateTime = DateTime.parse(inputDate);

    // Format to "December 16, 2024"
    final formatter = DateFormat('MMMM dd, yyyy');
    return formatter
        .format(dateTime.toLocal()); // toLocal() adjusts to device timezone
  } catch (e) {
    return '';
  }
}

String formatMessageDate(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));
  final msgDate = DateTime(date.year, date.month, date.day);

  if (msgDate == today) {
    return 'Today';
  } else if (msgDate == yesterday) {
    return 'Yesterday';
  } else {
    return DateFormat('EEE, dd MMM').format(date); // e.g. Sat, 04 Oct
  }
}
