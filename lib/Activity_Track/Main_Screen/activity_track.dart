import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:sales_force/Activity_Track/Components/radio_button.dart';

import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/district_thana_lists.dart';
import '../../Custom_Widgets/Native/drop_down_button.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Shop_Management_Page/Components/get_latitude_longitude.dart';
import '../../Shop_Management_Page/Components/shop_type_lists.dart';
import '../../Shop_Management_Page/Main_Screen/shop_management_screen.dart';
import '../Components/data_controller.dart';

class ActivityTrackScreen extends StatefulWidget {
  final List argumentsData;
  const ActivityTrackScreen({super.key, required this.argumentsData});

  @override
  State<ActivityTrackScreen> createState() => _ActivityTrackScreenState();
}

class _ActivityTrackScreenState extends State<ActivityTrackScreen> {
  String selectedOption = 'Call';
  int? leadId;
  String selectedShopType = "",
      selectedDistrict = "",
      selectedThana = "",
      screenType = "create";
  String latitude = "",
      longitude = "",
      region = "",
      postalCode = "",
      imageUrl = "";

  final TextEditingController shopNameController = TextEditingController();
  final TextEditingController shopAddressController = TextEditingController();
  final TextEditingController employeeNameController = TextEditingController();
  final TextEditingController employeeNumberController =
      TextEditingController();
  final TextEditingController employeeEmailController = TextEditingController();
  final TextEditingController discussController = TextEditingController();
  final TextEditingController socialLinkController = TextEditingController();
  final TextEditingController zipController = TextEditingController();

  GlobalKey<FormState> shopNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopAddressKey = GlobalKey<FormState>();
  GlobalKey<FormState> shopTypeKey = GlobalKey<FormState>();
  GlobalKey<FormState> employeeNameKey = GlobalKey<FormState>();
  GlobalKey<FormState> employeeNumberKey = GlobalKey<FormState>();
  GlobalKey<FormState> dristrictKey = GlobalKey<FormState>();
  GlobalKey<FormState> thanaKey = GlobalKey<FormState>();
  GlobalKey<FormState> discussKey = GlobalKey<FormState>();
  GlobalKey<FormState> socialLinkKey = GlobalKey<FormState>();
  GlobalKey<FormState> zipKey = GlobalKey<FormState>();

  bool checkValidation() {
    if (shopNameKey.currentState!.validate() &&
        shopAddressKey.currentState!.validate() &&
        shopTypeKey.currentState!.validate() &&
        employeeNameKey.currentState!.validate() &&
        employeeNumberKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  @override
  void initState() {
    leadId = widget.argumentsData[0]["leadid"];
    shopNameController.text = widget.argumentsData[0]["shopName"];
    shopAddressController.text = widget.argumentsData[0]["shopAddress"];
    selectedShopType = widget.argumentsData[0]["shopType"];
    selectedDistrict = widget.argumentsData[0]["district"];
    selectedThana = widget.argumentsData[0]["thana"];
    super.initState();
    // print("Lead Id: $leadId");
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
            title: const Text("Lead Activity Track"),
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Get.to(const ShopManagementScreen());
              },
            )),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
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
                  formKey: employeeNameKey,
                  textController: employeeNameController,
                  labelText: "Shop Employee Name"),
              const SizedBox(height: 8),
              numberInputField(
                  numberKey: employeeNumberKey,
                  textController: employeeNumberController,
                  labelText: "Shop Employee Mobile"),
              const SizedBox(height: 8),
              emailInputTextField(emailController: employeeEmailController),
              const SizedBox(height: 20),
              CustomizedRadioTextButton(
                selectedOption: selectedOption,
                buttonOptions: const ["Call", "Email", "Visit", "Social Media"],
                onOptionSelected: (option) {
                  setState(() {
                    selectedOption = option;
                  });
                },
              ),
              const SizedBox(height: 20),
              selectedOption == "Social Media"
                  ? textInputField(
                      formKey: socialLinkKey,
                      textController: socialLinkController,
                      labelText: "Social Link",
                      maxLines: 3)
                  : Container(),
              const SizedBox(height: 8),
              selectedOption == "Call" ||
                      selectedOption == "Email" ||
                      selectedOption == "Social Media"
                  ? textInputField(
                      formKey: discussKey,
                      textController: discussController,
                      labelText: "Discussion",
                      maxLines: 3)
                  : Container(),
              selectedOption == "Visit"
                  ? Column(
                      children: [
                        dropdownButtonTextFormField(
                            // formKey: dristrictKey,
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
                            // formKey: thanaKey,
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
                      ],
                    )
                  : Container(),
              const SizedBox(height: 20),
              ElevatedTextButton(
                  text: "Add Activity",
                  onTap: () async {
                    isConnectedToInternet = await checkInternetConnection();
                    Position position = await getGeoLocationPosition();
                    List<Placemark> placemarks = await placemarkFromCoordinates(
                        position.latitude, position.longitude);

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

                    debugPrint("Region: $region, Postal-Code: $postalCode");

                    if (checkValidation()) {
                      if (isConnectedToInternet) {
                        // ignore: use_build_context_synchronously
                        bool isAdded = await updateLeadActivityDataController(
                            context: context,
                            leadId: leadId!,
                            salesmanId: savedUserId,
                            shopNameController: shopNameController,
                            shopAddressController: shopAddressController,
                            shopType: selectedShopType,
                            latitude: latitude,
                            longitude: longitude,
                            empNameController: employeeNameController,
                            empNumberController: employeeNumberController,
                            empEmailController: employeeEmailController,
                            socialLink: socialLinkController.text,
                            district: selectedDistrict,
                            thana: selectedThana,
                            zipController: zipController,
                            region: region,
                            discussion: discussController.text,
                            token: savedToken);
                        if (isAdded) {
                          employeeNameController.clear();
                          employeeNumberController.clear();
                          employeeEmailController.clear();
                          socialLinkController.clear();
                          discussController.clear();
                          zipController.clear();
                          selectedDistrict = "Select District";
                          selectedThana = "Selected Thana";
                        }
                      } else {
                        // ignore: use_build_context_synchronously
                        noInternetDialog(context);
                      }
                    }
                  })
            ],
          ),
        ),
      ),
    );
  }
}
