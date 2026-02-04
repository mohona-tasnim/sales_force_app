import 'package:flutter/material.dart';
import 'package:sales_force/Registration_Page/Components/data_controller.dart';

import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/district_thana_lists.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  bool isConnectedToInternet = true,
      isSavedPassword = false,
      isHiddenPassword = true;

  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController nidController = TextEditingController();
  TextEditingController passController = TextEditingController();

  GlobalKey<FormState> nameKey = GlobalKey<FormState>();
  GlobalKey<FormState> numberKey = GlobalKey<FormState>();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> addressKey = GlobalKey<FormState>();
  GlobalKey<FormState> nidKey = GlobalKey<FormState>();
  GlobalKey<FormState> dristrictKey = GlobalKey<FormState>();
  GlobalKey<FormState> thanaKey = GlobalKey<FormState>();
  GlobalKey<FormState> passKey = GlobalKey<FormState>();

  bool checkValidation() {
    if (nameKey.currentState!.validate() &&
        numberKey.currentState!.validate() &&
        emailKey.currentState!.validate() &&
        addressKey.currentState!.validate() &&
        nidKey.currentState!.validate() &&
        dristrictKey.currentState!.validate() &&
        thanaKey.currentState!.validate() &&
        passKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  @override
  void initState() {
    districtDependentDropDown();
    super.initState();
    savedServerLink = getStorageData.read('serverUrl') ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        key: widget.key,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                textInputField(
                  formKey: nameKey,
                  labelText: "Name",
                  textController: nameController,
                  withIcon: true,
                  icon: Icons.person,
                ),
                const SizedBox(
                  height: 5,
                ),
                numberInputField(
                  numberKey: numberKey,
                  labelText: "Mobile Number",
                  textController: numberController,
                  withIcon: true,
                  icon: Icons.phone_android_outlined,
                ),
                const SizedBox(
                  height: 5,
                ),
                emailInputTextField(
                    emailKey: emailKey,
                    withIcon: true,
                    emailController: emailController),
                const SizedBox(
                  height: 5,
                ),
                textInputField(
                  labelText: "Address",
                  formKey: addressKey,
                  textController: addressController,
                  withIcon: true,
                  icon: Icons.location_city,
                ),
                const SizedBox(
                  height: 5,
                ),
                numberInputField(
                  labelText: "NID",
                  numberKey: nidKey,
                  textController: nidController,
                  withIcon: true,
                  icon: Icons.card_membership,
                ),
                const SizedBox(
                  height: 5,
                ),
                Form(
                  key: dristrictKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: DropdownButtonFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon:
                          const Icon(Icons.apartment_outlined, color: appColor1),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        // borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: appColor1, width: 2.0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    isExpanded: true,
                    hint: const Text("== Select District =="),
                    value: selectedDistrict,
                    onChanged: (newValue) {
                      setState(() {
                        thanaLists = [];
                        thanaDependentDropDown(districts[newValue!]);
                        selectedDistrict = "$newValue";
                      });
                    },
                    items: districtLists.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(
                          "$e",
                          style: const TextStyle(fontSize: 13),
                        ),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null || value.toString().trim().isEmpty) {
                        return "This field should not be empty!";
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Form(
                  key: thanaKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: DropdownButtonFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon:
                          const Icon(Icons.house_outlined, color: appColor1),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12.0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        // borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: appColor1, width: 2.0),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    isExpanded: true,
                    hint: const Text("== Selected Thana =="),
                    value: selectedThana,
                    onChanged: (newValue) {
                      setState(() {
                        selectedThana = "$newValue";
                      });
                    },
                    items: thanaLists.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text("$e", style: const TextStyle(fontSize: 13)),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null || value.toString().trim().isEmpty) {
                        return "This field should not be empty!";
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                passwordInputField(
                    passKey: passKey,
                    passController: passController,
                    isHiddenPassword: isHiddenPassword,
                    withIcon: true,
                    onIconTapped: () {
                      setState(() {
                        isHiddenPassword = !isHiddenPassword;
                      });
                    }),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      isConnectedToInternet = await checkInternetConnection();
                      if (savedServerLink.isEmpty || savedServerLink == "") {
                        // ignore: use_build_context_synchronously
                        showErrorDialog(
                            context, "Please Enter Server URL First!");
                      }
                      if (checkValidation()) {
                        if (isConnectedToInternet) {
                          // ignore: use_build_context_synchronously
                          registrationDataController(
                              context: context,
                              nameController: nameController,
                              numberController: numberController,
                              emailController: emailController,
                              addressController: addressController,
                              nidController: nidController,
                              districtController: selectedDistrict!,
                              thanaController: selectedThana!,
                              passController: passController);
                        } else {
                          // ignore: use_build_context_synchronously
                          noInternetDialog(context);
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Colors.black,
                    ),
                    child: const Text(
                      "Signup",
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
