import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'app_modules.dart';

// Showing no internet widget
Widget noInternetShowingWidget(BuildContext context) {
  return const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.wifi_off,
          size: 100,
          color: Colors.grey,
        ),
        SizedBox(height: 16),
        Text(
          "No internet connection!, \nPlease check your internet connection!!",
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.red, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

// Showing no internet dialog
noInternetShowDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: appColor1,
      elevation: 4,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24))),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24)),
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
            const SizedBox(
              height: 12,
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
                      color: appColor1,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ))
          ],
        ),
      ),
    ),
  );
}
