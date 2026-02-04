import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sales_force/Custom_Widgets/Native/error_alart_dialog.dart';
import 'package:sales_force/Custom_Widgets/Native/success_alart_dialog.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';

List allOrderLists = [];
List ordersNumberLists = [];
Future<bool> getAllOrdersDataController(
    {required BuildContext context,
    required String salesmanId,
    required String customerID,
    required String startDate,
    required String endDate,
    required String token}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return const Center(
          child: CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ));
    },
  );

  var response = await dio.post(
    ordersByCustomerUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xempnum": salesmanId,
      "xcus": customerID,
      "startDate": startDate,
      "endDate": endDate,
      "token": token
    }),
  );
  var result = response.data;

  try {
    if (result["result"].toString() == "Success") {
      for (var items in result["orders"]) {
        allOrderLists.add(items);
        ordersNumberLists.add(items["xordernum"]);
      }

      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}


List orderDetailsList = [];
Future<bool> getAllOrderDetailsDataController(
    {required BuildContext context,
    required String salesmanId,
    required String customerID,
    required String token}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return const Center(
          child: CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ));
    },
  );

  var response = await dio.post(
    orderDetailsUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xempnum": salesmanId,
      "xcus": customerID,
      "token": token
    }),
  );
  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      orderDetailsList.clear();

      for (var items in result["orders"]) {
        orderDetailsList.add(items);
        // ordersNumberLists.add(items["xordernum"]);
      }

      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

Future<bool> generateCollectionDataController(
    {required BuildContext context,
    required String salesmanId,
    required String salesmanName,
    required String salesmanNumber,
    required String customerID,
    required String customerName,
    required String customerNumber,
    required String orderNumber,
    required String orderDate,
    required String orderItems,
    required String totalOrderAmount,
    required String paidAmount,
    required String description,
    required String token}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return const Center(
          child: CircularProgressIndicator(
        color: appColor2,
        backgroundColor: appColor1,
      ));
    },
  );

  /* print(jsonEncode({
    "xsalesmanid": salesmanId,
    "xsalesmanname": salesmanName,
    "xsalesmanphone": salesmanNumber,
    "xcusid": customerID,
    "xcusname": customerName,
    "xcusphone": customerNumber,
    "xordernum": orderNumber,
    "xorderdate": orderDate,
    "xorderitems": orderItems,
    "xtotalamount": totalOrderAmount,
    "xpaidamount": paidAmount,
    "xdescription": description,
    "token": token
  })); */

  var response = await dio.post(
    createCollectionUrl,
    options: Options(
      followRedirects: false,
      validateStatus: (status) => true,
    ),
    data: jsonEncode({
      "xsalesmanid": salesmanId,
      "xsalesmanname": salesmanName,
      "xsalesmanphone": salesmanNumber,
      "xcusid": customerID,
      "xcusname": customerName,
      "xcusphone": customerNumber,
      "xordernum": orderNumber,
      "xorderdate": orderDate,
      "xorderitems": orderItems,
      "xtotalamount": totalOrderAmount,
      "xpaidamount": paidAmount,
      "xdescription": description,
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
      showSuccessAlartDialog(context, "Collection Generated Successfully!");

      return true;
    } else {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);

      // ignore: use_build_context_synchronously
      showErrorAlertDialog(context, "Something went wrong!, Please try again!");

      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}
