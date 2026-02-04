import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/fading_cube_loading_indicator.dart';
import '../../Home_Page/Main_Screen/home_screen.dart';

loginStatus(
    {required BuildContext context,
    required TextEditingController emailController,
    required TextEditingController passController}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator()
          /* CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ) */
          );
    },
  );

  // print("$savedServerLink/login");
  var response = await dio.post(
    logInUrl,
    // "/login",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode(
        {"xemail": emailController.text, "xpassword": passController.text}),
  );

  var result = response.data;
  print(result);

  // try {
  if (result["result"].toString() == "Success") {
    // ignore: use_build_context_synchronously
    Navigator.pop(context);

    getStorageData.write('token', result['token']!);
    getStorageData.write('xpassword', passController.text.trim());
    getStorageData.write('xsalesmanid', result['xsalesmanid']!);
    getStorageData.write('xfullname', result['xfullname']!);
    getStorageData.write('xemail', result['xemail']!);
    getStorageData.write('xmobile', result['xmobile']!);
    getStorageData.write('xaddress', result['xaddress']!);

    getStorageData.write(
        'lead_target',
        result['performance'] != null
            ? result['performance']['lead_target']
            : "");
    getStorageData.write(
        'total_lead',
        result['performance'] != null
            ? result['performance']['total_lead']
            : "");
    getStorageData.write(
        'sales_target',
        result['performance'] != null
            ? result['performance']['sales_target']
            : "");
    getStorageData.write(
        'total_sales',
        result['performance'] != null
            ? result['performance']['total_sales']
            : "");
    getStorageData.write(
        'own_target',
        result['performance'] != null
            ? result['performance']['own_target']
            : "");
    getStorageData.write(
        'total_own',
        result['performance'] != null
            ? result['performance']['total_own']
            : "");
    getStorageData.write(
        'xtotalamount',
        result['performance'] != null
            ? result['performance']['xtotalamount']
            : "");
    getStorageData.write(
        'xpaidamount',
        result['performance'] != null
            ? result['performance']['xpaidamount']
            : "");

    savedToken = result['token'];
    savedUserId = result['xsalesmanid'];
    savedUserName = result['xfullname'];
    savedUserEmail = result['xemail'];
    savedUserMobile = result['xmobile'];

    debugPrint("Login Token: ${result['token']}");
    Get.to(const HomeScreen());
  } else {
    // ignore: use_build_context_synchronously
    Navigator.pop(context);
    // ignore: use_build_context_synchronously
    getErrorDialog(context, result['message'].toString());
  }
  /* } catch (exception) {
    throw Exception("Error on server!");
  } */
}

/* Future<void> loginWithGoogleAndRegister() async {
  final GoogleSignIn googleSignIn = GoogleSignIn();

  try {
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      debugPrint("User canceled Google Sign-In");
      return;
    } else {
      debugPrint("User signed in with Google: ${googleUser.displayName}");
    }

    final response =
        await dio.post('http://192.168.10.15:3000/sales/google-login',
            options: Options(
              followRedirects: false,
              validateStatus: (status) => true,
            ),
            data: jsonEncode({
              "google_id": googleUser.id,
              "xfullname": googleUser.displayName ?? "",
              "xemail": googleUser.email,
              "xphoto": googleUser.photoUrl ?? ""
            }));

    var result = response.data;
    debugPrint(result);

    if (response.statusCode == 200) {
      final responseData = response.data;
      debugPrint("Backend response: $responseData");

      if (responseData['result'] == "Success") {
        debugPrint("Logged in! Salesman ID: ${responseData['xcus']}");
      } else {
        debugPrint("Backend rejected: ${responseData['message']}");
      }
    } else {
      debugPrint("Unexpected status code: ${response.statusCode}");
    }
  } catch (e) {
    debugPrint("Google Sign-In or API error: $e");
  }
} */
