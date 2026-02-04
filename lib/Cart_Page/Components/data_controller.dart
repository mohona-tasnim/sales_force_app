/* import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/success_alart_dialog.dart';
import 'added_cart_products_model.dart';

List<AddedCartProductsModel> addedCartProductsLists = [];

Future<bool> submitOrdersDataController(
    BuildContext context,
    String xcus,
    String xappamt,
    String xmember,
    String xflagord,
    String xempnum,
    List<dynamic> products) async {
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

  try {
    final response = await dio.post(createOrdersUrl,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
        ),
        data: jsonEncode({
          "xcus": xcus,
          "xappamt": xappamt,
          "xmember": xmember,
          "xflagord": xflagord,
          "xempnum": xempnum,
          "products": products
        }));

    var result = response.data;

    if (result["result"].toString() == "Success") {
      // ignore: use_build_context_synchronously
      if (Navigator.canPop(context)) {
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      }

      // ignore: use_build_context_synchronously
      showSuccessAlartDialog(context, "Order Placed Successfully!");
      return true;
    } else {
      // ignore: use_build_context_synchronously
      if (Navigator.canPop(context)) {
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      }

      // ignore: use_build_context_synchronously
      showErrorAlertDialog(context, "Wrong Inputs!, Please Check!!");
      return false;
    }
  } catch (exception) {
    // ignore: use_build_context_synchronously
    if (Navigator.canPop(context)) {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
    }

    // ignore: use_build_context_synchronously
    showErrorAlertDialog(
        context, "Something went wrong!, Please try after sometime!!");
    return false;
  }
}
 */