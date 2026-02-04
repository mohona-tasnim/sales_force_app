import 'package:flutter/material.dart';

Widget defaultSearchAnchor({required List itemLists}) {
  return SizedBox(
    height: 32,
    child: SearchAnchor.bar(
      barHintText: "Search here...",
      barElevation: MaterialStateProperty.all(2),
      barPadding: MaterialStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      ),
      barBackgroundColor: MaterialStateProperty.all(Colors.white),
      barShape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      barHintStyle: MaterialStateProperty.all(
        const TextStyle(
          fontSize: 14,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      barTextStyle: MaterialStateProperty.all(
        const TextStyle(
          fontSize: 14,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      suggestionsBuilder: (context, controller) {
        final String input = controller.text.toLowerCase();
        final suggestions = itemLists
            .where((product) => product.toLowerCase().contains(input))
            .toList();

        return suggestions.map((product) {
          return ListTile(
            title: Text(product),
            onTap: () {
              // Handle product selection here
            },
          );
        });
      },
    ),
  );
}
