import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/suggestion_text_field.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Local_DB/cart_local_db.dart';
import '../../Order_Management_Page/Components/data_controller.dart';
import '../../Order_Management_Page/Components/data_model.dart';
import '../Components/data_model.dart';
import '../Components/item_card_design.dart';

class CartProductsScreen extends StatefulWidget {
  const CartProductsScreen({super.key});

  @override
  State<CartProductsScreen> createState() => _CartProductsScreenState();
}

class _CartProductsScreenState extends State<CartProductsScreen> {
  TextEditingController cusNameController = TextEditingController();
  final TextEditingController paidAmountController = TextEditingController();
  final TextEditingController restAmountController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  GlobalKey<FormState> cusNameKey = GlobalKey<FormState>();

  String customerId = "", customerName = "", customerMobile = "";
  int totalItem = 0, totalCartItem = 0;
  int? removeFromLocalDBIndex;
  bool deleteAll = false;
  List<dynamic> cartItemListData = [].obs, selectedIds = [];

  double get totalPrice {
    return cartItemListData
        .where((item) => item.checked == 1 ? true : false)
        .fold(0.0, (sum, item) => sum + (item.discountPrice * item.quantity));
  }

  void deleteSelectedItems() async {
    final itemsToDelete =
        cartItemListData.where((item) => item.checked == 1).toList();
    for (final item in itemsToDelete) {
      await AddToCartLocalDB.instance
          .deleteOneRow(item.id); // Deleting items have with an 'id' field
    }
    // Remove the items from the local DB list
    setState(() {
      cartItemListData.removeWhere((item) => item.checked == 1);
      deleteAll = false;
    });
  }

  void updateAndDeleteIconButtonState() {
    setState(() {
      deleteAll = // cartItemListData.any((item) => item.checked == 1 ? true : false);
          cartItemListData.any((item) => item.checked == 1);
    });
  }

  getCustomersDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      bool getAllCustomerData = await getAllCustomers(savedToken);
      if (getAllCustomerData) {
        setState(() {
          allCustomerLists;
          allCustomerNameLists;
        });
      } else {
        setState(() {});
      }
    }
  }

  @override
  void initState() {
    queryToGetAllLocalData();
    super.initState();
    getCustomersDataController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImplyLeading: false,
        title: const Text("Shopping Cart"),
        centerTitle: true,
        actions: [
          deleteAll == true
              ? IconButton(
                  icon: const Icon(Icons.delete_forever_rounded,
                      color: Colors.red),
                  onPressed: deleteSelectedItems,
                )
              : Container(),
        ],
      ),
      body: cartItemListData.isEmpty
          ? emptyDataShowingWidget(
              icon: Icons.list_alt_outlined,
              message: "No product in the cart added yet!")
          : Column(
              children: [
                const SizedBox(height: 10),
                Expanded(
                    child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: cartItemListData.length,
                        shrinkWrap: true,
                        itemBuilder: ((context, index) {
                          return AddingCartItem(
                            cartItem: cartItemListData[index],
                            onItemChanged: (item) {
                              setState(() {
                                // print(index);
                                cartItemListData[index] = item;
                                totalItem = item.checked == 1
                                    ? totalItem + 1
                                    : totalItem - 1;

                                item.checked == 1
                                    ? addedOrderProductsLists
                                        .add(AddedOrderProductsModel(
                                        xitem: cartItemListData[index].itemCode,
                                        xdesc: cartItemListData[index].title,
                                        xlong:
                                            cartItemListData[index].description,
                                        xlinks:
                                            cartItemListData[index].imageUrl,
                                        xcatful: cartItemListData[index].title,
                                        xrate: double.parse(
                                            cartItemListData[index]
                                                .discountPrice
                                                .toString()),
                                        xqtyset:
                                            cartItemListData[index].quantity,
                                        xroword: index + 1,
                                      ))
                                    : addedOrderProductsLists.removeWhere(
                                        (element) =>
                                            element.xitem ==
                                            cartItemListData[index].itemCode);

                                item.checked == 1
                                    ? selectedIds
                                        .add(cartItemListData[index].itemCode)
                                    : selectedIds.remove(
                                        cartItemListData[index].itemCode);
                                // print(selectedIds);

                                updateAndDeleteIconButtonState();

                                restAmountController.text =
                                    totalPrice.toString();
                              });
                            },
                          );
                        }))),
                bottomCalculation()
              ],
            ),
    );
  }

  bottomCalculation() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, -1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text('All',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Checkbox(
                    activeColor: appColor1,
                    value: cartItemListData
                        .every((item) => item.checked == 1), // ? true : false
                    onChanged: (value) {
                      setState(() {
                        totalItem = value! ? cartItemListData.length : 0;

                        addedOrderProductsLists.clear();
                        for (int i = 0; i < cartItemListData.length; i++) {
                          cartItemListData[i].checked = value ? 1 : 0;

                          AddedOrderProductsModel addedOrderProductsModelList =
                              AddedOrderProductsModel(
                                  xitem: cartItemListData[i].itemCode,
                                  xdesc: cartItemListData[i].title,
                                  xlong: cartItemListData[i].description,
                                  xlinks: cartItemListData[i].imageUrl,
                                  xcatful: cartItemListData[i].title,
                                  xrate: cartItemListData[i].discountPrice,
                                  xqtyset: cartItemListData[i].quantity,
                                  xroword: i + 1);
                          addedOrderProductsLists
                              .add(addedOrderProductsModelList);
                        }

                        updateAndDeleteIconButtonState();
                        restAmountController.text = totalPrice.toString();
                      });
                    },
                  ),
                ],
              ),
              RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                      text: "Total: ",
                      style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                      children: [
                        TextSpan(
                          text: '৳${totalPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        )
                      ])),
            ],
          ),
          CustomSuggestionTextFormField(
            formKey: cusNameKey,
            labelText: 'Customer Name',
            controller: cusNameController,
            suggestions: allCustomerLists
                .map((e) =>
                    '${e["xorg"]} / ${e["xshopname"]}') // ${e["xshopname"]}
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
          const SizedBox(height: 8),
          textInputField(
              textController: noteController, labelText: "Note (Optional)"),
          const SizedBox(height: 8),
          Row(
            children: [
              buildRowField(
                true,
                "Paying Amount",
                paidAmountController,
                onChanged: (value) {
                  if (value != '') {
                    if (double.parse(value.toString()) <= totalPrice) {
                      restAmountController.text =
                          (totalPrice - double.parse(value.toString()))
                              .toString();
                    } else {
                      restAmountController.text = "0.0";
                    }
                  } else {
                    restAmountController.text = totalPrice.toString();
                  }
                },
              ),
              const Spacer(),
              buildRowField(
                false,
                "Rest Amount",
                restAmountController,
                onChanged: (value) {},
              ),
            ],
          ),
          const SizedBox(height: 8),
          ElevatedTextButton(
            width: screenWidth * 0.45,
            text: "Order Now gggg",
            /* onTap: () {
              print(
                  "xcus: $customerId, xcuspo: $customerMobile, xappamt: ${totalPrice.toString()}, xflagord: Approved, xempnum: $savedUserId, xnote: ${noteController.text}, products: $addedOrderProductsLists");
            }, */
            onTap: () async {
                if (addedOrderProductsLists.isEmpty) {
                  showErrorAlertDialog(
                      context, "Please add at least one product!");
                }
                if (cusNameController.text.isEmpty) {
                  showErrorAlertDialog(context, "Customer name is required!");
                }
                if (paidAmountController.text.isEmpty) {
                  setState(() {
                    paidAmountController.text = "0";
                  });
                } else {
                  bool validRestAmount =
                      double.parse(paidAmountController.text) > totalPrice;
                  if (validRestAmount) {
                    showErrorAlertDialog(
                        context, "Paid amount is greater than total amount!");
                  } else {
                    // print(addedOrderProductsLists[0].xrate);
                    bool isSubmitted = await submitOrdersDataController(
                      context: context,
                      xcus: customerId,
                      xcuspo: customerMobile,
                      xappamt: totalPrice.toString(),
                      xflagord: "Approved",
                      xempnum: savedUserId,
                      xamtdep: paidAmountController.text,
                      xnote: noteController.text,
                      products: addedOrderProductsLists,
                    );

                    if (isSubmitted) {
                      for (String itemCode in selectedIds) {
                        cartItemListData.removeWhere(
                            (element) => element.itemCode == itemCode);
                        deleteFromLocalCartDB(itemCode);
                      }

                      setState(() {
                        totalPrice == 0.0;
                        paidAmountController.clear();
                        restAmountController.clear();
                        noteController.clear();
                        deleteAll = false;
                      });
                    }
                  }
                }
              }
          ),
        ],
      ),
    );
  }

  void queryToGetAllLocalData() async {
    cartItemListData.clear();
    final allRows = await AddToCartLocalDB.instance.queryAllRows();
    for (final row in allRows) {
      AddedCartItem cartModel = AddedCartItem.fromJson(row);
      cartItemListData.add(cartModel);
    }
    setState(() {
      cartItemListData;
    });
  }

  void deleteFromLocalCartDB(String itemCode) async {
    // Assuming that the number of rows is the id for the last row.

    final rowsDeleted =
        await AddToCartLocalDB.instance.deleteRowsWithItemCode(itemCode);
    debugPrint('deleted $rowsDeleted row(s): row $itemCode');
  }

  Widget buildRowField(
      bool isActive, String label, TextEditingController controller,
      {Function(String)? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style:
              const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 10),
        Container(
          width: screenWidth * 0.42,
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
}
