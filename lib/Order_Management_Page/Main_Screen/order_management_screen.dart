import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/suggestion_text_field.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Components/data_controller.dart';
import '../Components/data_model.dart';

class OrderMamangementScreen extends StatefulWidget {
  const OrderMamangementScreen({super.key});

  @override
  State<OrderMamangementScreen> createState() => _OrderMamangementScreenState();
}

class _OrderMamangementScreenState extends State<OrderMamangementScreen> {
  int selectedTabIndex = 0, selectedIndex = 0, totalAmount = 0;
  String? productName;
  String customerId = "", customerName = "", customerMobile = "", unitName = "";
  bool isLoading = true;
  List<ProductModel> addedProductsLists = [];
  List<String> quantity = [];

  final TextEditingController qtyController = TextEditingController();
  final TextEditingController totalAmountController = TextEditingController();
  final TextEditingController paidAmountController = TextEditingController();
  final TextEditingController restAmountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  TextEditingController cusNameController = TextEditingController();

  GlobalKey<FormState> qtyKey = GlobalKey<FormState>();
  GlobalKey<FormState> cusNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> paidAmountKey = GlobalKey<FormState>();
  GlobalKey<FormState> restAmountKey = GlobalKey<FormState>();
  GlobalKey<FormState> noteKey = GlobalKey<FormState>();

  getCustomersAndProductsFromDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      bool gettingProducts = await getAllProductItems();
      if (gettingProducts) {
        bool getAllCustomerData = await getAllCustomers(savedToken);
        if (getAllCustomerData) {
          setState(() {
            allCustomerLists;
            allCustomerNameLists;
            allProducts;
            productItemLists;
            isLoading = false;
          });
        } else {
          setState(() {
            isLoading = false;
          });
        }
      }
    }
  }

  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    getCustomersAndProductsFromDataController();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("Order Management"),
        centerTitle: true,
      ),
      // backgroundColor: Colors.grey[900],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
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
                  customerName = selectedCustomer["xorg"] ?? '';
                  customerMobile = selectedCustomer["xphone"] ?? '';
                }

                debugPrint(
                    'Customer Id: $customerId, Customer Name: $customerName, Customer Mobile: $customerMobile');
              },
            ),
            /* dropdownButtonTextFormField(
                labelText: "Customer Name",
                withIcon: false,
                dropDownValue: customerName,
                dropDownListItems: allCustomerNameLists,
                onChanged: ((newValue) {
                  setState(() {
                    customerName = "$newValue";
                    customerId = allCustomerLists
                        .where((element) => element["xorg"] == customerName)
                        .first["xcus"];
                    customerMobile = allCustomerLists
                        .where((element) => element["xorg"] == customerName)
                        .first["xphone"];
                  });
                  // print(productName);
                })), */
            const SizedBox(height: 10),
            DropDownButtonWidget(
                hintText: "Products",
                dropDownValue: productName,
                dropDownListItems: productItemLists,
                onChanged: ((newValue) {
                  setState(() {
                    productName = "$newValue";
                    // qtyController.text = "";
                  });
                  // print(productName);
                })),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: screenWidth * 0.42,
                  child: numberInputField(
                      numberKey: qtyKey,
                      textController: qtyController,
                      labelText: "Quantity"),
                ),
                ElevatedTextButton(
                    height: 48,
                    width: screenWidth * 0.42,
                    text: "Add Item",
                    onTap: () {
                      if (customerName.isEmpty) {
                        showErrorAlertDialog(
                            context, "Please select a customer first!");
                        return;
                      }
                      if (productName == null || productName!.isEmpty) {
                        showErrorAlertDialog(
                            context, "Please select a product first!");
                        return;
                      }
                      if (qtyController.text.isEmpty ||
                          double.parse(qtyController.text) <= 0) {
                        showErrorAlertDialog(
                            context, "Please enter a valid quantity first!");
                        return;
                      }
                      if (double.parse(qtyController.text) > 100) {
                        showErrorAlertDialog(context,
                            "You can not add more than 100 quantity at a time!");
                        return;
                      }

                      /* quantity.add(qtyController.text);
                      addedProductsLists.add(
                        allProducts.firstWhere(
                            (element) => element.xitem == productName),
                      );

                      totalAmount += int.parse(qtyController.text) *
                          int.parse(allProducts
                              .firstWhere(
                                  (element) => element.xitem == productName)
                              .xstdprice
                              .toString());

                      totalAmountController.text = totalAmount.toString();

                      setState(() {}); */

                      addProductToTable();
                    })
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10.0),
              padding:
                  const EdgeInsets.only(left: 8, right: 8, top: 12, bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  buildTableHeader(),
                  for (int i = 0; i < addedProductsLists.length; i++)
                    buildTableRow(
                      index: i,
                      item: addedProductsLists[i].xdesc.toString(),
                      price: addedProductsLists[i].xstdprice.toString(),
                      quantity: quantity[i].toString(),
                      onDelete: () {
                        setState(() {
                          totalAmount -= int.parse(quantity[i]) *
                              int.parse(
                                  addedProductsLists[i].xstdprice.toString());
                          totalAmountController.text = totalAmount.toString();
                          addedProductsLists.removeAt(i);
                          // addedProductsLists.removeWhere((element) => false)
                          quantity.removeAt(i);
                        });
                      },
                    )
                ],
              ),
            ),
            const SizedBox(height: 8),
            addedProductsLists.isEmpty
                ? Container()
                : Container(
                    padding: const EdgeInsets.only(
                        left: 8, right: 8, top: 12, bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        buildRowField(
                          false,
                          "Total Amount",
                          totalAmountController,
                          onChanged: (value) {},
                        ),
                        const SizedBox(height: 10),
                        buildRowField(
                          true,
                          "Paying Amount",
                          paidAmountController,
                          onChanged: (value) {
                            if (value != '') {
                              if (double.parse(value.toString()) <=
                                  totalAmount) {
                                restAmountController.text = (totalAmount -
                                        double.parse(value.toString()))
                                    .toString();
                              } else {
                                restAmountController.text = "0.0";
                              }
                            } else {
                              restAmountController.text =
                                  totalAmount.toString();
                            }
                          },
                        ),
                        const SizedBox(height: 10),
                        buildRowField(
                          false,
                          "Rest Amount",
                          restAmountController,
                          onChanged: (value) {},
                        ),
                        const SizedBox(height: 10),
                        textInputField(
                            formKey: noteKey,
                            textController: noteController,
                            labelText: "Note (Optional)"),
                        const SizedBox(height: 20),
                        ElevatedTextButton(
                            width: screenWidth * 0.45,
                            text: "Order Now",
                            onTap: () async {
                              if (paidAmountController.text.isEmpty) {
                                setState(() {
                                  paidAmountController.text = "0";
                                });
                              } else {
                                bool validRestAmount = double.parse(
                                        paidAmountController.text) >
                                    double.parse(totalAmountController.text);
                                if (validRestAmount) {
                                  showErrorAlertDialog(context,
                                      "Paid amount is greater than total amount!");
                                } else {
                                  addedOrderProductsLists.clear();

                                  for (int i = 0;
                                      i < addedProductsLists.length;
                                      i++) {
                                    AddedOrderProductsModel
                                        addedOrderProductsModelList =
                                        AddedOrderProductsModel(
                                            xitem: addedProductsLists[i].xitem,
                                            xdesc: addedProductsLists[i].xdesc,
                                            xlong: addedProductsLists[i].xlong,
                                            xlinks:
                                                addedProductsLists[i].xlinks,
                                            xcatful:
                                                addedProductsLists[i].xcatful,
                                            xrate: double.parse(
                                                addedProductsLists[i]
                                                    .xstdprice
                                                    .toString()),
                                            xqtyset: int.parse(quantity[i]),
                                            xroword: i + 1);
                                    addedOrderProductsLists
                                        .add(addedOrderProductsModelList);
                                  }
                                  // print(addedOrderProductsLists[1].xroword);

                                  bool isSubmitted =
                                      await submitOrdersDataController(
                                    context: context,
                                    xcus: customerId,
                                    xcuspo: customerMobile,
                                    xappamt: totalAmount.toString(),
                                    xflagord: "Approved",
                                    xempnum: savedUserId,
                                    xamtdep: paidAmountController.text,
                                    xnote: noteController.text,
                                    products: addedOrderProductsLists,
                                  );

                                  if (isSubmitted) {
                                    addedProductsLists.clear();
                                    quantity.clear();
                                    totalAmount = 0;
                                    paidAmountController.clear();
                                    noteController.clear();
                                    setState(() {});
                                  }
                                }
                              }
                            }),
                      ],
                    ),
                  )
          ],
        ),
      ),
    );
  }

  addProductToTable() {
    final product = allProducts.firstWhere(
      (element) => element.xitem == productName,
      // orElse: () => ProductModel(), // Product not found
    );

    debugPrint("Added Quentity: ${qtyController.text.trim()}");

    final newQty = int.parse(qtyController.text.trim());

    if (newQty <= 0) return;

    final index =
        addedProductsLists.indexWhere((item) => item.xitem == productName);

    if (index != -1) {
      // When product already exists, update quantity only

      if ((int.parse(quantity[index]) + newQty) > 100) {
        showErrorAlertDialog(context, "You can't add more than 100 quantity!");
      } else {
        addedProductsLists[index] = product;
        quantity[index] = (newQty + int.parse(quantity[index])).toString();
      }
    } else {
      // Add new product and new quantity
      quantity.add(qtyController.text.trim());
      addedProductsLists.add(product);
    }

    calculateTotal();
    qtyController.clear();
  }

  calculateTotal() {
    double newTotal = 0.0;

    for (int i = 0; i < addedProductsLists.length; i++) {
      double productPrice =
          double.parse(addedProductsLists[i].xstdprice.toString());
      double productQuantity = double.parse(quantity[i].toString());
      newTotal += productPrice * productQuantity;
    }

    setState(() {
      totalAmount = newTotal.toInt();
      totalAmountController.text = totalAmount.toString();
      restAmountController.text = totalAmount.toString();
    });
  }

  Widget buildRowField(
      bool isActive, String label, TextEditingController controller,
      {Function(String)? onChanged}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: screenWidth * 0.4,
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            color: Colors.white, // Background color for the text field
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            enabled: isActive,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.end, // Align text to the right
            style: const TextStyle(color: Colors.black),
            decoration: const InputDecoration(
              hintText: "0.0",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8))),
              isDense: true, // Make the field more compact
              contentPadding: EdgeInsets.symmetric(
                  vertical: 5.0, horizontal: 4), // Reduced vertical padding
            ),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget buildTableHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10.0), // Rounded top-left corner
                topRight: Radius.circular(10.0), // Rounded top-right corner
              ),
              color: appColor1.withOpacity(0.3)),
          child: const Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  "Name",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white), // White text color for contrast
                ),
              ),
              Expanded(
                child: Text(
                  "Price",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              Expanded(
                child: Text(
                  "Qty",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.delete_forever_outlined, color: Colors.white),
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 1,
          color: Colors.grey,
          height: 20,
        ),
      ],
    );
  }

  Widget buildTableRow(
      {required int index,
      required String item,
      required String price,
      required String quantity,
      required Function() onDelete}) {
    // Define the background color based on the index
    Color backgroundColor = index % 2 == 0
        ? const Color.fromARGB(255, 248, 247, 247) // Light greyish color
        : const Color.fromARGB(255, 247, 232, 249); // Light pinkish color

    return Column(
      children: [
        Container(
          color: backgroundColor,
          padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
          child: Row(
            children: [
              Expanded(flex: 2, child: Text(item, textAlign: TextAlign.center)),
              Expanded(child: Text(price, textAlign: TextAlign.center)),
              Expanded(child: Text(quantity, textAlign: TextAlign.center)),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                    onTap: onDelete,
                    child: const Icon(Icons.delete_forever_outlined,
                        color: Colors.red)),
              ),
            ],
          ),
        ),

        // Thin line separator
        Container(
          color: Colors.grey.withOpacity(0.2), // Thin separator color
          height: 0.0, // Set the thickness of the line
        ),
      ],
    );
  }
}
