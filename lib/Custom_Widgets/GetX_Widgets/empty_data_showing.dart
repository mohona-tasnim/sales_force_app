import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'app_modules.dart';

getEmptyDataErrorDialog(BuildContext context, String errorText) {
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
              Lottie.asset("assets/lottie/nodata/106840-search-not-found.json",
                  height: 120),
              Text(errorText,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                      fontFamily: 'OpenSans')),
              SizedBox(
                height: getScreenHeight * 0.01,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  side: const BorderSide(color: getAppColor1),
                ),
                child: const Text("Exit (✓)"),
              ),
            ],
          ),
        ),
      ));
}

getEmptyDataErrorDefaultDialog(BuildContext context, String title) {
  return Get.defaultDialog(
      title: title,
      titleStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color.fromARGB(255, 224, 47, 34),
      ),
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      radius: 5,
      content: Lottie.asset("assets/lottie/nodata/106840-search-not-found.json",
          height: 120),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            side: const BorderSide(color: getAppColor1),
          ),
          child: const Text("Exit (✓)"),
        ),
      ]);
}
