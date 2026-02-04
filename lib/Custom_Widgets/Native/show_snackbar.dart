import 'package:flutter/material.dart';

void showCustomizedSnackBar(BuildContext context, String message, {bool isError = false}) {
  final Color backgroundColor = isError ? Colors.redAccent.shade100 : Colors.greenAccent.shade100;
  final Color textColor = isError ? Colors.red.shade900 : Colors.green.shade900;
  final IconData icon = isError ? Icons.error_outline : Icons.check_circle_outline;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      elevation: 6,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      duration: const Duration(seconds: 3),
      dismissDirection: DismissDirection.horizontal,
      content: Row(
        children: [
          Icon(icon, color: textColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      showCloseIcon: true,
      closeIconColor: textColor,
    ),
  );
}
