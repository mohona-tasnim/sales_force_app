import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/GetX_Widgets/get_storage.dart';
import 'package:sales_force/Custom_Widgets/Native/api_url_links.dart';
import 'package:sales_force/Custom_Widgets/Native/confirmation_alert.dart';
import 'package:sales_force/Custom_Widgets/Native/drop_down_button.dart';
import 'package:sales_force/Home_Page/Main_Screen/home_screen.dart';
import 'package:sales_force/Shop_Management_Page/Components/data_controller.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/district_thana_lists.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/networkimage_with_placeholder.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Image_Processing/image_data_controller.dart';
import '../../Image_Processing/image_taking.dart';
import '../Components/get_latitude_longitude.dart';
import '../Components/shop_list_design.dart';
import '../Components/shop_type_lists.dart';

class ShopManagementScreen extends StatefulWidget {
  const ShopManagementScreen({super.key});

  @override
  State<ShopManagementScreen> createState() => _ShopManagementScreenState();
}

class _ShopManagementScreenState extends State<ShopManagementScreen> {
  int totalShops = 10, selectedIndex = 0, leadId = 0, leadStatus = 9;
  double progress = 0.0;
  String selectedShopType = "",
      selectedDistrict = "",
      selectedThana = "",
      screenType = "create";
  String latitude = "",
      longitude = "",
      region = "",
      postalCode = "",
      imageUrl = "";
  // bool isConnectedToInternet = true;
  final ImageController imageController = Get.find();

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

  clearControllers() {
    shopNameController.clear();
    shopAddressController.clear();
    selectedShopType = "";
    ownerNameController.clear();
    ownerNumberController.clear();
    ownerEmailController.clear();
    selectedDistrict = "";
    selectedThana = "";
    zipController.clear();
    imageUrl = "";
    imageController.deleteImage(ImageType.shop);
  }

  double leadTarget = 0,
      totalLead = 0,
      salesTarget = 0,
      totalSales = 0,
      ownTarget = 0,
      totalOwn = 0;
  getStorageDataFromController() {
    leadTarget = double.parse(getStorageData.read("lead_target").toString() ?? '0.0');
    totalLead = double.parse(getStorageData.read("total_lead").toString());
    salesTarget = double.parse(getStorageData.read("sales_target").toString());
    totalSales = double.parse(getStorageData.read("total_sales").toString());
    ownTarget = double.parse(getStorageData.read("own_target").toString());
    totalOwn = double.parse(getStorageData.read("total_own").toString());
    if (leadTarget == 0 &&
        totalLead == 0 &&
        salesTarget == 0 &&
        totalSales == 0 &&
        ownTarget == 0 &&
        totalOwn == 0) {
      leadTarget = 1;
      totalLead = 1;
      salesTarget = 1;
      totalSales = 1;
      ownTarget = 1;
      totalOwn = 1;
    }

    setState(() {
      progress = (totalLead / leadTarget) * 100;
    });
  }

