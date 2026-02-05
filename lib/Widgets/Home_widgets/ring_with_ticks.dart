import 'dart:math';
import 'package:flutter/material.dart';

class RingWithTicksPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final screenWidth = MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;
    final bool isTablet = screenWidth > 600;

    // Responsive radius
    final radius = size.width / 2 - (isTablet ? 78 : 48);

    final center = Offset(size.width / 2, size.height / 2);

    // Background Circle
    final bgPaint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Pink Arc
    final pinkPaint = Paint()
      ..color = Colors.pink
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final pinkStartAngle = -pi / 2;
    final pinkSweepAngle = pi / 3;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pinkStartAngle,
      pinkSweepAngle,
      false,
      pinkPaint,
    );

    // Yellow Arc
    final yellowPaint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 15
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi / 3,
      pi / 4,
      false,
      yellowPaint,
    );

    // Tick Marks
    final tickPaint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final totalDivisions = 30;
    final outerRadius = radius - 2;
    final innerRadius = radius - 10;

    for (int i = 0; i < totalDivisions; i++) {
      final angle = (i / totalDivisions) * 2 * pi;
      final startX = center.dx + innerRadius * cos(angle);
      final startY = center.dy + innerRadius * sin(angle);
      final endX = center.dx + outerRadius * cos(angle);
      final endY = center.dy + outerRadius * sin(angle);
      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), tickPaint);
    }

    // Pointer Circle
    final pointerAngle = pinkStartAngle + pinkSweepAngle;
    final pointerX = center.dx + radius * cos(pointerAngle);
    final pointerY = center.dy + radius * sin(pointerAngle);

    final pointerPaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(pointerX, pointerY), 9, pointerPaint);

    final borderPaint = Paint()
      ..color = Colors.pink
      ..style = PaintingStyle.stroke
      ..strokeWidth =isTablet?4: 3;
    canvas.drawCircle(Offset(pointerX, pointerY), 9, borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}



























// import 'dart:math';
// import 'package:flutter/material.dart';
//
// class RingWithTicksPainter extends CustomPainter {
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = Offset(size.width / 2, size.height / 2);
//     final radius = size.width / 2 - 48;//78
//
//     final bgPaint = Paint()
//       ..color = Colors.grey.shade300
//       ..strokeWidth = 15
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;
//
//     canvas.drawCircle(center, radius, bgPaint);
//
//     final pinkPaint = Paint()
//       ..color = Colors.pink
//       ..strokeWidth = 15
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;
//
//     final pinkStartAngle = -pi / 2;
//     final pinkSweepAngle = pi / 3;
//     canvas.drawArc(Rect.fromCircle(center: center, radius: radius), pinkStartAngle, pinkSweepAngle, false, pinkPaint);
//
//     final yellowPaint = Paint()
//       ..color = Colors.orange
//       ..strokeWidth = 15
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;
//
//     canvas.drawArc(Rect.fromCircle(center: center, radius: radius), pi / 3, pi / 4, false, yellowPaint);
//
//     final tickPaint = Paint()
//       ..color = Colors.grey.shade400
//       ..strokeWidth = 2
//       ..strokeCap = StrokeCap.round;
//
//     final totalDivisions = 30;
//     final outerRadius = radius - 2;
//     final innerRadius = radius - 10;
//
//     for (int i = 0; i < totalDivisions; i++) {
//       double angle = (i / totalDivisions) * 2 * pi;
//       final startX = center.dx + innerRadius * cos(angle);
//       final startY = center.dy + innerRadius * sin(angle);
//       final endX = center.dx + outerRadius * cos(angle);
//       final endY = center.dy + outerRadius * sin(angle);
//       canvas.drawLine(Offset(startX, startY), Offset(endX, endY), tickPaint);
//     }
//
//     final pointerAngle = pinkStartAngle + pinkSweepAngle;
//     final pointerX = center.dx + radius * cos(pointerAngle);
//     final pointerY = center.dy + radius * sin(pointerAngle);
//
//     final pointerPaint = Paint()..color = Colors.white;
//     canvas.drawCircle(Offset(pointerX, pointerY), 9, pointerPaint);
//
//     final borderPaint = Paint()
//       ..color = Colors.pink
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3;
//     canvas.drawCircle(Offset(pointerX, pointerY), 9, borderPaint);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }
