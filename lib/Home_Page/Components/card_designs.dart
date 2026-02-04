import 'package:flutter/material.dart';

Widget buildInfoCard(
    String title, String value, IconData icon, Function() onTap) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        /*  elevation: 4,
          color: Colors.teal[100],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)), */
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white.withOpacity(0.3),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade300,
                      fontWeight: FontWeight.w500,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    style: const TextStyle(
                        color: Colors.white,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildTabButton(String title, Function()? onTap) {
  return Padding(
    padding: const EdgeInsets.only(right: 8),
    child: TextButton(
      style: TextButton.styleFrom(
        // padding: const EdgeInsets.only(left: 4, right: 4),
        backgroundColor: Colors.white.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: onTap,
      child: Text(
        title,
        style: TextStyle(
          color: Colors.grey
              .shade300, // isSelected ? Colors.teal : Colors.grey.shade300,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget buildChartCard({
  required String title,
  required String amount,
  required String subtitle,
  bool isBarChart = false,
}) {
  return Container(
    decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        )),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          if (amount.isNotEmpty)
            Text(
              amount,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
          Text(
            subtitle,
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 20),
          Container(
            height: 100,
            color: Colors.grey[200],
            child: Center(
              child: Text(isBarChart ? 'Bar Chart' : 'Line Chart'),
            ),
          ),
        ],
      ),
    ),
  );
}
