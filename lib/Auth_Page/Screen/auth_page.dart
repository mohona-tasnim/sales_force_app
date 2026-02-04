import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../Custom_Widgets/GetX_Widgets/get_storage.dart';
import '../../Custom_Widgets/Native/api_url_links.dart';
import '../../Custom_Widgets/Native/app_closing_alert.dart';
import '../../Custom_Widgets/Native/app_modules.dart';
import '../../Custom_Widgets/Native/error_alart_dialog.dart';
import '../../Login_Page/Main_Screen/login_screen.dart';
import '../../Registration_Page/Main_Screen/registration_screen_old.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  TextEditingController serverController = TextEditingController();
  final GlobalKey<FormState> serverKey = GlobalKey<FormState>();

  bool isLogin = true;

  final Duration animationDuration = const Duration(milliseconds: 400);

  void toggleAuthMode() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  @override
  void initState() {
    serverController.text = getStorageData.read('serverUrl') ?? "";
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
            children: [
              const SizedBox(height: 80),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 24),
                  Image.asset(
                    'assets/images/logo.png',
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: const Text(
                            "Server Configuration",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                          content: Form(
                            key: serverKey,
                            child: TextFormField(
                              controller: serverController,
                              decoration: InputDecoration(
                                labelText: "Server URL",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                contentPadding: const EdgeInsets.all(12),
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
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if (serverController.text.isEmpty) {
                                  showErrorDialog(context,
                                      "Please Enter Server URL First!");
                                } else {
                                  setState(() {
                                    savedServerLink = serverController.text;
                                    getStorageData.write(
                                        'serverUrl', serverController.text);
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
                    icon: const Icon(Icons.settings_rounded,
                        color: Color.fromARGB(255, 120, 105, 188), size: 30),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    /* image: const DecorationImage(
                      image: AssetImage('assets/images/background4.png'),
                      fit: BoxFit.fill,
                    ), */
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white,
                        appColor1.withOpacity(0.5),
                      ],
                    ),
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
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () => setState(() => isLogin = true),
                              child: Text(
                                "LOGIN",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: isLogin
                                      ? FontWeight.bold
                                      : FontWeight.w400,
                                  color: isLogin ? Colors.black : Colors.grey,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text("|",
                                style: TextStyle(color: Colors.grey.shade600)),
                            const SizedBox(width: 8),
                            TextButton(
                              onPressed: () => setState(() => isLogin = false),
                              child: Text(
                                "SIGNUP",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: isLogin
                                      ? FontWeight.w400
                                      : FontWeight.bold,
                                  color: isLogin ? Colors.grey : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: animationDuration,
                            transitionBuilder:
                                (Widget child, Animation<double> animation) {
                              final inFromRight = Tween<Offset>(
                                begin: Offset(isLogin ? 1 : -1, 0),
                                end: Offset.zero,
                              ).animate(animation);

                              return SlideTransition(
                                  position: inFromRight, child: child);
                            },
                            child: isLogin
                                ? const LoginForm(key: ValueKey('login'))
                                : const SignupForm(key: ValueKey('signup')),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
