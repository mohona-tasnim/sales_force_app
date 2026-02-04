import 'package:flutter/material.dart';
import 'package:get/get.dart';

// const Color(0xFFE0F7FA),
const Color appColor1 = Color.fromARGB(255, 12, 41, 73);
const Color appColor2 = Color.fromARGB(255, 0, 138, 76);
Color appBackgroundColor = const Color.fromARGB(255, 117, 123, 231);

const Color blackColor = Color.fromARGB(255, 15, 15, 15);
const Color whiteColor = Color.fromARGB(255, 255, 255, 255);

const Gradient gradientColors = LinearGradient(
  colors: [appColor1, appColor2],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  // stops: [0.2, 0.50, 0.75, 1.0],
);

double screenHeight = Get.height;
double screenWidth = Get.width;

double borderRadius = 10.0;

double setWidgetHeight(var context) {
  return MediaQuery.of(context).size.height;
}

double setWidgetWidth(var context) {
  return MediaQuery.of(context).size.width;
}

/* AppBar appBar = AppBar(
      title: const Text('Demo'),
    );
    var bodyHeight = MediaQuery.of(context).size.height -
        -appBar.preferredSize.height -
        MediaQuery.of(context).padding.top;
    print((appBar.preferredSize.height  + MediaQuery.of(context).padding.top) / h); */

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
