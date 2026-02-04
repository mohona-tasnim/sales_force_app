import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/dio_init.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';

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

List<DropDownItemModel> productItemLists = [];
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

      for (int i = 0; i < result["products"].length; i++) {
        // productItemLists.add(result["products"][i]["xdesc"]);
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
