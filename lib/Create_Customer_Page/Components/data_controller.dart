import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/GetX_Widgets/success_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';

List allLeadsList = [];
Future<bool> getAllLeadsDataController(
    {required BuildContext context,
    required String salesmanId,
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

  // print("url: $getAllLeadsUrl, id: $salesmanId, token: $token");

  var response = await dio.post(
    getAllLeadsUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    // data: jsonEncode({"xsalesmanid": salesmanId, "token": token}),
    data: jsonEncode({"xsalesmanid": salesmanId}),
  );
  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      allLeadsList.clear();

      for (var items in result["data"]) {
        if (items["xstatus"] == 1 && items["xtitle"].toString() == "own") {
          allLeadsList.add(items);
        }
      }
      // print(allLeadsList);
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getErrorDialog(context, "Something went wrong!, Please try again!");
      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

List allCustomerLists = [];
Future<bool> getAllCustomersBySalesman(
    {required String salesmanId, required String token}) async {

      print("url: $getCustomerBySalesmanUrl, id: $salesmanId, token: $token");

  final response = await dio.post(getCustomerBySalesmanUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
      data: jsonEncode({"xsalesmanid": salesmanId}));
      // data: jsonEncode({"xsalesmanid": salesmanId, "token": token}));

  var result = response.data;
  print(result);

  // try {
    if (result["result"].toString() == "Success") {
      allCustomerLists.clear();

      for (int i = 0; i < result["data"].length; i++) {
        allCustomerLists.add(result["data"][i]);
      }

      return true;
    } else {
      throw Exception('Something went wrong!, Failed to load data!!');
    }
  /* } catch (exception) {
    throw Exception("Error on server!");
  } */
}

Future<Map<String, dynamic>> createCustomerDataService({
  required int xleadid,
  required String xorg,
  required String xmobile,
  required String xemail,
  required String xsalesmanid,
  required String xsalesmanname,
  required String xshopname,
  required String xshopaddress,
  required String xshoptype,
  required String xshopimg,
  required String token,
}) async {
  try {
    final response = await dio.post(
      createCustomerUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
      data: jsonEncode({
        "xleadid": xleadid,
        "xorg": xorg,
        "xshort": xorg,
        "xemail": xemail,
        "xmobile": xmobile,
        "xpassword": "123456",
        "xsalesmanid": xsalesmanid,
        "xsalesmanname": xsalesmanname,
        "xshopname": xshopname,
        "xshopaddress": xshopaddress,
        "xshoptype": xshoptype,
        "xshopimg": xshopimg,
        "xstatus": 1,
        "token": token
      }),
    );

    final result = response.data;
    debugPrint("Response: $result");

    if (result["result"].toString() == "Success") {
      return {"success": true, "message": "Customer Successfully Created!"};
    } else {
      return {"success": false, "message": result["message"]};
    }
  } catch (e) {
    return {"success": false, "message": "Server error! Please try later."};
  }
}

Future<bool> deleteCustomerDataController(
    {required BuildContext context,
    required String xcus,
    required String salesmanId,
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
    deleteCustomerUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({"xcus": xcus, "xsalesmanid": salesmanId, "token": token}),
  );
  var result = response.data;
  debugPrint("Response: $result");

  try {
    if (result["result"].toString() == "Success") {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      getSuccessDialog(context, "Customer Successfully Removed!");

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
