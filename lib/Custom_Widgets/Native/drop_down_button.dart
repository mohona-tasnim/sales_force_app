import 'package:flutter/material.dart';

import 'app_modules.dart';

class DropDownItemModel {
  String? id;
  String? title;

  DropDownItemModel({this.id, this.title});

  DropDownItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    return data;
  }
}

class DropDownButtonWidget extends StatelessWidget {
  final String hintText;
  final String? dropDownValue;
  final List<DropDownItemModel> dropDownListItems;
  final Function(Object?) onChanged;

  const DropDownButtonWidget(
      {super.key,
      required this.hintText,
      required this.dropDownValue,
      required this.dropDownListItems,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1, color: Colors.black),
      ),
      child: DropdownButton<String>(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
        underline: const SizedBox.shrink(),
        focusColor: Colors.black,
        hint: Text(
          hintText,
          style: const TextStyle(fontSize: 14),
        ),
        // icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        isExpanded: true,
        value: dropDownListItems.any((item) => item.id == dropDownValue)
            ? dropDownValue
            : null,
        onChanged: onChanged,
        items: dropDownListItems.map((item) {
          return DropdownMenuItem<String>(
            value: item.id,
            onTap: () {
              // dropDownValue = dropDownListItems.contains(dropDownValue);
            },
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline,
                    color: Colors.blueAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.title!,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

Widget dropdownButtonTextFormField(
    {GlobalKey<FormState>? formKey,
    bool isActive = true,
    bool withIcon = true,
    IconData? icon,
    String? hintText,
    required String labelText,
    required String dropDownValue,
    required List dropDownListItems,
    required Function(Object?) onChanged}) {
  return Form(
    key: formKey,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    child: DropdownButtonFormField(
      style: const TextStyle(fontSize: 14, color: Colors.black),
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: appColor1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: appColor1,
          ),
        ),
        filled: true,
        fillColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      value: dropDownListItems.contains(dropDownValue) ? dropDownValue : null,
      items: dropDownListItems.map((value) {
        return DropdownMenuItem(
          value: value,
          child: Text("$value", style: const TextStyle(fontSize: 14)),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return "This field should not be empty!";
        } else {
          return null;
        }
      },
    ),
  );
}

List<String> itemUnitLists = [
  "Pcs",
  "Kgs",
  "Liter",
  "Dozen",
  "Grams",
  "Bales",
  "Barrel",
  "Boxes",
  "Container",
  "Containers",
  "Cartons",
  "Cones",
  "Gallons",
  "Gross",
  "Lbs",
  "Meters",
  "MT",
  "Packs",
  "Pairs",
  "Pallets",
  "Pounds",
  "Rolls",
  "Sets",
  "Sheets",
  "Spools",
  "Square Feet",
  "Square Meter",
  "Tons",
  "Yeards"
];
