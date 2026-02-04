import 'package:flutter/material.dart';
import 'package:get/get.dart';

const Color getAppColor1 = Color.fromARGB(255, 12, 41, 73);
const Color getAppColor2 = Color.fromARGB(255, 0, 138, 76);
Color getAppBackgroundColor = const Color.fromARGB(255, 117, 123, 231);

double getScreenHeight = Get.height;
double getScreenWidth = Get.width;

double getBorderRadius = 10.0;

changeThemeToDifferentData() {
  return Get.changeTheme(
    Get.isDarkMode ? ThemeData.light() : ThemeData.dark(),
  );
}

changeThemeToDifferentMode() {
  return Get.changeThemeMode(
    Get.isDarkMode ? ThemeMode.light : ThemeMode.dark,
  );
}
