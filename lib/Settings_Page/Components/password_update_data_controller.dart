import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';

passwordUpdateDataController(
    {required BuildContext context,
    required String salesmanId,
    required TextEditingController oldPasswordController,
    required TextEditingController newPasswordController,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(
          child: CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ));
    },
  );
  

  var response = await dio.post(
    updatePasswordUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xsalesmanid": salesmanId,
      "xpassword": oldPasswordController.text,
      "xnew_password": newPasswordController.text,
      "token": token
    }),
  );

  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // Get.to(const LoginScreenNew());

      // ignore: use_build_context_synchronously
      getSuccessDialog(context, "Password Updated Successfully!");
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, "Wrong Inputs!, Please Check!!");
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}
