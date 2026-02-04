import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/networkimage_with_placeholder.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Main_Screen/collection_screen.dart';
import 'data_controller.dart';

class CollectDueScreen extends StatefulWidget {
  final List argumentsData;
  const CollectDueScreen({super.key, required this.argumentsData});

  @override
  State<CollectDueScreen> createState() => _CollectDueScreenState();
}

class _CollectDueScreenState extends State<CollectDueScreen> {
  String orderId = "",
      customerId = "",
      customerName = "",
      customerNumber = "",
      orderDate = "",
      pageType = "";
  List orderProductDataLists = [];

  TextEditingController totalAmountController = TextEditingController();
  TextEditingController paidAmountController = TextEditingController();
  TextEditingController dueAmountController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    pageType = widget.argumentsData[0]["pageType"];
    customerId = widget.argumentsData[0]["customerId"];
    customerName = widget.argumentsData[0]["customerName"];
    customerNumber = widget.argumentsData[0]["customerNumber"];
    orderDate = widget.argumentsData[0]["orderDate"];
    orderId = widget.argumentsData[0]["orderId"];
    orderProductDataLists = widget.argumentsData[0]["orderList"];
    totalAmountController.text = widget.argumentsData[0]["totalAmount"];
    paidAmountController.text = widget.argumentsData[0]["paidAmount"];
    dueAmountController.text = (double.parse(totalAmountController.text) -
            double.parse(paidAmountController.text))
        .toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          Get.to(const CollectionScreen());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: pageType == "due"
              ? const Text("Collect Due Amount")
              : const Text("Order Details"),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.to(const CollectionScreen()),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ListView.builder(
                itemCount: orderProductDataLists.length,
                shrinkWrap: true,
                itemBuilder: ((context, index) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border(
                            left: BorderSide(
                                color: Colors.blueGrey.shade200, width: 8)),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromARGB(255, 231, 231, 231),
                            blurRadius: 8,
                            offset: Offset(0, 0),
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              NetworkImageWithPlaceholder(
                                imageUrl: productImageUrl +
                                    orderProductDataLists[index]["xlinks"],
                                height: 80,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Item: ${orderProductDataLists[index]["xdesc"]}",
                                      ),
                                      Text(
                                        "Quantity Added: ${orderProductDataLists[index]["xqtyset"]}",
                                      ),
                                      Text(
                                        "Unit Price: ৳${orderProductDataLists[index]["xrate"]}",
                                      ),
                                    ]),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          pageType == "details"
                              ? Text(
                                  "Description: ${orderProductDataLists[index]["xlong"]}",
                                )
                              : Container(),
                        ],
                      ),
                    )),
              ),
              const SizedBox(height: 20),
              pageType == "due"
                  ? Column(
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: screenWidth * 0.43,
                              child: numberInputField(
                                  isActive: false,
                                  textController: totalAmountController,
                                  labelText: "Total Amount"),
                            ),
                            const Spacer(),
                            SizedBox(
                              width: screenWidth * 0.43,
                              child: numberInputField(
                                  isActive: false,
                                  textController: paidAmountController,
                                  labelText: "Paid Amount"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        numberInputField(
                            textController: dueAmountController,
                            labelText: "Due Amount"),
                        const SizedBox(height: 10),
                        textInputField(
                            maxLines: 2,
                            textController: descriptionController,
                            labelText: "Description (Optional)"),
                        const SizedBox(height: 20),
                        ElevatedTextButton(
                            text: "Collect Due Amount",
                            onTap: () async {
                              List productIds = [];
                              for (var item in orderProductDataLists) {
                                productIds.add(item["xitem"]);
                              }

                              isConnectedToInternet =
                                  await checkInternetConnection();

                              if (isConnectedToInternet) {
                                if (double.parse(dueAmountController.text) <=
                                    0) {
                                  // ignore: use_build_context_synchronously
                                  showErrorAlertDialog(context,
                                      "Due amount should be greater than 0");
                                } else {
                                  if (double.parse(paidAmountController.text) +
                                          double.parse(
                                              dueAmountController.text) >
                                      double.parse(
                                          totalAmountController.text)) {
                                    // ignore: use_build_context_synchronously
                                    showErrorAlertDialog(context,
                                        "Your due amount exceeds than total= ${totalAmountController.text} payable amount!");
                                  } else {
                                    bool isDataSubmitted =
                                        // ignore: use_build_context_synchronously
                                        await generateCollectionDataController(
                                            context: context,
                                            salesmanId: savedUserId,
                                            salesmanName: savedUserName,
                                            salesmanNumber: savedUserMobile,
                                            customerID: customerId,
                                            customerName: customerName,
                                            customerNumber: customerNumber,
                                            orderNumber: orderId,
                                            orderDate: orderDate,
                                            orderItems: jsonEncode(productIds),
                                            totalOrderAmount:
                                                totalAmountController.text,
                                            paidAmount:
                                                dueAmountController.text,
                                            description:
                                                descriptionController.text,
                                            token: savedToken);
                                    if (isDataSubmitted) {
                                      setState(() {
                                        allOrderLists.clear();
                                        ordersNumberLists.clear();
                                        paidAmountController
                                            .text = (double.parse(
                                                    paidAmountController.text) +
                                                double.parse(
                                                    dueAmountController.text))
                                            .toString();
                                        dueAmountController.clear();
                                        descriptionController.clear();
                                      });
                                    }
                                  }
                                }
                              }
                            })
                      ],
                    )
                  : Container()
            ],
          ),
        ),
      ),
    );
  }
}
