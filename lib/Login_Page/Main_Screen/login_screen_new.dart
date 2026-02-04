import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/Native/api_url_links.dart';
import 'package:sales_force/Custom_Widgets/Native/app_modules.dart';
import 'package:sales_force/Custom_Widgets/Native/check_internet_connection.dart';

import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/app_closing_alert.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../../Home_Page/Main_Screen/home_screen.dart';
import '../../Registration_Page/Main_Screen/registration_screen.dart';
import '../Components/data_controller.dart';

class LoginScreenNew extends StatefulWidget {
  const LoginScreenNew({super.key});

  @override
  State<LoginScreenNew> createState() => _LoginScreenNewState();
}

class _LoginScreenNewState extends State<LoginScreenNew> {
  bool isConnectedToInternet = true, isSavedPassword = false, isHidden = true;

  final GlobalKey<FormState> numberKey = GlobalKey<FormState>();
  final GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  final GlobalKey<FormState> passKey = GlobalKey<FormState>();
  final GlobalKey<FormState> serverKey = GlobalKey<FormState>();

  TextEditingController userIdController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController serverController = TextEditingController();

  getDataFromStorage() {
    setState(() {
      serverController.text = getStorageData.read('serverUrl') ?? "";
      savedServerLink = getStorageData.read('serverUrl') ?? "";
      isSavedPassword = getStorageData.read('isSavedPassword') == null
          ? false
          : getStorageData.read('isSavedPassword') == false
              ? false
              : true;
      emailController.text = isSavedPassword == true
          ? getStorageData.read('xemail') == null
              ? ""
              : getStorageData.read('xemail').toString()
          : "";
      passController.text = isSavedPassword == true
          ? getStorageData.read('xpassword') == null
              ? ""
              : getStorageData.read('xpassword').toString()
          : "";
    });
    // print("${isSavedPassword.toString()}");
  }

  bool checkValidation() {
    if (emailKey.currentState!.validate() && passKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  @override
  void initState() {
    getDataFromStorage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          appClosingAlert(
              context: context,
              message: "Are you sure you want to exit this application?",
              onAgreeButton: () {
                if (Platform.isAndroid) {
                  SystemNavigator.pop();
                } else if (Platform.isIOS) {
                  exit(0);
                }
              });
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: Container(
            decoration: const BoxDecoration(
              color: appColor1,
            ),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 80),
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 4,
                          blurRadius: 8,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            const SizedBox(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox(
                                    width: 48), // Placeholder for symmetry
                                const Text(
                                  "LOGIN",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                /* IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        title: const Text(
                                          "Server Configuration",
                                          style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        content: Form(
                                          key: serverKey,
                                          child: TextFormField(
                                            controller: serverController,
                                            decoration: InputDecoration(
                                              labelText: "Server URL",
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              contentPadding:
                                                  const EdgeInsets.all(12),
                                            ),
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return "This field should not be empty!";
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: const Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              if (serverController
                                                  .text.isEmpty) {
                                                showErrorDialog(context,
                                                    "Please Enter Server URL First!");
                                              } else {
                                                setState(() {
                                                  savedServerLink =
                                                      serverController.text;
                                                  getStorageData.write(
                                                      'serverUrl',
                                                      serverController.text);
                                                  Navigator.pop(context);
                                                });
                                              }
                                            },
                                            child: const Text("Save"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.settings_rounded),
                                ) */
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Form Card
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  emailInputTextField(
                                    emailKey: emailKey,
                                    withIcon: true,
                                    emailController: emailController,
                                  ),
                                  const SizedBox(height: 16),
                                  passwordInputField(
                                    passKey: passKey,
                                    withIcon: true,
                                    passController: passController,
                                    isHiddenPassword: isHidden,
                                    onIconTapped: () =>
                                        setState(() => isHidden = !isHidden),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: isSavedPassword,
                                        checkColor: Colors.white,
                                        activeColor: Colors.black,
                                        side: const BorderSide(
                                            color: Colors.grey),
                                        onChanged: (value) {
                                          setState(() {
                                            isSavedPassword = value!;
                                            getStorageData.write(
                                                'isSavedPassword', value);
                                          });
                                        },
                                      ),
                                      const Text(
                                        'Remember me',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        isConnectedToInternet =
                                            await checkInternetConnection();

                                        /* if (serverController.text.isEmpty) {
                                          // ignore: use_build_context_synchronously
                                          showErrorDialog(context,
                                              "Please Enter Server URL First!");
                                          return;
                                        } */

                                        if (checkValidation()) {
                                          if (isConnectedToInternet) {
                                            // ignore: use_build_context_synchronously
                                            loginStatus(
                                              context: context,
                                              emailController: emailController,
                                              passController: passController,
                                            );
                                          } else {
                                            // ignore: use_build_context_synchronously
                                            noInternetDialog(context);
                                          }
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        elevation: 3,
                                      ),
                                      child: const Text(
                                        "Login",
                                        style: TextStyle(
                                            fontSize: 16, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 30),
                            Column(
                              children: [
                                const Text(
                                  "Don't have an account?",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                OutlinedButton(
                                  onPressed: () {
                                    Get.to(const RegistrationScreen());
                                  },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                      color: appColor1,
                                      width: 2,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: const Text(
                                    'Register Now',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 30),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
