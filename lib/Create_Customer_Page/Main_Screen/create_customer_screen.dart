import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/confirmation_alert.dart';
import '../../Custom_Widgets/Native/empty_data_showing.dart';
import '../../Custom_Widgets/Native/no_internet_showing.dart';
import '../../Custom_Widgets/Native/success_alart_dialog.dart';
import '../Components/customer_list_card_design.dart';
import '../Components/data_controller.dart';
import '../Components/lead_card_design.dart';

class CreateCustomerScreen extends StatefulWidget {
  const CreateCustomerScreen({super.key});

  @override
  State<CreateCustomerScreen> createState() => _CreateCustomerScreenState();
}

class _CreateCustomerScreenState extends State<CreateCustomerScreen> {
  int leadId = 0, leadStatus = 9, selectedIndex = 0;
  String selectedShopType = "", imageUrl = "";

  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController shopAddressController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  final TextEditingController ownerNumberController = TextEditingController();
  final TextEditingController ownerEmailController = TextEditingController();
  final TextEditingController zipController = TextEditingController();

  GlobalKey<FormState> shopNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopAddressKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopTypeKey = GlobalKey<FormState>();
  GlobalKey<FormState> ownerNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> ownerNumberKey = GlobalKey<FormState>();
  GlobalKey<FormState> dristrictKey = GlobalKey<FormState>();
  GlobalKey<FormState> thanaKey = GlobalKey<FormState>();
  GlobalKey<FormState> zipKey = GlobalKey<FormState>();

  bool checkValidation() {
    if (shopNameKey.currentState!.validate() &&
        shopAddressKey.currentState!.validate() &&
        shopTypeKey.currentState!.validate() &&
        ownerNameKey.currentState!.validate() &&
        ownerNumberKey.currentState!.validate() &&
        dristrictKey.currentState!.validate() &&
        thanaKey.currentState!.validate() &&
        zipKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  getLeadsData() async {
    isConnectedToInternet = await checkInternetConnection();

    if (isConnectedToInternet) {
      // ignore: use_build_context_synchronously
      bool success = await getAllLeadsDataController(
          context: context, salesmanId: savedUserId, token: savedToken);
      if (success) {
        setState(() {
          allLeadsList;
        });
      }
    }

    // print(allLeadsList);
  }

  @override
  void initState() {
    getLeadsData();
    super.initState();
  }

  @override
  void dispose() {
    shopNameController.dispose();
    shopAddressController.dispose();
    selectedShopType = "";
    ownerNameController.dispose();
    ownerNumberController.dispose();
    ownerEmailController.dispose();
    zipController.dispose();
    imageUrl = "";
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Customer"),
        centerTitle: true,
      ),
      body: isConnectedToInternet
          ? SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  tabButtons(),
                  const SizedBox(height: 10),
                  IndexedStack(
                    index: selectedIndex,
                    children: <Widget>[viewAllLeadList(), customerLists()],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            )
          : noInternetShowingWidget(context),
    );
  }

