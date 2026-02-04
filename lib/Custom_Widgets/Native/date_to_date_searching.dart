import 'package:flutter/material.dart';

import 'app_modules.dart';
import 'date_time_format.dart';
import 'gesture_buttons.dart';

class DateToDateSearchingWidget extends StatelessWidget {
  final String startDate;
  final Function(DateTime?) startDateTime;
  final String endDate;
  final Function(DateTime?) endDateTime;
  final Function() onButtonPressed;
  const DateToDateSearchingWidget(
      {super.key,
      required this.startDate,
      required this.startDateTime,
      required this.endDate,
      required this.endDateTime,
      required this.onButtonPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      width: screenWidth,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        // crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () {
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1990),
                  lastDate: DateTime(2050),
                ).then(startDateTime);
              },
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.black),
                    borderRadius: BorderRadius.circular(borderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.calendar_month_outlined,
                          color: appColor1),
                      const SizedBox(width: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("From date,",
                              style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold)),
                          Text(
                            startDate == "" ? showFormatedDate(now) : startDate,
                            style: const TextStyle(
                                color: appColor1,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: GestureDetector(
              onTap: () {
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1990),
                  lastDate: DateTime(2050),
                ).then(endDateTime);
              },
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.black),
                    borderRadius: BorderRadius.circular(borderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.calendar_month_outlined,
                          color: appColor1),
                      const SizedBox(width: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("To date,",
                              style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold)),
                          Text(
                            endDate == "" ? showFormatedDate(now) : endDate,
                            style: const TextStyle(
                                color: appColor1,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  )),
            ),
          ),
          const SizedBox(width: 8),
          GestureButtonWithIcon(
              height: 44,
              text: "Go",
              icon: Icons.search,
              onTap: onButtonPressed)
        ],
      ),
    );
  }
}
