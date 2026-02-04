import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import 'app_modules.dart';

getSuccessDialog(BuildContext context, String successText) {
  return Get.dialog(
      barrierDismissible: false,
      Dialog(
        backgroundColor: getAppColor1,
        elevation: 4,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Lottie.asset(
                  "assets/lottie/success/91068-message-sent-successfully-plane.json",
                  height: 120),
              Text(successText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: 'OpenSans')),
              SizedBox(
                height: getScreenHeight * 0.01,
              ),
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'OK (✓)',
                    style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ))
            ],
          ),
        ),
      ));
}

getSuccessDefaultDialog(String title, Function() onTap) {
  return Get.defaultDialog(
      title: title,
      titleStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: getAppColor1,
      ),
      backgroundColor: const Color.fromARGB(255, 183, 199, 214),
      radius: 5,
      content: SizedBox(
          height: 100,
          width: getScreenWidth * 0.8,
          child: Lottie.asset(
              "assets/lottie/success/91068-message-sent-successfully-plane.json")),
      actions: [
        TextButton(
            onPressed: onTap,
            /* () {
              Navigator.pop(context);
            }, */
            child: const Text(
              'OK (✓)',
              style: TextStyle(
                  color: getAppColor1, fontWeight: FontWeight.bold, fontSize: 20),
            ))
      ]);
}
