import 'package:flutter/material.dart';
import 'package:sales_force/Custom_Widgets/Native/networkimage_with_placeholder.dart';

import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/rich_text_style.dart';

class CustomerListCardItem extends StatelessWidget {
  final int status;
  final String cusName;
  final String cusMobile;
  final String shopName;
  final String shopImage;
  final String shopType;
  final String shopAddress;
  final Function() onDelete;

  const CustomerListCardItem(
      {super.key,
      required this.status,
      required this.cusName,
      required this.cusMobile,
      required this.shopName,
      required this.shopImage,
      required this.shopType,
      required this.shopAddress,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 4),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: appColor1.withOpacity(0.2),
              spreadRadius: 0,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
          border: const Border(
            top: BorderSide(color: appColor1, width: 8),
          ),
          borderRadius: BorderRadius.circular(5),
          color: Colors.white),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: NetworkImageWithPlaceholder(
                height: 110,
                width: 90,
                imageUrl: "http://192.168.10.15:3000/sales/image/$shopImage"),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 24,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: onDelete,
                        child: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(shopName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green)),
                informationRichText("Customer: ", cusName),
                informationRichText("Mobile: ", cusMobile),
                informationRichText("Shop Type: ", shopType),
                informationRichText("Address: ", shopAddress),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
