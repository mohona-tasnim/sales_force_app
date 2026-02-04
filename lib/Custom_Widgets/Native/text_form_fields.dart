import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_modules.dart';
import 'email_validation.dart';

Widget textInputField(
    {GlobalKey<FormState>? formKey,
    bool isActive = true,
    int? maxLines,
    String? hintText,
    bool withIcon = false,
    IconData? icon,
    required TextEditingController textController,
    required String labelText}) {
  return Form(
    key: formKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: TextFormField(
      controller: textController,
      style: const TextStyle(fontSize: 14),
      maxLines: maxLines,
      decoration: InputDecoration(
        enabled: isActive,
        hintText: hintText,
        hintStyle: const TextStyle(fontSize: 14),
        labelText: labelText,
        labelStyle: const TextStyle(fontSize: 14),
        prefixIcon: withIcon ? Icon(icon, color: appColor1) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        /* isDense: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: appColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: appColor1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Colors.amber,
            ),
          ), */
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return "This field should not be empty!";
        } else {
          return null;
        }
      },
    ),
  );
}

Widget numberInputField(
    {GlobalKey<FormState>? numberKey,
    bool isActive = true,
    String? hintText,
    bool withIcon = false,
    IconData? icon,
    required TextEditingController textController,
    required String labelText,
    Function()? onTapped,
    Function(String)? onChanged}) {
  return Form(
    key: numberKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: TextFormField(
      controller: textController,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        enabled: isActive,
        hintText: hintText, // "0 1 * * * 8 9"
        hintStyle: const TextStyle(fontSize: 14),
        labelText: labelText,
        labelStyle: const TextStyle(fontSize: 14),
        prefixIcon: withIcon ? Icon(icon, color: appColor1) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onTap: onTapped,
      onChanged: onChanged,
      validator: (value) {
        if (value!.isEmpty) {
          return "This field should not be empty!";
        } else {
          return null;
        }
      },
    ),
  );
}

Widget emailInputTextField(
    {GlobalKey<FormState>? emailKey,
    bool withIcon = false,
    required TextEditingController emailController}) {
  return Form(
    key: emailKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: TextFormField(
      controller: emailController,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: "example-email@gmail.com",
        hintStyle: const TextStyle(fontSize: 14),
        labelText: "Email Address",
        labelStyle: const TextStyle(fontSize: 14),
        prefixIcon: withIcon ? const Icon(Icons.email, color: appColor1) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      keyboardType: TextInputType.emailAddress,
      validator: emailValidatorFunction,
    ),
  );
}

Widget passwordInputField(
    {GlobalKey<FormState>? passKey,
    bool withIcon = false,
    required TextEditingController passController,
    required bool isHiddenPassword,
    required Function() onIconTapped}) {
  return Form(
    key: passKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: TextFormField(
      obscureText: isHiddenPassword,
      style: const TextStyle(fontSize: 14),
      controller: passController,
      decoration: InputDecoration(
        hintText: "*My-Password@1234",
        hintStyle: const TextStyle(fontSize: 14),
        labelText: 'Password',
        labelStyle: const TextStyle(fontSize: 14),
        prefixIcon: withIcon ? const Icon(Icons.lock, color: appColor1) : null,
        suffixIcon: InkWell(
          onTap: onIconTapped,
          child: const Icon(
            Icons.visibility,
            color: Colors.grey,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        /* enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: appColor1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: appColor1,
            ),
          ), */
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return "Password should not be empty!";
        } else {
          return null;
        }
      },
    ),
  );
}

/* 
enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.0),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5.0),
          borderSide: const BorderSide(
            color: Colors.black,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: const BorderSide(color: Colors.black, width: 3)), */