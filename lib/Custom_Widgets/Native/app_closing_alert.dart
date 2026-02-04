import 'package:flutter/material.dart';

import 'app_modules.dart';

appClosingAlert(
    {required BuildContext context,
    required String message,
    required Function() onAgreeButton}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      elevation: 4,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
      title: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius)),
          color: Colors.blueGrey.shade100,
        ),
        child: const Row(
          children: [
            Image(
                height: 24,
                width: 24,
                fit: BoxFit.fill,
                image: AssetImage("assets/images/alert_icon.png")),
            Padding(
              padding: EdgeInsets.only(left: 8.0),
              child: Text(
                "Exit Alert!",
                textAlign: TextAlign.left,
                style: TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(255, 240, 50, 36),
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
      titlePadding: EdgeInsets.zero,
      content: Text(
        message,
        // "Are you sure you want to exit \nthis application?",
        textAlign: TextAlign.left,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
                onPressed: () {
                  Navigator.of(ctx).pop(false);
                  // Navigator.pop(context, false);
                },
                style: ElevatedButton.styleFrom(
                    elevation: 4,
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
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
              padding: const EdgeInsets.only(left: 16.0),
              child: ElevatedButton(
                  onPressed: onAgreeButton,
                  /*  () {
                    if (Platform.isAndroid) {
                      SystemNavigator.pop();
                    } else if (Platform.isIOS) {
                      exit(0);
                    }
                  }, */
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 0),
                      elevation: 4,
                      backgroundColor: Colors.white,
                      side: const BorderSide(color: Colors.red, width: 1),
                      shadowColor: Colors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(borderRadius)),
                      textStyle: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold)),
                  child: const Text(
                    "Yes (✔)", // "Yes (✔) (✓)"
                    style: TextStyle(color: Colors.red),
                  )),
            ),
          ],
        ),
      ],
    ),
  );
}
