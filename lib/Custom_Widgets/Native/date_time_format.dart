import 'package:intl/intl.dart';

var now = DateTime.now();
DateTime date = DateTime(now.year, now.month, now.day);
var d = date.toString().substring(0, 0);

String localTime =
    DateTime.now().toLocal().toIso8601String(); // 2024-09-23T11:39:23.345973
String localTimeZoneName = now.timeZoneName;
Duration timeZoneOffset = now.timeZoneOffset;

DateFormat formatter = DateFormat('yyyy-MM-dd'); // yyyy-MM-dd => 2024-09-03
String formattedDate = formatter.format(now); // dd-MM-yyyy => 03-09-2024

String showFormatedDate(DateTime dateTime) {
  return DateFormat('dd-MM-yyyy') // dd MMM, yyyy => 03 Jan, 2024
      .format(dateTime); // "d MMMM, yyyy" => 3 September, 2024
}

String postFormatedDate(DateTime dateTime) {
  return DateFormat('yyyy-MM-dd')
      .format(dateTime); // "dd MMM, yyyy" => 07 Sep, 2024
}

String formatedTime(DateTime dateTime) {
  // hh:mm:ss
  return DateFormat('hh:mm').format(dateTime);
}
