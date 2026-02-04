import 'package:flutter/material.dart';

import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/show_snackbar.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import 'password_update_data_controller.dart';

changePasswordField(
    {required BuildContext context,
    required GlobalKey<FormState> oldPassKey,
    required TextEditingController oldPassController,
    required GlobalKey<FormState> newPassKey,
    required TextEditingController newPassController,
    required GlobalKey<FormState> confirmPassKey,
    required TextEditingController confirmPassController,
    required String userId,
    required String token}) {
  return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: ((builder) => Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 8,
                    width: 50,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.0),
                        color: Colors.grey.shade400),
                  ),
                ),
                textInputField(
                    formKey: oldPassKey,
                    labelText: "Old Password",
                    hintText: "Old Password",
                    textController: oldPassController),
                const SizedBox(height: 10),
                textInputField(
                    formKey: newPassKey,
                    labelText: "New Password",
                    hintText: "New Password",
                    textController: newPassController),
                const SizedBox(height: 10),
                textInputField(
                    formKey: confirmPassKey,
                    labelText: "Confirm Password",
                    hintText: "Confirm Password",
                    textController: confirmPassController),
                const SizedBox(height: 20),
                ElevatedTextButton(
                    width: screenWidth * 0.9,
                    onTap: () async {
                      isConnectedToInternet = await checkInternetConnection();

                      if (oldPassController.text.isEmpty ||
                          newPassController.text.isEmpty ||
                          confirmPassController.text.isEmpty) {
                        // ignore: use_build_context_synchronously
                        showCustomizedSnackBar(
                            context, "Please, Fill all the required field!");
                      } else {
                        if (oldPassController.text == newPassController.text) {
                          // ignore: use_build_context_synchronously
                          showErrorAlertDialog(context,
                              "New password must not be the same as previous password!");
                        } else if (oldPassController.text !=
                            newPassController.text) {
                          if (newPassController.text !=
                              confirmPassController.text) {
                            // ignore: use_build_context_synchronously
                            showErrorAlertDialog(context,
                                "New password and confirm password did not match!");
                          } else if (newPassController.text ==
                              confirmPassController.text) {
                            if (newPassController.text.length < 6 ||
                                confirmPassController.text.length < 6) {
                              // ignore: use_build_context_synchronously
                              showErrorAlertDialog(context,
                                  "Sorry! Password must be a minimum of 6 characters!");
                            } else {
                              if (isConnectedToInternet) {
                                // ignore: use_build_context_synchronously
                                Navigator.pop(context);

                                // ignore: use_build_context_synchronously
                                passwordUpdateDataController(
                                    context: context,
                                    salesmanId: userId,
                                    oldPasswordController: oldPassController,
                                    newPasswordController: newPassController,
                                    token: token);
                              } else {
                                // ignore: use_build_context_synchronously
                                noInternetDialog(context);
                              }
                            }
                          }
                        }
                      }
                    },
                    text: "Change Password")
              ],
            ),
          )));
}
