import 'package:flutter/material.dart';
import 'package:planit/core/utils/colors.dart';

class CirclesPainter1 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final yellowPaint = Paint()
      ..color = AppColors.primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final greyPaint = Paint()
      ..color = AppColors.greyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // دائرة صفراء — تحت يمين
    canvas.drawCircle(
      Offset(size.width * 1, size.height * 0.9),
      130,
      yellowPaint,
    );

    // دائرة رمادية — تحت شمال شوية
    canvas.drawCircle(
      Offset(size.width * 0.7, size.height * 0.999999999999999999999),
      110,
      greyPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
