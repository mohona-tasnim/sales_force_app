import 'package:flutter/material.dart';

import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/date_to_date_searching.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/date_time_format.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/suggestion_text_field.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Components/data_controller.dart';

class OrderMamangementScreen extends StatefulWidget {
  const OrderMamangementScreen({super.key});

  @override
  State<OrderMamangementScreen> createState() => _OrderMamangementScreenState();
}

class _OrderMamangementScreenState extends State<OrderMamangementScreen> {
  int selectedTabIndex = 0, selectedIndex = 0;
  String? shopId, shopName, productName;
  String unitName = "", startDate = "", endDate = "", postStartDate = "", postEndDate = "";
  bool isLoading = true;

  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController roadAddressController = TextEditingController();
  final TextEditingController zoneController = TextEditingController();

  GlobalKey<FormState> shopNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopAddressKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopTypeKey = GlobalKey<FormState>();
  GlobalKey<FormState> ownerNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> ownerNumberKey = GlobalKey<FormState>();
  GlobalKey<FormState> dristrictKey = GlobalKey<FormState>();
  GlobalKey<FormState> thanaKey = GlobalKey<FormState>();
  GlobalKey<FormState> zipKey = GlobalKey<FormState>();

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

  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    getShopsAndProductsFromDataController();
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
                    child: Row(
                      children: [
                        buildOptionButtons(0, "Create Retail Order", () {
                          setState(() => selectedIndex = 0);
                        }),
                        buildOptionButtons(1, "Create Dealer Order", () {
                          setState(() => selectedIndex = 1);
                        }),
                        buildOptionButtons(2, "See Orders Status", () {
                          setState(() => selectedIndex = 2);
                        })
                      ],
                    ),
                  ),
                  if (isLoading)
                    const Center(child: CircularProgressIndicator()),
                  if (selectedIndex == 0) createRetailOrder(),
                  if (selectedIndex == 1) createDelerOrder(),
                  if (selectedIndex == 2)
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: DateToDateSearchingWidget(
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
                        onButtonPressed: () {},
                      ),
                    ),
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
          borderRadius: BorderRadius.circular(10.0),
          color: Colors.grey.shade200),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildTabButton("Create Order", 0),
          buildTabButton("History", 1)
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
            borderRadius: BorderRadius.circular(10),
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

  Widget createRetailOrder() {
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
        // textInputField(
        //     textController: ownerNameController, labelText: "Owner Name"),
        CustomSuggestionTextFormField(
          formKey: ownerNameKey,
          labelText: 'Customer Name',
          controller: ownerNameController,
          suggestions: allCustomerLists.map((e) => '${e["name"]}').toList(),
          onSuggestionSelected: (suggestion) {
            final selectedCustomer = allCustomerLists.firstWhere(
              (e) => e["name"] == suggestion,
              orElse: () => {},
            );
            if (selectedCustomer.isNotEmpty) {
              mobileController.text = selectedCustomer["cusmob"] ?? '';
            } else {
              mobileController.clear();
            }
          },
        ),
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
        ElevatedTextButton(text: "Add Shop", onTap: () {})
      ],
    );
  }

  Widget createDelerOrder() {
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
        const SizedBox(height: 20),
        ElevatedTextButton(text: "Add Shop", onTap: () {})
      ],
    );
  }

  /* Widget viewOrderLists() {
    return Column(
      children: [
        buildSegmentedProgressSection(context, 0.79),
        const SizedBox(height: 10.0),
        Expanded(
          child: ListView.builder(
            itemCount: totalOrders,
            itemBuilder: (context, index) {
              return ShopListItem(
                shopName: "Shop Number ${index + 1}",
                ownerName: "Owner ${index + 1}",
                mobile: "0123456789",
                roadAddress: "Road No. ${index + 1}",
                zoneName: "Zone Area ${index + 1}",
                shopAddress: "Naya Palton, 57 SEL Trident Tower, Dhaka.",
                onPressed: () {
                  setState(() {
                    shopNameController.text = "Shop ${index + 1}";
                    ownerNameController.text = "Owner ${index + 1}";
                    mobileController.text = "0123456789";
                    roadAddressController.text = "Road No. ${index + 1}";
                    zoneController.text = "Zone Area ${index + 1}";
                    addressController.text =
                        "Naya Palton, 57 SEL Trident Tower, Dhaka.";
                    selectedIndex = 0;
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  } */
}

/* alignment: MainAxisAlignment.start,
          spacing: 10.0,
          overflowAlignment: OverflowBarAlignment.start,
          overflowSpacing: 10.0, */

/* 
Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => pageController.jumpToPage(0),
                    child: Text("Tab 1"),
                  ),
                  TextButton(
                    onPressed: () => pageController.jumpToPage(1),
                    child: Text("Tab 2"),
                  ),
                  TextButton(
                    onPressed: () => pageController.jumpToPage(2),
                    child: Text("Tab 3"),
                  ),
                ],
              ),
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  children: [
                    createOrder(),
                    createOrder(),
                    DateToDateSearchWidget(
                      startDate: startDate,
                      startDateTime: (date) {
                        setState(() {
                          startDate = showingFormatedDate(date!);
                          postStartDate = postFormatedDate(date);
                        });
                      },
                      endDate: endDate,
                      endDateTime: (date) {
                        setState(() {
                          endDate = showingFormatedDate(date!);
                          postEndDate = postFormatedDate(date);
                        });
                      },
                    ),
                  ],
                ),
              ), */

/*  late TabController tabController;
  List<Widget> tabsName = [
    const Tab(text: "Retail Order"),
    const Tab(text: "Dealer Order"),
    const Tab(text: "Orders Status")
  ];
  
  TabBar(
                isScrollable: true,
                indicatorWeight: 3,
                tabAlignment: TabAlignment.start,
                padding: const EdgeInsets.all(0),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.black,
                dividerColor: Colors.transparent,
                controller: tabController,
                tabs: tabsName,
              ),
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: [
                    createOrder(),
                    createOrder(),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: DateToDateSearchWidget(
                        startDate: startDate,
                        startDateTime: (date) {
                          setState(() {
                            startDate = showingFormatedDate(date!);
                            postStartDate = postFormatedDate(date);
                          });
                        },
                        endDate: endDate,
                        endDateTime: (date) {
                          setState(() {
                            endDate = showingFormatedDate(date!);
                            postEndDate = postFormatedDate(date);
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ), */
