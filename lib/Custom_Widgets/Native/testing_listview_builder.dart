import 'package:flutter/material.dart';

// ListView.builder without using SingleChildScrollView Parent
getTestingListViewBuilderWithScrolling() {
  return Expanded(
    child: ListView.builder(
      padding: const EdgeInsets.all(8.0), // Padding for the whole ListView
      itemCount: 50,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Container(
          height: 100,
          alignment: Alignment.center, // Center text inside the container
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: index % 2 == 0 ? Colors.white70 : Colors.white,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            "List data $index", // ৳ $index
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        );
      },
    ),
  );
}

getTestingListViewBuilderInsideScrollViewWidget() {
  return ListView.builder(
    padding: const EdgeInsets.all(8.0),
    itemCount: 50,
    physics: const NeverScrollableScrollPhysics(), // Disable scrolling
    shrinkWrap: true,
    itemBuilder: (context, index) {
      return Container(
        height: 100,
        alignment: Alignment.center, // Center text inside the container
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: index % 2 == 0 ? Colors.white70 : Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          "List data $index",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      );
    },
  );
}
