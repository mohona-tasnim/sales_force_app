import 'package:flutter/material.dart';
import 'app_modules.dart';

confirmationAlertDialog(var context,
    {required String message, required Function() onConfirm}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      elevation: 4,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
      title: Container(
          height: 18,
          width: double.infinity,
          // padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(borderRadius),
                topRight: Radius.circular(borderRadius)),
            color: Colors.red,
          )),
      titlePadding: EdgeInsets.zero,
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Image(
              height: 40,
              fit: BoxFit.fill,
              image: AssetImage("assets/images/alert_icon.png")),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Confirmation Alert!",
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  message,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
      contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actions: [
        const Divider(color: Colors.grey, thickness: 1),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
                onPressed: () {
                  Navigator.of(ctx).pop(false);
                },
                style: ElevatedButton.styleFrom(
                    elevation: 4,
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                    side: const BorderSide(color: Colors.green, width: 1),
                    shadowColor: Colors.green,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(borderRadius)),
                    textStyle: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                child: const Text(
                  " No (✘) ", // "No (✘) (✗) (X)"
                  style: TextStyle(color: Colors.green),
                )),
            Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 0),
                      elevation: 4,
                      backgroundColor: Colors.red,
                      // side: const BorderSide(color: Colors.green, width: 1),
                      shadowColor: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(borderRadius)),
                      textStyle: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold)),
                  child: const Text(
                    "Yes (✔)", // "Yes (✔) (✓)"
                    style: TextStyle(color: Colors.white),
                  )),
            ),
          ],
        ),
      ],
    ),
  );
}
