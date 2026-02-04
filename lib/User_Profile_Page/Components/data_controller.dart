import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Login_Page/Main_Screen/login_screen_new.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/fading_cube_loading_indicator.dart';

profileUpdateDataController(
    {required BuildContext context,
    required String salesmanId,
    required TextEditingController nameController,
    required TextEditingController numberController,
    required TextEditingController emailController,
    required TextEditingController addressController,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );

  var response = await dio.post(
    updateProfileUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xsalesmanid": salesmanId,
      "xfullname": nameController.text,
      "xmobile": numberController.text,
      "xemail": emailController.text,
      "xaddress": addressController.text,
      "token": token
    }),
  );

  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getSuccessDialog(context, "Profile Updated Successfully!");

      Get.to(const LoginScreenNew());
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
