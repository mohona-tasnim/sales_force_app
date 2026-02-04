import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/fading_cube_loading_indicator.dart';

Future<bool> createLeadDataController(
    {required BuildContext context,
    required String salesmanId,
    required String salesmanName,
    required TextEditingController shopNameController,
    required TextEditingController shopAddressController,
    required String shopType,
    required String shopImage,
    required String latitude,
    required String longitude,
    required TextEditingController ownerNameController,
    required TextEditingController ownerNumberController,
    required TextEditingController emailController,
    required String district,
    required String thana,
    required TextEditingController zipController,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );

  // print(addLeadsUrl);
  var response = await dio.post(
    "/create-lead",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xsalesmanid": salesmanId,
      "xsalesmanname": salesmanName,
      "xshopname": shopNameController.text,
      "xshopaddress": shopAddressController.text,
      "xshoptype": shopType,
      "xshopimg": shopImage,
      "xlatitude": latitude,
      "xlongitude": longitude,
      "xshopownername": ownerNameController.text,
      "xshopownernumber": ownerNumberController.text,
      "xshopowneremail": emailController.text,
      "xstate": district,
      "xcity": thana,
      "xzip": zipController.text,
      "xstatus": 2,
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
      getSuccessDialog(context, "Lead Added Successfully!");

      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, result["message"].toString());

      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

List allLeadsList = [].obs;
getAllLeadsDataController(
    {required BuildContext context,
    required String salesmanId,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );

  var response = await dio.post(
    "read-all-lead",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({"xsalesmanid": salesmanId, "token": token}),
  );
  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      allLeadsList.clear();

      for (var items in result["data"]) {
        if (items["xstatus"] == 1 || items["xstatus"] == 2) {
          allLeadsList.add(items);
        }
      }
      // print(allLeadsList);
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, "Something went wrong!, Please try again!");
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

Future<bool> updateLeadDataController(
    {required BuildContext context,
    required int leadId,
    required String salesmanId,
    required String salesmanName,
    required TextEditingController shopNameController,
    required TextEditingController shopAddressController,
    required String shopType,
    required String shopImage,
    required String latitude,
    required String longitude,
    required TextEditingController ownerNameController,
    required TextEditingController ownerNumberController,
    required TextEditingController emailController,
    required String district,
    required String thana,
    required TextEditingController zipController,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );
  // print(updateLeadUrl);

  var response = await dio.post(
    "/update-lead",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xleadid": leadId,
      "xsalesmanid": salesmanId,
      "xsalesmanname": salesmanName,
      "xshopname": shopNameController.text,
      "xshopaddress": shopAddressController.text,
      "xshoptype": shopType,
      "xshopimg": shopImage,
      "xlatitude": latitude,
      "xlongitude": longitude,
      "xshopownername": ownerNameController.text,
      "xshopownernumber": ownerNumberController.text,
      "xshopowneremail": emailController.text,
      "xstate": district,
      "xcity": thana,
      "xzip": zipController.text,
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

Future<bool> updateLeadStatusDataController(
    {required BuildContext context,
    required int leadId,
    required String salesmanId,
    required int status,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );

  var response = await dio.post(
    "/update-status",
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xleadid": leadId,
      "xsalesmanid": salesmanId,
      "xstatus": status,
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
      getSuccessDialog(context, "Status Successfully Updated!");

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

Future<bool> deleteLeadDataController(
    {required BuildContext context,
    required String salesmanId,
    required int leadid,
    required String token}) async {
  showDialog(
    context: context,
    builder: (context) {
      return const Center(child: FadingCubeLoadingIndicator());
    },
  );

  var response = await dio.post(
    deleteLeadUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode(
        {"xsalesmanid": salesmanId, "xleadid": leadid, "token": token}),
  );
  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      // allLeadsList.removeWhere((element) => element["xleadid"] == leadid);

      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getSuccessDialog(context, "Lead Successfully Deleted!");

      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, "Something went wrong!, Please try again!!");

      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}


/* Future<LeadsDataModel> getAllLeadsDataController({
  required BuildContext context,
  required String salesmanId,
  required String token,
}) async {
  // Show loading indicator
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(
      child: CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ),
    ),
  );

  try {
    final response = await dio.post(
      getAllLeadsUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
      data: jsonEncode({"xsalesmanid": salesmanId, "token": token}),
    );

    final result = response.data;

    if (result["result"].toString() == "Success") {
      return LeadsDataModel.fromJson(result);
    } else {
      throw Exception(result["message"] ?? "Failed to fetch leads data.");
    }
  } catch (e) {
    rethrow;
  } finally {
    // Close loading indicator regardless of success or failure
    if (context.mounted) Navigator.pop(context);
  }
} */