  @override
  void initState() {
    districtDependentDropDown();
    super.initState();
    getStorageDataFromController();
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
    return PopScope(
      onPopInvoked: (didPop) {
        if (didPop) {
          Get.to(const ShopManagementScreen());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Lead Management"),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Get.to(const HomeScreen());
            },
          ),
        ),
        body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                tabButtons(),
                const SizedBox(height: 10),
                Expanded(
                  child: IndexedStack(
                    index: selectedIndex,
                    children: <Widget>[addShop(), viewShopList()],
                  ),
                ),
              ],
            )),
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
          buildTabButton("Add New Shop", 0, () {
            clearControllers();
            setState(() {
              imageUrl = "";
              selectedIndex = 0;
              screenType = "create";
            });
          }),
          buildTabButton("View Shop List", 1, () async {
            isConnectedToInternet = await checkInternetConnection();
            if (isConnectedToInternet) {
              // ignore: use_build_context_synchronously
              getAllLeadsDataController(
                  context: context, salesmanId: savedUserId, token: savedToken);
              setState(() {
                selectedIndex = 1;
                screenType = "update";
              });
            } else {
              // ignore: use_build_context_synchronously
              noInternetDialog(context);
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

  Widget addShop() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: EdgeInsets.zero,
            color: appColor1,
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(
                      () => ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: imageController.shopImage.value != null
                            ? Image.memory(
                                imageController.shopImage.value!,
                                height: 100,
                                width: screenWidth * 0.33,
                                fit: BoxFit.fill,
                              )
                            : imageUrl.isEmpty
                                ? Image.asset(
                                    'assets/images/empty_image.jpg',
                                    height: 100,
                                    width: screenWidth * 0.33,
                                    fit: BoxFit.fill,
                                  )
                                : NetworkImageWithPlaceholder(
                                    height: 110,
                                    width: screenWidth * 0.33,
                                    imageUrl: imageUrl),
                      ),
                    ),
                    const Row(
                      children: [
                        VerticalDivider(
                            indent: 10,
                            endIndent: 10,
                            color: Colors.white,
                            thickness: 1),
                        VerticalDivider(color: Colors.white, thickness: 2),
                        VerticalDivider(
                            indent: 10,
                            endIndent: 10,
                            color: Colors.white,
                            thickness: 1),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          child: const Row(
                            children: [
                              Icon(Icons.add_a_photo, color: Colors.white),
                              SizedBox(width: 12),
                              Text("Add",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                backgroundColor: Colors.transparent,
                                builder: ((builder) => showingImageBottomSheet(
                                    context, ImageType.shop)));
                          },
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        GestureDetector(
                          child: const Row(
                            children: [
                              Icon(Icons.no_photography_rounded,
                                  color: Colors.red),
                              SizedBox(width: 12),
                              Text("Delete",
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold))
                            ],
                          ),
                          onTap: () {
                            setState(() {
                              imageUrl = "";
                              croppedImageFile = null;
                            });
                            imageController.deleteImage(ImageType.shop);
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          textInputField(
              formKey: shopNameKey,
              textController: shopNameController,
              labelText: "Shop Name"),
          const SizedBox(height: 8),
          textInputField(
              formKey: shopAddressKey,
              textController: shopAddressController,
              labelText: "Shop Address"),
          const SizedBox(height: 8),
          dropdownButtonTextFormField(
              formKey: shopTypeKey,
              withIcon: false,
              labelText: "Shop Type",
              dropDownValue: selectedShopType,
              dropDownListItems: shopTypeLists,
              onChanged: (newValue) {
                setState(() {
                  selectedShopType = "$newValue";
                });
              }),
          const SizedBox(height: 8),
          textInputField(
              formKey: ownerNameKey,
              textController: ownerNameController,
              labelText: "Shop Owner Name"),
          const SizedBox(height: 8),
          numberInputField(
              numberKey: ownerNumberKey,
              textController: ownerNumberController,
              labelText: "Shop Owner Mobile"),
          const SizedBox(height: 8),
          emailInputTextField(emailController: ownerEmailController),
          const SizedBox(height: 8),
          dropdownButtonTextFormField(
              formKey: dristrictKey,
              withIcon: false,
              labelText: "== Select District ==",
              dropDownValue: selectedDistrict,
              dropDownListItems: districtLists,
              onChanged: (newValue) {
                setState(() {
                  thanaLists = [];
                  thanaDependentDropDown(districts[newValue!]);
                  selectedDistrict = "$newValue";
                });
              }),
          const SizedBox(height: 8),
          dropdownButtonTextFormField(
              formKey: thanaKey,
              withIcon: false,
              labelText: "== Selected Thana ==",
              dropDownValue: selectedThana,
              dropDownListItems: thanaLists,
              onChanged: (newValue) {
                setState(() {
                  selectedThana = "$newValue";
                });
              }),
          const SizedBox(height: 8),
          textInputField(
              formKey: zipKey,
              isActive: false,
              textController: zipController,
              labelText: "ZIP Code"),
          const SizedBox(height: 20),
          ElevatedTextButton(
              text: "Add Shop",
              onTap: () async {
                isConnectedToInternet = await checkInternetConnection();
                Position position = await getGeoLocationPosition();
                List<Placemark> placemarks = await placemarkFromCoordinates(
                    position.latitude, position.longitude);
                base64Image = getStorageData.read("shopImage") ?? "";

                if (placemarks.isNotEmpty) {
                  Placemark place = placemarks[0];
                  setState(() {
                    latitude = position.latitude.toString();
                    longitude = position.longitude.toString();
                    region = place.locality ?? '';
                    postalCode = place.postalCode ?? '';
                    zipController.text = postalCode;
                  });
                } else {
                  setState(() {
                    region = '';
                    postalCode = '';
                  });
                }

                if (checkValidation()) {
                  if (isConnectedToInternet) {
                    bool success = false;

                    if (screenType == "create") {
                      // ignore: use_build_context_synchronously
                      success = await createLeadDataController(
                        context: context,
                        salesmanId: savedUserId,
                        salesmanName: savedUserName,
                        shopNameController: shopNameController,
                        shopAddressController: shopAddressController,
                        shopType: selectedShopType,
                        shopImage: base64Image,
                        latitude: latitude,
                        longitude: longitude,
                        ownerNameController: ownerNameController,
                        ownerNumberController: ownerNumberController,
                        emailController: ownerEmailController,
                        district: selectedDistrict,
                        thana: selectedThana,
                        zipController: zipController,
                        token: savedToken,
                      );
                    } else {
                      // ignore: use_build_context_synchronously
                      success = await updateLeadDataController(
                        context: context,
                        leadId: leadId,
                        salesmanId: savedUserId,
                        salesmanName: savedUserName,
                        shopNameController: shopNameController,
                        shopAddressController: shopAddressController,
                        shopType: selectedShopType,
                        shopImage: base64Image,
                        latitude: latitude,
                        longitude: longitude,
                        ownerNameController: ownerNameController,
                        ownerNumberController: ownerNumberController,
                        emailController: ownerEmailController,
                        district: selectedDistrict,
                        thana: selectedThana,
                        zipController: zipController,
                        token: savedToken,
                      );
                    }

                    if (success) {
                      clearControllers();
                    }
                  } else {
                    // ignore: use_build_context_synchronously
                    noInternetDialog(context);
                  }
                }
              })
        ],
      ),
    );
  }

  Widget viewShopList() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              color: Colors.grey.shade200),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.store_mall_directory_outlined),
                  const SizedBox(width: 8),
                  Obx(() => Expanded(
                        child: Text(
                            "Total Shops Added : ${allLeadsList.length} / ${leadTarget.toInt()}",
                            style: const TextStyle(
                                fontSize: 16, color: Colors.black)),
                      )),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: screenWidth * 0.7,
                    child: LinearProgressIndicator(
                      color: progress <= 29
                          ? Colors.red
                          : progress >= 30 && progress <= 69
                              ? Colors.orange
                              : Colors.green,
                      backgroundColor: Colors.white,
                      value: progress / 100,
                      minHeight: 18,
                    ),
                  ),
                  Text(
                    '${progress.toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        const SizedBox(height: 10.0),
        Obx(
          () => Expanded(
            child: ListView.builder(
              itemCount: allLeadsList.length,
              itemBuilder: (context, index) {
                return ShopListItem(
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
                  onStatusUpdate: (changedStatus) async {
                    if (isConnectedToInternet) {
                      bool success = false;

                      success = await updateLeadStatusDataController(
                        context: context,
                        leadId: allLeadsList[index]["xleadid"],
                        salesmanId: savedUserId,
                        status: changedStatus == 'Communicating'
                            ? 2
                            : changedStatus == 'Lost'
                                ? 0
                                : 1,
                        token: savedToken,
                      );
                      if (success) {
                        setState(() {
                          leadStatus = changedStatus == 'Communicating'
                              ? 2
                              : changedStatus == 'Lost'
                                  ? 0
                                  : 1;
                        });
                      }
                    } else {
                      // ignore: use_build_context_synchronously
                      noInternetDialog(context);
                    }
                  },
                  onUpdate: () {
                    setState(() {
                      leadId = allLeadsList[index]["xleadid"];
                      shopNameController.text =
                          allLeadsList[index]["xshopname"] ?? "";
                      shopAddressController.text =
                          allLeadsList[index]["xshopaddress"] ?? "";
                      selectedShopType = allLeadsList[index]["xshoptype"] ?? "";
                      ownerNameController.text =
                          allLeadsList[index]["xshopownername"] ?? "";
                      ownerNumberController.text =
                          allLeadsList[index]["xshopownernumber"] ?? "";
                      ownerEmailController.text =
                          allLeadsList[index]["xshopowneremail"] ?? "";
                      selectedDistrict = allLeadsList[index]["xstate"] ?? "";
                      selectedThana = allLeadsList[index]["xcity"] ?? "";
                      zipController.text = allLeadsList[index]["xzip"] ?? "";
                      imageUrl =
                          "http://192.168.10.15:3000/sales/image/${allLeadsList[index]["xshopimg"]}";
                      selectedIndex = 0;
                      screenType = "update";
                    });
                  },
                  onDelete: () {
                    confirmationAlertDialog(context,
                        message: "Are you sure want to delete?",
                        onConfirm: () async {
                      Navigator.pop(context);
                      if (isConnectedToInternet) {
                        bool success = false;

                        success = await deleteLeadDataController(
                          context: context,
                          salesmanId: savedUserId,
                          leadid: allLeadsList[index]["xleadid"],
                          token: savedToken,
                        );
                        if (success) {
                          allLeadsList.removeWhere((element) =>
                              element["xleadid"] ==
                              allLeadsList[index]["xleadid"]);
                        }
                      } else {
                        // ignore: use_build_context_synchronously
                        noInternetDialog(context);
                      }
                    });
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
