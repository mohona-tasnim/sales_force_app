import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';

Future<bool> updateLeadActivityDataController(
    {required BuildContext context,
    required int leadId,
    required String salesmanId,
    required TextEditingController shopNameController,
    required TextEditingController shopAddressController,
    required String shopType,
    required String latitude,
    required String longitude,
    required TextEditingController empNameController,
    required TextEditingController empNumberController,
    required TextEditingController empEmailController,
    required String socialLink,
    required String district,
    required String thana,
    required TextEditingController zipController,
    required String region,
    required String discussion,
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
  // print(updateLeadUrl);

  var response = await dio.post(
    updateLeadActivityUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xleadid": leadId,
      "xsalesmanid": salesmanId,
      "xshopname": shopNameController.text,
      "xshopaddress": shopAddressController.text,
      "xshoptype": shopType,
      "xlatitude": latitude,
      "xlongitude": longitude,
      "xempname": empNameController.text,
      "xempnumber": empNumberController.text,
      "xempemail": empEmailController.text,
      "xurl": socialLink,
      "xstate": district,
      "xcity": thana,
      "xzip": zipController.text,
      "xregion": region,
      "xdesc": discussion,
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
      getSuccessDialog(context, "Lead Updated Successfully!");

      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, "Wrong Inputs!, Please Check!!");

      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}
