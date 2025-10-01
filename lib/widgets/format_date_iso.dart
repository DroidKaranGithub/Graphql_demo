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
