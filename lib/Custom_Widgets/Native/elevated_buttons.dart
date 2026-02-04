import 'package:flutter/material.dart';

import 'app_modules.dart';

class ElevatedTextButton extends StatelessWidget {
  final double? height;
  final double? width;
  final String text;
  final Function() onTap;
  const ElevatedTextButton({
    Key? key,
    this.height,
    this.width,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: height,
        width: width,
        child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: appColor1,
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                // side: const BorderSide(width: 1, color: Colors.black),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            )));
  }
}

class ElevatedButtonWithIcon extends StatelessWidget {
  final double? height;
  final double? width;
  final IconData icon;
  final String text;
  final Function() onTap;
  const ElevatedButtonWithIcon(
      {Key? key,
      this.width,
      this.height,
      required this.text,
      required this.icon,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: height,
        width: width,
        child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                // side: const BorderSide(width: 1, color: Colors.black)
              ),
              backgroundColor: appColor1,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  text,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ],
            )));
  }
}

getElevatedButtonIcon(
    {required IconData icon,
    required String text,
    required Function() onPressed}) {
  return ElevatedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, color: Colors.blue),
    label: Text(text, style: const TextStyle(color: Colors.blue)),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      elevation: 4,
      side: const BorderSide(color: Colors.blue),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    ),
  );
}
