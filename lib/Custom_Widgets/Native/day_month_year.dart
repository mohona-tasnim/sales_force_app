List<String> yearDropDownValues = List.generate(
  50,
  (index) => (DateTime.now().year - 10 + index).toString(),
);

List monthDropDownValues = [
  "January",
  "February",
  "March",
  "April",
  "May",
  "June",
  "July",
  "August",
  "September",
  "October",
  "November",
  "December"
];
List<String> monthNumberDropDownValues = List.generate(
  DateTime.now().month.bitLength,
  (index) => (DateTime.now().month - 10 + index).toString(),
);

List<String> dayDropDownValues = List.generate(
  31,
  (index) => (index + 1).toString(),
);
