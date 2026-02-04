import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import 'app_modules.dart';

noInternetDialog(BuildContext context) {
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
              Lottie.asset("assets/lottie/no_internet/58200-no-internet.json",
                  height: 120),
              const Text("No Internet Connection!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 221, 45, 32),
                      fontFamily: 'OpenSans')),
              SizedBox(
                height: getScreenHeight * 0.01,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'OK (✓)',
                    style: TextStyle(
                        color: getAppColor1,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ))
              /* TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'OK (✓)',
                    style: TextStyle(
                        color: getAppColor1,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  )) */
            ],
          ),
        ),
      ));
}
