import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'app_modules.dart';

showSuccessAlartDialog(BuildContext context, String successText) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
      title: ClipRRect(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(borderRadius),
            topRight: Radius.circular(borderRadius)),
        child: Image.asset("assets/images/success_2.png",
            height: 130, fit: BoxFit.fill),
      ),
      content: Text(successText,
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: Colors.green, fontWeight: FontWeight.bold)),
      titlePadding: EdgeInsets.zero,
      contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actions: [
        ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(context);
            },
            style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                elevation: 4,
                backgroundColor: appColor1,
                // side: const BorderSide(color: Colors.green, width: 1),
                // shadowColor: Colors.green,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius)),
                textStyle:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            child: const Text(
              "Exit (✓)",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ))
      ],
    ),
  );
}

showSuccessDialog(
    {required BuildContext context,
    required String successText,
    required Function() onSuccess}) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(borderRadius))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset(
                "assets/lottie/success/91068-message-sent-successfully-plane.json",
                // fit: BoxFit.fill,
                height: 120),
            const SizedBox(
              height: 12,
            ),
            Text(successText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    fontFamily: 'AncizarSerif')),
            const SizedBox(
              height: 12,
            ),
            ElevatedButton(
                onPressed: onSuccess,
                child: const Text(
                  "Exit (✓)",
                  style:
                      TextStyle(color: appColor1, fontWeight: FontWeight.bold),
                ))
          ],
        ),
      ),
    ),
  );
}
