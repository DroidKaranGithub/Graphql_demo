import 'package:intl/intl.dart';

/// Input: ISO 8601 string like "2025-09-02T20:55:00.000Z"
/// Output: "8:55 PM" 'h:mm a'
String formateTime(String isoUtc, String dateFormate, {bool useLocal = true}) {
  var dt = DateTime.parse(isoUtc);
  if (useLocal) dt = dt.toLocal(); // drop this if you want UTC time
  return DateFormat(dateFormate).format(dt);
}
