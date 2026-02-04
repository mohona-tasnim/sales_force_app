import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/success_alart_dialog.dart';
import 'data_model.dart';

// List<DropDownItemModel> allCustomerLists = [];
List allCustomerLists = [];
List allCustomerNameLists = [];
Future<bool> getAllCustomers(String token) async {
  print("url = $getAllCustomerUrl token = $token");

  final response = await dio.get(getAllCustomerUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ));

  var result = response.data;
  print(result);

  // try {
  if (result["result"].toString() == "Success") {
    allCustomerLists.clear();
    allCustomerNameLists.clear();

    for (int i = 0; i < result["data"].length; i++) {
      allCustomerLists.add(result["data"][i]);
      allCustomerNameLists.add(result["data"][i]["xorg"]);
    }

    return true;
  } else {
    throw Exception('Something went wrong!, Failed to load data!!');
  }
  /* } catch (exception) {
    throw Exception("Error on server!");
  } */
}

List<DropDownItemModel> productItemLists = [];
List<ProductModel> allProducts = [];
Future<bool> getAllProductItems() async {
  final response = await dio.get(getAllProductItemsUrl,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ));

  var result = response.data;
  // print(result);

  try {
    if (result["result"].toString() == "Success") {
      productItemLists.clear();
      allProducts.clear();

      for (int i = 0; i < result["products"].length; i++) {
        ProductModel productModel =
            ProductModel.fromJson(result["products"][i]);
        allProducts.add(productModel);
        // print("Products $i: $imageDetailLists");

        productItemLists.add(DropDownItemModel(
          id: result["products"][i]["xitem"].toString(),
          title: result["products"][i]["xdesc"].toString(),
        ));
      }

      return true;
    } else {
      throw Exception('Something went wrong!, Failed to load data!!');
    }
  } catch (exception) {
    throw Exception("Error on server!");
  }
}

List<AddedOrderProductsModel> addedOrderProductsLists = [];
Future<bool> submitOrdersDataController(
    {required BuildContext context,
    required String xcus,
    required String xcuspo,
    required String xappamt,
    required String xflagord,
    required String xempnum,
    required String xamtdep,
    required String xnote,
    required List<dynamic> products}) async {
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

  print(jsonEncode({
          "xcus": xcus,
          "xcuspo": xcuspo,
          "xappamt": xappamt,
          "xflagord": xflagord,
          "xempnum": xempnum,
          "xamtdep": xamtdep,
          "xnote": xnote,
          "products": products
        }));

  // try {
    final response = await dio.post(createOrdersUrl,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
        ),
        data: jsonEncode({
          "xcus": xcus,
          "xcuspo": xcuspo,
          "xappamt": xappamt,
          "xflagord": xflagord,
          "xempnum": xempnum,
          "xamtdep": xamtdep,
          "xnote": xnote,
          "products": products
        }));

    var result = response.data;
    print("Response: $result");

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
      showErrorAlertDialog(context, "Something went wrong!, Please Check!!");
      return false;
    }
  
}

List<DropDownItemModel> allShopLists = [];
Future<bool> getAllShopsDataController(
    {required BuildContext context,
    required String salesmanId,
    required String token}) async {
  var response = await dio.post(
    getAllLeadsUrl,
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
      allShopLists.clear();

      for (var items in result["data"]) {
        if (items["xstatus"] == 1 || items["xstatus"] == 2) {
          allShopLists.add(DropDownItemModel(
            id: items["xleadid"].toString(),
            title: items["xshopname"].toString(),
          ));
        }
      }

      return true;
    } else {
      return false;
    }
  } catch (exception) {
    throw Exception("Error on server!");
  } /* finally {
    if (context.mounted) {
      Navigator.pop(context); // Always close the dialog
    }
  } */
}
