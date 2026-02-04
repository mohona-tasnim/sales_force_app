import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'app_modules.dart';

getErrorDialog(BuildContext context, String errorText) {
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
              Lottie.asset("assets/lottie/error/90569-error.json", height: 120),
              Text(errorText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 221, 45, 32),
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
                        color: getAppColor1,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ))
            ],
          ),
        ),
      ));
}

getErrorDefaultDialog(BuildContext context, String title) {
  return Get.defaultDialog(
      title: title,
      titleStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color.fromARGB(255, 224, 47, 34),
      ),
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      radius: 5,
      content: SizedBox(
          height: 100,
          width: getScreenWidth * 0.7,
          child: Lottie.asset("assets/lottie/NoInternet/58200-no-internet.json",
              height: 120)),
      actions: [
        TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'OK (✓)',
              style: TextStyle(
                  color: getAppColor1,
                  fontWeight: FontWeight.bold,
                  fontSize: 20),
            ))
      ]);
}
