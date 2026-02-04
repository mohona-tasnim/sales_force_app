import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_force/Custom_Widgets/GetX_Widgets/get_storage.dart';
import 'package:sales_force/User_Profile_Page/Main_Screen/user_profile_screen.dart';

import '../../About_Us/about_us.dart';
import '../../Custom_Widgets/GetX_Widgets/no_internet_alert.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/check_internet_connection.dart';
import '../../Custom_Widgets/Native/country_lists.dart';
import '../../Custom_Widgets/Native/elevated_buttons.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Custom_Widgets/Native/show_snackbar.dart';
import '../../Custom_Widgets/Native/text_form_fields.dart';
import '../Components/password_update_data_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int? countryIndexNumber;
  bool notificationsEnabled = false, appNotificationEnabled = false;

  TextEditingController oldPassController = TextEditingController();
  TextEditingController newPassController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  TextEditingController countryNameController = TextEditingController();
  List<Map<String, dynamic>> searchResults = [];

  final GlobalKey<FormState> oldPassKey = GlobalKey<FormState>();
  final GlobalKey<FormState> newPassKey = GlobalKey<FormState>();
  final GlobalKey<FormState> confirmPassKey = GlobalKey<FormState>();

  bool passwordUpdateValidation() {
    if (oldPassKey.currentState!.validate() &&
        newPassKey.currentState!.validate() &&
        confirmPassKey.currentState!.validate()) {
      return true;
    }
    return false;
  }

  @override
  void initState() {
    countryIndexNumber = getStorageData.read('countryIndexNumber') ?? 13;
    super.initState();
  }

  @override
  void dispose() {
    countryNameController.clear();
    searchResults.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            const SizedBox(height: 20),

            // Account Section
            buildSectionTitle('Account'),
            buildListTile('Edit profile', () {
              Get.to(const UserProfileScreen());
            }),
            buildListTile('Change password', () => changePasswordField()),
            buildListTile('About', () {
              Get.to(const AboutUsScreen());
            }),

            /* const SizedBox(height: 20),

            // Notifications Section
            buildSectionTitle('Notifications'),
            buildSwitchTile('Notifications', notificationsEnabled,
                (bool value) {
              setState(() {
                notificationsEnabled = value;
              });
            }),
            buildSwitchTile('App notification', appNotificationEnabled,
                (bool value) {
              setState(() {
                appNotificationEnabled = value;
              });
            }), */

            const SizedBox(height: 20),

            // More Section
            buildSectionTitle('More'),
            buildListTile('Language', () {}),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: ClipRRect(
                  borderRadius: BorderRadius.circular(3.0),
                  child: Image.asset(
                      countryIndexNumber == null
                          ? "assets/flags250px/${countryLists[13]['img']}"
                          : "assets/flags250px/${countryLists[countryIndexNumber!]['img']}",
                      height: 25,
                      width: 40,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      "assets/images/empty_image.jpg",
                      height: 25,
                      width: 40,
                      fit: BoxFit.fill,
                    );
                  })),
              title: Text(
                  '${countryLists[countryIndexNumber!]['country_name']}',
                  style: const TextStyle(fontSize: 16)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                changeCountryField();
              },
            ),

            // Logout Button
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Get.to(const LoginScreen());
                },
                icon: const Icon(Icons.logout, color: Colors.blue),
                label:
                    const Text('Logout', style: TextStyle(color: Colors.blue)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  side: const BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20)
          ],
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildListTile(String title, Function() onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }

  changePasswordField() {
    return showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        builder: ((builder) => Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 30),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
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

                        if (passwordUpdateValidation()) {
                          if (oldPassController.text.isEmpty ||
                              newPassController.text.isEmpty ||
                              confirmPassController.text.isEmpty) {
                            // ignore: use_build_context_synchronously
                            showCustomizedSnackBar(context,
                                "Please, Fill all the required field!", isError: true);
                          } else {
                            if (oldPassController.text ==
                                newPassController.text) {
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
                                        salesmanId: savedUserId,
                                        oldPasswordController:
                                            oldPassController,
                                        newPasswordController:
                                            newPassController,
                                        token: savedToken);
                                  } else {
                                    // ignore: use_build_context_synchronously
                                    noInternetDialog(context);
                                  }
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

  changeCountryField() {
    return showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        isScrollControlled: true,
        builder: ((context) {
          return FractionallySizedBox(
            heightFactor: 0.8,
            child: StatefulBuilder(
              builder: (context, updateModalState) => Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 10),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 8,
                        width: 50,
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.0),
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: TextField(
                        controller: countryNameController,
                        onChanged: (value) {
                          setState(() {
                            searchResults = countryLists
                                .where((lang) => lang['country_name']!
                                    .toLowerCase()
                                    .contains(value.toLowerCase()))
                                .toList();
                          });
                          updateModalState(() {});
                        },
                        decoration: InputDecoration(
                          hintText: "Find a Country...",
                          suffixIcon: const Icon(Icons.search),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: const BorderSide(color: Colors.grey),
                          ),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: searchResults.isEmpty
                            ? countryLists.length
                            : searchResults.length,
                        itemBuilder: (context, index) {
                          final country = searchResults.isEmpty
                              ? countryLists[index]
                              : searchResults[index];
                          return ListTile(
                            // contentPadding: EdgeInsets.zero,
                            leading: ClipRRect(
                                borderRadius: BorderRadius.circular(3.0),
                                child: Image.asset(
                                    "assets/flags250px/${country['img']}",
                                    height: 25,
                                    width: 40,
                                    fit: BoxFit.fill,
                                    errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/images/empty_image.jpg",
                                    height: 25,
                                    width: 40,
                                    fit: BoxFit.fill,
                                  );
                                })),
                            title: Text(
                              country['country_name']!,
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                            trailing: countryIndexNumber ==
                                    int.parse(country['id'].toString())
                                ? const Icon(Icons.check_circle_rounded,
                                    color: Colors.blue)
                                : const Icon(Icons.check_circle_outline),
                            onTap: () {
                              updateModalState(() {
                                setState(() {
                                  countryIndexNumber =
                                      int.parse(country['id'].toString());
                                });
                                getStorageData.write(
                                    "countryIndexNumber", countryIndexNumber);
                              });
                              debugPrint(
                                  "countryIndexNumber: $countryIndexNumber, Country: ${country['country_name']}");
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }));
  }
}
