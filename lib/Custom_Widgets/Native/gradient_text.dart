import 'package:flutter/material.dart';

gradientText({required String text, double fontSize = 14}) {
  return ShaderMask(
    shaderCallback: (bounds) => const LinearGradient(
      colors: [
        Color.fromARGB(255, 230, 40, 26),
        Color.fromARGB(255, 240, 151, 19),
        Color.fromARGB(255, 51, 211, 36)
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
    child: Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}


/* Text(
                        "LOGIN HERE",
                        style: TextStyle(
                          // color: Colors.black,
                          fontFamily: 'Poppins',
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          foreground: Paint()
                            ..shader = const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 230, 40, 26),
                                Color.fromARGB(255, 240, 151, 19),
                                Color.fromARGB(255, 51, 211, 36)
                              ],
                              // stops: [0.2, 0.50, 0.75, 1.0],
                            ).createShader(
                                const Rect.fromLTWH(0.0, 0.0, 250.0, 20.0)),
                        ),
                      ), */