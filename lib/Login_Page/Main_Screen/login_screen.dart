import 'package:flutter/material.dart';
import 'package:sales_force/Custom_Widgets/Native/api_url_links.dart';
import 'package:sales_force/Custom_Widgets/Native/check_internet_connection.dart';

import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Components/data_controller.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool isConnectedToInternet = true, isSavedPassword = false, isHidden = true;

  final GlobalKey<FormState> numberKey = GlobalKey<FormState>();
  final GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  final GlobalKey<FormState> passKey = GlobalKey<FormState>();

  TextEditingController userIdController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  getDataFromStorage() {
    setState(() {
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
    return Column(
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
                onIconTapped: () => setState(() => isHidden = !isHidden),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: isSavedPassword,
                    checkColor: Colors.white,
                    activeColor: Colors.black,
                    side: const BorderSide(color: Colors.grey),
                    onChanged: (value) {
                      setState(() {
                        isSavedPassword = value!;
                        getStorageData.write('isSavedPassword', value);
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
                    isConnectedToInternet = await checkInternetConnection();

                    if (savedServerLink.isEmpty || savedServerLink == "") {
                      // ignore: use_build_context_synchronously
                      showErrorDialog(
                          context, "Please Enter Server URL First!");
                      return;
                    }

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
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 3,
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
