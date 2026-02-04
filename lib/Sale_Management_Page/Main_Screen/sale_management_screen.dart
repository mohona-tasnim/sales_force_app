import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Components/data_controller.dart';

class SaleManagementScreen extends StatefulWidget {
  const SaleManagementScreen({super.key});

  @override
  State<SaleManagementScreen> createState() => _SaleManagementScreenState();
}

class _SaleManagementScreenState extends State<SaleManagementScreen> {
  int totalOrders = 0, selectedTabIndex = 0, selectedIndex = 0;
  String unitName = "",
      startDate = "",
      endDate = "",
      postStartDate = "",
      postEndDate = "";
  String? shopName, productName;
  bool isLoading = true;

  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController roadAddressController = TextEditingController();
  final TextEditingController zoneController = TextEditingController();

  getShopsAndProductsFromDataController() async {
    isConnectedToInternet = await checkInternetConnection();
    if (isConnectedToInternet) {
      // ignore: use_build_context_synchronously
      bool success = await getAllShopsDataController(
          context: context, salesmanId: savedUserId, token: savedToken);
      if (success) {
        bool gettingProducts = await getAllProductItems();
        if (gettingProducts) {
          setState(() {
            allShopLists;
            productItemLists;
            isLoading = false;
          });
        }
      } else {
        bool gettingProducts = await getAllProductItems();
        if (gettingProducts) {
          setState(() {
            allShopLists;
            productItemLists;
            isLoading = false;
          });
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getShopsAndProductsFromDataController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sales Management"),
        centerTitle: true,
        /* actions: const [
          CircleAvatar(
            radius: 15,
            backgroundImage: AssetImage('assets/icons/user.png'),
          ),
        ], */
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                tabButtons(),
                const SizedBox(height: 10),
                if (selectedTabIndex == 0) ...[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: screenWidth * 0.95,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          buildOptionButtons(0, "Cash Collection", () {
                            setState(() => selectedIndex = 0);
                          }),
                          buildOptionButtons(1, "Payment History", () {
                            setState(() => selectedIndex = 1);
                          })
                        ],
                      ),
                    ),
                  ),
                  if (selectedIndex == 0) cashCollection(),
                  if (selectedIndex == 1)
                    paymentHistory(Colors.teal, "320", "QBW Viewed", "2min/QBW")
                ],
                if (selectedTabIndex == 1)
                  Padding(
                    padding: EdgeInsets.only(top: screenHeight * 0.25),
                    child: emptyDataShowingWidget(
                      icon: Icons.list_alt_outlined,
                      message: "No Data Available...❗",
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tabButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: Colors.grey.shade200),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildTabButton("Customer Ledger", 0),
          buildTabButton("Sales Summary", 1)
        ],
      ),
    );
  }

  Widget buildTabButton(String text, int index) {
    return SizedBox(
      width: screenWidth * 0.42,
      child: ElevatedButton(
        onPressed: () => setState(() => selectedTabIndex = index),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          backgroundColor:
              selectedTabIndex == index ? Colors.white : Colors.grey.shade200,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Text(text, style: const TextStyle(color: Colors.black)),
      ),
    );
  }

  buildOptionButtons(int index, String title, Function()? onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: TextButton(
        style: TextButton.styleFrom(
          // padding: const EdgeInsets.only(left: 4, right: 4),
          backgroundColor: index == selectedIndex
              ? Colors.green.shade400
              : Colors.black12, // isSelected ? Colors.white : Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: TextStyle(
            color: index == selectedIndex ? Colors.white : Colors.grey.shade500,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget cashCollection() {
    return Column(
      children: [
        const SizedBox(height: 10),
        DropDownButtonWidget(
            hintText: "Shop Name",
            dropDownValue: shopName,
            dropDownListItems: allShopLists,
            onChanged: ((newValue) {
              setState(() {
                shopName = "$newValue";
              });
            })),
        const SizedBox(height: 10),
        textInputField(
            textController: ownerNameController, labelText: "Owner Name"),
        const SizedBox(height: 10),
        numberInputField(textController: mobileController, labelText: "Mobile"),
        const SizedBox(height: 10),
        textInputField(
            textController: addressController, labelText: "Shop Address"),
        const SizedBox(height: 10),
        textInputField(
            textController: roadAddressController, labelText: "Road Number"),
        const SizedBox(height: 10),
        textInputField(
            textController: zoneController, labelText: "Address Zone"),
        const SizedBox(height: 10),
        DropDownButtonWidget(
            hintText: "Products",
            dropDownValue: productName,
            dropDownListItems: productItemLists,
            onChanged: ((newValue) {
              setState(() {
                productName = "$newValue";
              });
            })),
        const SizedBox(height: 10),
        dropdownButtonTextFormField(
            labelText: "Units",
            withIcon: false,
            dropDownValue: unitName,
            dropDownListItems: itemUnitLists,
            onChanged: ((newValue) {
              setState(() {
                unitName = "$newValue";
              });
            })),
        const SizedBox(height: 20),
        ElevatedTextButton(width: screenWidth * 0.4, text: "Save", onTap: () {})
      ],
    );
  }

  Widget paymentHistory(
      Color stripeColor, String title, String subtitle, String time) {
    return IntrinsicHeight(
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 12.0,
              // height: 80.0,
              decoration: BoxDecoration(
                color: stripeColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12.0),
                  bottomLeft: Radius.circular(12.0),
                ),
              ),
            ),
            const SizedBox(width: 8.0),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 16.0,
                    ),
                  ),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 14.0,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.insert_chart,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
