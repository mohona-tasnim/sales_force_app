import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Collection_Page/Components/collect_due_page.dart';
import 'package:sales_force/Custom_Widgets/Native/app_modules.dart';
import 'package:sales_force/Home_Page/Main_Screen/home_screen.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/date_time_format.dart';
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
  bool isLoading = true;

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
          orderDetailsList.clear();
          allCustomerLists;
          allCustomerNameLists;
          isLoading = false;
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
    orderDetailsList.clear();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          Get.to(const HomeScreen());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Collection Management"),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.to(const HomeScreen()),
          ),
        ),
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                  color: appColor2,
                  backgroundColor: appColor1,
                ))
              : Column(
                  children: [
                    const SizedBox(height: 20),
                    CustomSuggestionTextFormField(
                      formKey: cusNameKey,
                      labelText: 'Customer Name',
                      controller: cusNameController,
                      suggestions: allCustomerLists
                          .map((e) =>
                              '${e["xorg"]} / ${e["xshopname"]}') //  - ${e["xshopname"]}
                          .toList(),
                      onSuggestionSelected: (suggestion) {
                        final selectedCustomer = allCustomerLists.firstWhere(
                          (e) => e["xorg"] == suggestion.split(' / ')[0],
                          orElse: () => {},
                        );

                        if (selectedCustomer.isNotEmpty) {
                          customerId = selectedCustomer["xcus"] ?? '';
                          cusMobileController.text =
                              selectedCustomer["xphone"] ?? '';
                        } else {
                          cusMobileController.clear();
                        }

                        debugPrint(
                            'Customer Id: $customerId, Customer Name: $suggestion, Customer Mobile: ${selectedCustomer["xphone"]}');
                      },
                    ),
                    const SizedBox(height: 10),
                    numberInputField(
                        numberKey: cusNumberKey,
                        isActive: false,
                        textController: cusMobileController,
                        labelText: "Mobile"),
                    const SizedBox(height: 10),
                    ElevatedTextButton(
                        text: "See Orders",
                        onTap: () async {
                          if (cusNameController.text.isEmpty) {
                            showErrorAlertDialog(
                                context, "Please select a customer first!");
                          } else {
                            bool getAllOrderData =
                                await getAllOrderDetailsDataController(
                                    context: context,
                                    salesmanId: savedUserId,
                                    customerID: customerId,
                                    token: savedToken);
                            if (getAllOrderData) {
                              setState(() {
                                orderDetailsList;
                              });
                            } else {
                              setState(() {
                                orderDetailsList.clear();
                              });
                              // ignore: use_build_context_synchronously
                              showErrorAlertDialog(context,
                                  "No orders found for this customer!");
                            }
                          }
                        }),
                    const SizedBox(height: 20),
                    orderDetailsList.isNotEmpty
                        ? Expanded(
                          child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: orderDetailsList.length,
                              itemBuilder: (context, index) {
                                return Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border(
                                          left: BorderSide(
                                              color: Colors.blueGrey.shade200,
                                              width: 8)),
                                      boxShadow: const [
                                        BoxShadow(
                                          color:
                                              Color.fromARGB(255, 231, 231, 231),
                                          blurRadius: 8,
                                          offset: Offset(0, 0),
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Order No: ${orderDetailsList[index]["xordernum"]}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Text(
                                          "Date: ${orderDetailsList[index]["xdate"]}",
                                        ),
                                        Text(
                                          "Total Order Amount: ৳${orderDetailsList[index]["xappamt"]}",
                                        ),
                                        Text(
                                          "Paid Amount: ৳${orderDetailsList[index]["xamtdep"]}",
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                Get.to(CollectDueScreen(
                                                    argumentsData: [
                                                      {
                                                        "pageType": "details",
                                                        "customerId": customerId,
                                                        "customerName":
                                                            cusNameController
                                                                .text,
                                                        "customerNumber":
                                                            cusMobileController
                                                                .text,
                                                        "orderId":
                                                            orderDetailsList[
                                                                    index]
                                                                ["xordernum"],
                                                        "orderList":
                                                            orderDetailsList[
                                                                    index]
                                                                ["products"],
                                                        "orderDate":
                                                            orderDetailsList[
                                                                index]["xdate"],
                                                        "totalAmount":
                                                            orderDetailsList[
                                                                index]["xappamt"],
                                                        "paidAmount":
                                                            orderDetailsList[
                                                                index]["xamtdep"]
                                                      },
                                                    ]));
                                              },
                                              child: Card(
                                                elevation: 4,
                                                color: appColor1,
                                                shadowColor: appColor1,
                                                margin: EdgeInsets.zero,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(24),
                                                ),
                                                child: const Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 6, vertical: 3),
                                                  child: Text('Order Details',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.white,
                                                      )),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            double.parse(orderDetailsList[index]
                                                            ["xamtdep"]
                                                        .toString()) <
                                                    double.parse(
                                                        orderDetailsList[index]
                                                                ["xappamt"]
                                                            .toString())
                                                ? GestureDetector(
                                                    onTap: () {
                                                      Get.to(CollectDueScreen(
                                                          argumentsData: [
                                                            {
                                                              "pageType": "due",
                                                              "customerId":
                                                                  customerId,
                                                              "customerName":
                                                                  cusNameController
                                                                      .text,
                                                              "customerNumber":
                                                                  cusMobileController
                                                                      .text,
                                                              "orderId":
                                                                  orderDetailsList[
                                                                          index][
                                                                      "xordernum"],
                                                              "orderList":
                                                                  orderDetailsList[
                                                                          index][
                                                                      "products"],
                                                              "orderDate":
                                                                  orderDetailsList[
                                                                          index]
                                                                      ["xdate"],
                                                              "totalAmount":
                                                                  orderDetailsList[
                                                                          index]
                                                                      ["xappamt"],
                                                              "paidAmount":
                                                                  orderDetailsList[
                                                                          index]
                                                                      ["xamtdep"]
                                                            },
                                                          ]));
                                                    },
                                                    child: Card(
                                                      elevation: 4,
                                                      color: Colors.blue,
                                                      shadowColor: appColor1,
                                                      margin: EdgeInsets.zero,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                24),
                                                      ),
                                                      child: const Padding(
                                                        padding:
                                                            EdgeInsets.symmetric(
                                                                horizontal: 6,
                                                                vertical: 3),
                                                        child: Text('Pay Dues',
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color: Colors.white,
                                                            )),
                                                      ),
                                                    ),
                                                  )
                                                : Card(
                                                    elevation: 4,
                                                    color: Colors.green,
                                                    shadowColor: appColor1,
                                                    margin: EdgeInsets.zero,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              24),
                                                    ),
                                                    child: const Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 6,
                                                              vertical: 3),
                                                      child: Text('Already Paid',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.white,
                                                          )),
                                                    ),
                                                  )
                                          ],
                                        )
                                      ],
                                    ));
                              }),
                        )
                        : Container(),
                  ],
                ),
        ),
      ),
    );
  }

  informationText(String dataName, String data) {
    return RichText(
        textAlign: TextAlign.start,
        text: TextSpan(
            text: dataName,
            style: const TextStyle(
                fontSize: 12, color: appColor2, fontWeight: FontWeight.bold),
            children: [
              TextSpan(
                text: data,
                style: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
              )
            ]));
  }
}
