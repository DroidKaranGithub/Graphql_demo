import 'package:intl/intl.dart';

String formattedDate(String isoUtc, String dateFormate) {
  final dt =
      DateTime.parse(isoUtc).toLocal(); // drop .toLocal() if you want UTC
  return DateFormat(dateFormate).format(dt);
}

  // return DateFormat('MMM dd, yyyy').format(dt);
