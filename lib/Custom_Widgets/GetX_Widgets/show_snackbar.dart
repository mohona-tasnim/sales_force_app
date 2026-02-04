import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_modules.dart';

getSnackBarAlart(String title, String detailMessage) {
  return Get.snackbar(
    title, detailMessage,
    snackPosition: SnackPosition.TOP,
    colorText: Colors.white,
    backgroundColor: Colors.black54,
    borderRadius: 10,
    borderColor: Colors.red,
    borderWidth: 2,
    margin: const EdgeInsets.only(top: 100, left: 30, right: 30),
    // isDismissible: true,
    shouldIconPulse: true,
    icon: const Icon(
      Icons.error_outline_rounded,
      color: Colors.red,
    ),
    showProgressIndicator: true,
    progressIndicatorBackgroundColor: Colors.red,
    progressIndicatorValueColor:
        const AlwaysStoppedAnimation<Color>(getAppColor2),
    duration: const Duration(seconds: 3),
    // animationDuration: const Duration(milliseconds: 3000),
    forwardAnimationCurve: Curves.bounceInOut,
    /* backgroundGradient: LinearGradient(
        colors: [Colors.red, Colors.green],
      ) */
  );
}

getShowSnackBarAlart({required bool isSuccessed, required String messageText}) {
  return Get.showSnackbar(GetSnackBar(
    // title: "title",
    // message: messageText,
    // borderColor: Colors.white,
    // borderWidth: 1,
    icon: Icon(Icons.error_outline_rounded,
        color: isSuccessed ? Colors.green : Colors.red),
    maxWidth: getScreenWidth * 0.8,
    barBlur: 4,
    messageText: Center(
        child: Text(messageText,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: isSuccessed ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold))),
    snackPosition: SnackPosition.TOP,
    snackStyle: SnackStyle.FLOATING,
    showProgressIndicator: true,
    progressIndicatorBackgroundColor: Colors.red,
    progressIndicatorValueColor:
        const AlwaysStoppedAnimation<Color>(getAppColor2),
    shouldIconPulse: true,
    margin: const EdgeInsets.fromLTRB(8, 0, 8, 8),
    padding: const EdgeInsets.all(8),
    backgroundColor: Colors.blueGrey.shade200,
    duration: const Duration(seconds: 3),
    borderRadius: 5,
  ));
}