  customerLists() {
    return allCustomerLists.isEmpty
        ? Padding(
            padding: EdgeInsets.only(top: screenHeight * 0.2),
            child: emptyDataShowingWidget(
              icon: Icons.list_alt_outlined,
              message: "No customer added yet...❗",
            ),
          )
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: allCustomerLists.length,
            itemBuilder: (context, index) => CustomerListCardItem(
                status: allCustomerLists[index]["xstatus"],
                cusName: allCustomerLists[index]["xorg"] ?? "",
                cusMobile: allCustomerLists[index]["xphone"] ?? "",
                shopName: allCustomerLists[index]["xshopname"] ?? "",
                shopImage: allCustomerLists[index]["xshopimg"] ?? "",
                shopType: allCustomerLists[index]["xshoptype"] ?? "",
                shopAddress: allCustomerLists[index]["xshopaddress"] ?? "",
                onDelete: () async {
                  isConnectedToInternet = await checkInternetConnection();

                  // ignore: use_build_context_synchronously
                  confirmationAlertDialog(context,
                      message: "Are you sure want to delete?",
                      onConfirm: () async {
                    Navigator.pop(context);

                    if (isConnectedToInternet) {
                      bool success = await deleteCustomerDataController(
                          context: context,
                          xcus: allCustomerLists[index]["xcus"],
                          salesmanId: savedUserId,
                          token: savedToken);
                      if (success) {
                        setState(() {
                          allCustomerLists.removeAt(index);
                        });
                      }
                    } else {
                      // ignore: use_build_context_synchronously
                      noInternetShowDialog(context);
                    }
                  });
                }));
  }

  viewAllLeadList() {
    return allLeadsList.isEmpty
        ? Padding(
            padding: EdgeInsets.only(top: screenHeight * 0.2),
            child: emptyDataShowingWidget(
              icon: Icons.list_alt_outlined,
              message: "No own leads available...❗",
            ),
          )
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: allLeadsList.length,
            itemBuilder: (context, index) => LeadListCardItem(
                  status: leadStatus == 9
                      ? allLeadsList[index]["xstatus"]
                      : leadStatus,
                  leadid: allLeadsList[index]["xleadid"] ?? "",
                  shopName: allLeadsList[index]["xshopname"] ?? "",
                  shopImage: allLeadsList[index]["xshopimg"] ?? "",
                  ownerName: allLeadsList[index]["xshopownername"] ?? "",
                  ownerMobile: allLeadsList[index]["xshopownernumber"] ?? "",
                  shopType: allLeadsList[index]["xshoptype"] ?? "",
                  shopAddress: allLeadsList[index]["xshopaddress"] ?? "",
                  district: allLeadsList[index]["xstate"] ?? "",
                  thana: allLeadsList[index]["xcity"] ?? "",
                  onCreate: () async {
                    isConnectedToInternet = await checkInternetConnection();

                    if (isConnectedToInternet) {
                      // ignore: use_build_context_synchronously
                      final response = await createCustomerDataService(
                        xleadid: int.parse(
                            allLeadsList[index]["xleadid"].toString()),
                        xorg: allLeadsList[index]["xshopownername"] ?? "",
                        xmobile: allLeadsList[index]["xshopownernumber"] ?? "",
                        xemail: allLeadsList[index]["xshopowneremail"] ?? "",
                        xsalesmanid: savedUserId,
                        xsalesmanname: savedUserName,
                        xshopname: allLeadsList[index]["xshopname"] ?? "",
                        xshopaddress: allLeadsList[index]["xshopaddress"] ?? "",
                        xshoptype: allLeadsList[index]["xshoptype"] ?? "",
                        xshopimg: allLeadsList[index]["xshopimg"] ?? "",
                        token: savedToken,
                      );
                      if (response["success"]) {
                        if (context.mounted) {
                          // ignore: use_build_context_synchronously
                          showSuccessDialog(
                              context: context,
                              successText: response["message"],
                              onSuccess: () {
                                setState(() {
                                  allLeadsList.removeAt(index);
                                });
                                Navigator.pop(context);
                              });
                        }
                      } else {
                        // ignore: use_build_context_synchronously
                        if (context.mounted) {
                          getErrorDialog(context, response["message"]);
                        }
                      }
                    } else {
                      // ignore: use_build_context_synchronously
                      noInternetShowDialog(context);
                    }
                  },
                ));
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
          buildTabButton("All Leads", 0, () {
            setState(() {
              selectedIndex = 0;
            });
          }),
          buildTabButton("Customer List", 1, () async {
            isConnectedToInternet = await checkInternetConnection();
            if (isConnectedToInternet) {
              bool success = await getAllCustomersBySalesman(
                salesmanId: savedUserId,
                token: savedToken,
              );

              if (success) {
                setState(() {
                  allCustomerLists;
                  selectedIndex = 1;
                });
              }
            } else {
              // ignore: use_build_context_synchronously
              noInternetShowDialog(context);
            }
          })
        ],
      ),
    );
  }

  Widget buildTabButton(String text, int index, Function()? onTap) {
    return SizedBox(
      width: screenWidth * 0.42,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          backgroundColor:
              selectedIndex == index ? Colors.white : Colors.grey.shade200,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(text, style: const TextStyle(color: Colors.black)),
      ),
    );
  }
}
