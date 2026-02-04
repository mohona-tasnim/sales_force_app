import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_modules.dart';

getConfirmationDialog(BuildContext context, Function() onTap) {
  return Get.dialog(
      barrierDismissible: false,
      Dialog(
        backgroundColor: Colors.transparent,
        elevation: 4,
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)),
                child: Image(
                    height: 110,
                    width: getScreenWidth,
                    fit: BoxFit.fill,
                    image: const AssetImage(
                        "assets/images/alertImage.jpg")), // alert_icon.png
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
                child: Column(
                  children: [
                    const Text("Do you want to submit?",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 24)),
                    SizedBox(
                      height: getScreenHeight * 0.01,
                    ),
                    const Text(
                        "Are you sure about the changes? If not, then press the 'No (x)' button.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.w500)),
                    SizedBox(
                      height: getScreenHeight * 0.02,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                                elevation: 4,
                                side: const BorderSide(
                                    color: Colors.red, width: 2),
                                textStyle: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold)),
                            child: const Text(
                              "No (x) ",
                              style: TextStyle(color: Colors.red),
                            )),
                        ElevatedButton(
                            onPressed: onTap,
                            style: ElevatedButton.styleFrom(
                                elevation: 4,
                                side: const BorderSide(
                                    color: Colors.green, width: 2),
                                textStyle: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold)),
                            child: const Text(
                              "Yes (✓)",
                              style: TextStyle(color: Colors.green),
                            )),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ));
}

getConfirmationDefaultDialog(BuildContext context, Function() onTap) {
  return Get.defaultDialog(
    title: "Do you want to submit?",
    titleStyle: const TextStyle(
        color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
    middleText:
        "Are you sure about the changes? If not, then press the 'No (x)' button.",
    middleTextStyle: const TextStyle(fontWeight: FontWeight.w500),
    // backgroundColor: const Color.fromARGB(255, 183, 199, 214),
    radius: 5,
    // content: Image(image: AssetImage("assets/images/alert_icon.png")),
    actions: [
      TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            "No (x)",
            style: TextStyle(
                color: Colors.red, fontSize: 24, fontWeight: FontWeight.bold),
          )),
      const SizedBox(
        width: 30,
      ),
      TextButton(
          onPressed: onTap,
          child: const Text("Yes (✓)",
              style: TextStyle(
                  color: Colors.green,
                  fontSize: 24,
                  fontWeight: FontWeight.bold))),
    ],
    /* textCancel: "NO (x)",
      cancelTextColor: Colors.red,
      onCancel: () {},
      buttonColor: Colors.blueGrey,
      textConfirm: "YES (✓)",
      confirmTextColor: Colors.green,
      onConfirm: onTap */
  );
}
