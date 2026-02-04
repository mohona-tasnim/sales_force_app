import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sales_force/Custom_Widgets/Native/app_modules.dart';
import 'package:sales_force/Custom_Widgets/Native/date_to_date_searching.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/date_time_format.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/suggestion_text_field.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Order_Management_Page/Components/data_controller.dart';
import '../Components/data_controller.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  double totalAmount = 0.0;
  String startDate = "",
      endDate = "",
      postStartDate = "",
      postEndDate = "",
      customerId = "",
      ordersNumber = "";
  List productIds = [];

  TextEditingController paidAmountController = TextEditingController();
  TextEditingController dueAmountController = TextEditingController();
  TextEditingController cusNameController = TextEditingController();
  TextEditingController cusMobileController = TextEditingController();
  TextEditingController orderDateController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  GlobalKey<FormState> paidAmountKey = GlobalKey<FormState>();
  GlobalKey<FormState> dueAmountKey = GlobalKey<FormState>();
  GlobalKey<FormState> cusNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> cusNumberKey = GlobalKey<FormState>();

  bool checkValidation() {
    if (paidAmountKey.currentState!.validate() &&
        dueAmountKey.currentState!.validate() &&
        cusNameKey.currentState!.validate() &&
        cusNumberKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  getCustomerDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      bool getAllCustomerData = await getAllCustomers(savedToken);
      if (getAllCustomerData) {
        setState(() {
          allCustomerLists;
          allCustomerNameLists;
        });
      }
    }
  }

  @override
  void initState() {
    getCustomerDataController();
    super.initState();
    postStartDate = postFormatedDate(now);
    postEndDate = postFormatedDate(date);
  }

  @override
  void dispose() {
    super.dispose();
    paidAmountController.dispose();
    dueAmountController.dispose();
    cusNameController.dispose();
    cusMobileController.dispose();
    orderDateController.dispose();
    allCustomerLists.clear();
    allCustomerNameLists.clear();
    ordersNumberLists.clear();
    allOrderLists.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Collection Management"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: screenWidth,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromARGB(255, 231, 231, 231),
                    blurRadius: 8,
                    offset: Offset(0, 0),
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Text(
                totalAmount == 0.0
                    ? "Amount : 0.0"
                    : "Total Amount: ${totalAmount.toString()}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomSuggestionTextFormField(
              formKey: cusNameKey,
              labelText: 'Customer Name',
              controller: cusNameController,
              suggestions: allCustomerLists
                  .map((e) => '${e["xorg"]}') //  - ${e["cusmob"]
                  .toList(),
              onSuggestionSelected: (suggestion) {
                final selectedCustomer = allCustomerLists.firstWhere(
                  (e) => e["xorg"] == suggestion,
                  orElse: () => {},
                );
                if (selectedCustomer.isNotEmpty) {
                  customerId = selectedCustomer["xcus"] ?? '';
                  cusMobileController.text = selectedCustomer["xphone"] ?? '';
                } else {
                  cusMobileController.clear();
                }
              },
            ),
            const SizedBox(height: 10),
            numberInputField(
                numberKey: cusNumberKey,
                isActive: false,
                textController: cusMobileController,
                labelText: "Mobile"),
            const SizedBox(height: 10),
            DateToDateSearchingWidget(
                startDate: startDate,
                startDateTime: (date) {
                  setState(() {
                    startDate = showFormatedDate(date!);
                    postStartDate = postFormatedDate(date);
                  });
                },
                endDate: endDate,
                endDateTime: (date) {
                  setState(() {
                    endDate = showFormatedDate(date!);
                    postEndDate = postFormatedDate(date);
                  });
                },
                onButtonPressed: () async {
                  if (cusMobileController.text.isEmpty) {
                    showErrorAlertDialog(
                        context, "Please select a customer first!");
                  } else {
                    bool getAllOrderData = await getAllOrdersDataController(
                        context: context,
                        salesmanId: savedUserId,
                        customerID: customerId,
                        startDate: postStartDate,
                        endDate: postEndDate,
                        token: savedToken);
                    if (getAllOrderData) {
                      setState(() {
                        allOrderLists;
                        ordersNumberLists;
                      });
                    } else {
                      setState(() {
                        allOrderLists.clear();
                        ordersNumberLists.clear();
                      });
                      // ignore: use_build_context_synchronously
                      showErrorAlertDialog(context,
                          "No orders found for this customer within the date range!");
                    }
                  }
                }),
            const SizedBox(height: 10),
            ordersNumberLists.isNotEmpty || allOrderLists.isNotEmpty
                ? Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: screenWidth * 0.43,
                            child: dropdownButtonTextFormField(
                                labelText: "Orders",
                                withIcon: false,
                                dropDownValue: ordersNumber,
                                dropDownListItems: ordersNumberLists,
                                onChanged: ((newValue) {
                                  productIds.clear();

                                  setState(() {
                                    ordersNumber = "$newValue";
                                    double total = double.parse(allOrderLists
                                        .where((element) =>
                                            element["xordernum"] ==
                                            ordersNumber)
                                        .first["xappamt"]);
                                    totalAmount = total;
                                    paidAmountController.text = allOrderLists
                                        .where((element) =>
                                            element["xordernum"] ==
                                            ordersNumber)
                                        .first["xamtdep"];
                                    dueAmountController.text = (total -
                                            double.parse(
                                                paidAmountController.text))
                                        .toString();
                                    orderDateController.text = allOrderLists
                                        .where((element) =>
                                            element["xordernum"] ==
                                            ordersNumber)
                                        .first["xdate"];
                                    final matchedOrder =
                                        allOrderLists.firstWhere((element) =>
                                            element["xordernum"] ==
                                            ordersNumber);

                                    for (var item in matchedOrder["products"]) {
                                      productIds.add(item["xitem"]);
                                    }
                                  });
                                })),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: screenWidth * 0.43,
                            child: textInputField(
                                isActive: false,
                                textController: orderDateController,
                                labelText: "Order Date"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: screenWidth * 0.43,
                            child: numberInputField(
                                numberKey: paidAmountKey,
                                isActive: false,
                                textController: paidAmountController,
                                labelText: "Paid Amount"),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: screenWidth * 0.43,
                            child: numberInputField(
                                numberKey: dueAmountKey,
                                textController: dueAmountController,
                                labelText: "Due Amount"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      textInputField(
                          maxLines: 2,
                          textController: descriptionController,
                          labelText: "Description (Optional)"),
                      const SizedBox(height: 20),
                      ElevatedTextButton(
                          text: "Collect Amount",
                          onTap: () async {
                            isConnectedToInternet =
                                await checkInternetConnection();

                            if (checkValidation()) {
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
                                      totalAmount) {
                                    // ignore: use_build_context_synchronously
                                    showErrorAlertDialog(context,
                                        "Your due amount exceeds than total= $totalAmount payable amount!");
                                  } else {
                                    bool isDataSubmitted =
                                        // ignore: use_build_context_synchronously
                                        await generateCollectionDataController(
                                            context: context,
                                            salesmanId: savedUserId,
                                            salesmanName: savedUserName,
                                            salesmanNumber: savedUserMobile,
                                            customerID: customerId,
                                            customerName:
                                                cusNameController.text,
                                            customerNumber:
                                                cusMobileController.text,
                                            orderNumber: ordersNumber,
                                            orderDate: orderDateController.text,
                                            orderItems: jsonEncode(productIds),
                                            totalOrderAmount:
                                                totalAmount.toString(),
                                            paidAmount:
                                                dueAmountController.text,
                                            description:
                                                descriptionController.text,
                                            token: savedToken);
                                    if (isDataSubmitted) {
                                      setState(() {
                                        totalAmount = 0;
                                        allOrderLists.clear();
                                        ordersNumberLists.clear();
                                        dueAmountController.clear();
                                        descriptionController.clear();
                                      });
                                    }
                                  }
                                }
                              }
                            }
                          })
                    ],
                  )
                : Container(),
          ],
        ),
      ),
    );
  }
}
