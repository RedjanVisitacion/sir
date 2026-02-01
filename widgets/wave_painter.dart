import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Wave Painter for AppBar decoration
/// Creates smooth wave patterns using mathematical functions
class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.8);

    // Create a smooth wave pattern using sine function
    for (int i = 0; i < size.width.toInt(); i++) {
      path.lineTo(i.toDouble(), size.height * 0.8 + math.sin(i * 0.01) * 10);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Add a second, slightly offset wave for depth using cosine function
    final path2 = Path();
    path2.moveTo(0, size.height * 0.85);

    for (int i = 0; i < size.width.toInt(); i++) {
      path2.lineTo(i.toDouble(), size.height * 0.85 + math.cos(i * 0.02) * 5);
    }

    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(
        path2,
        Paint()
          ..color = Colors.white.withOpacity(0.07)
          ..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

