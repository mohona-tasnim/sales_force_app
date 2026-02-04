import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/fading_cube_loading_indicator.dart';

registrationDataController(
    {required BuildContext context,
    required TextEditingController nameController,
    required TextEditingController numberController,
    required TextEditingController emailController,
    required TextEditingController addressController,
    required TextEditingController nidController,
    required String districtController,
    required String thanaController,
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
  print(jsonEncode({
    "api": registrationUrl,
    "xfullname": nameController.text.trim(),
    "xmobile": numberController.text.trim(),
    "xemail": emailController.text.trim(),
    "xaddress1": addressController.text.trim(),
    "xnid": nidController.text.trim(),
    "xstate": districtController,
    "xcity": thanaController,
    "xpassword": passController.text.trim()
  }));

  var response = await dio.post(
    registrationUrl,
    //  "/registration",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xfullname": nameController.text.trim(),
      "xmobile": numberController.text.trim(),
      "xemail": emailController.text.trim(),
      "xaddress1": addressController.text.trim(),
      "xnid": nidController.text.trim(),
      "xstate": districtController,
      "xcity": thanaController,
      "xpassword": passController.text.trim()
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
      getSuccessDialog(context, "Successfully Registered!");
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      // ignore: use_build_context_synchronously
      getErrorDialog(context, result["message"].toString());
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}
