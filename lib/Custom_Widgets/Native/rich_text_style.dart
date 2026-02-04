import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

informationRichText(String title, String data, {double fontSize = 14}) {
  return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
          text: title,
          style: TextStyle(
              fontSize: fontSize,
              color: Colors.black,
              fontWeight: FontWeight.bold),
          children: [
            TextSpan(
              text: data,
              style: TextStyle(
                  overflow: TextOverflow.ellipsis,
                  fontSize: fontSize,
                  color: Colors.black,
                  fontWeight: FontWeight.w400),
            )
          ]));
}

informationGestureTextStyle(
    {required String dataTitle,
    required String data,
    required Function()? onTap}) {
  return RichText(
    textAlign: TextAlign.start,
    text: TextSpan(
        text: dataTitle,
        style: const TextStyle(
            fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
        children: [
          TextSpan(
            text: data,
            style: const TextStyle(
                fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w700),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          )
        ]),
  );
}
