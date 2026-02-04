import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'app_modules.dart';

Widget datePickerTextField(
    {required BuildContext context,
    GlobalKey<FormState>? dateKey,
    bool isActive = true,
    String? hintText,
    bool withIcon = false,
    IconData? icon,
    required TextEditingController dateController}) {
  return Form(
    key: dateKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: TextFormField(
      controller: dateController,
      readOnly: true,
      decoration: InputDecoration(
        enabled: isActive,
        labelText: 'Date',
        labelStyle: const TextStyle(
          color: Colors.grey,
        ),
        prefixIcon:
            withIcon ? const Icon(Icons.date_range, color: appColor1) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        /* floatingLabelBehavior: FloatingLabelBehavior.never,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ), */
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      onTap: () async {
        DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2101),
        );
        if (selectedDate != null) {
          dateController.text = DateFormat('dd-MM-yyyy').format(selectedDate);
        }
      },
    ),
  );
}


/* onTap: () async {
                  DateTime parsedDate =
                      DateFormat('dd-MM-yyyy').parse(dateController.text);
                  formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
                  print(formattedDate);
                 
                } */