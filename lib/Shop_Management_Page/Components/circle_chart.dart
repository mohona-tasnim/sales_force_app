import 'dart:math';

import 'package:flutter/material.dart';

class CircleChartPainter extends CustomPainter {
  final double progress;

  CircleChartPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    double centerX = size.width / 2;
    double centerY = size.height / 2;
    double radius = min(centerX, centerY);

    // Draw background circle (grey)
    Paint backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;
    canvas.drawCircle(Offset(centerX, centerY), radius, backgroundPaint);

    // Create gradient
    const gradient = SweepGradient(
      startAngle: -pi / 2, // Start angle at top center
      endAngle: 3 * pi / 2, // Full circle
      colors: [Colors.teal, Colors.green, Colors.blue],
      stops: [0.0, 0.5, 1.0],
    );

    // Draw progress circle with gradient
    Paint progressPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: Offset(centerX, centerY), radius: radius),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    double sweepAngle = 2 * pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(centerX, centerY), radius: radius),
      -pi / 2, // Start angle at top center
      sweepAngle, // Sweep angle based on progress
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Repaint whenever the progress changes
  }
}
