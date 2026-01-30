
import 'package:flutter/material.dart';

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashHeight;
  final double dashGap;

  DashedLinePainter({
    this.color = const Color(0xFFBBBEC4), // Figma: #BBBEC4
    this.strokeWidth = 2,                 // Figma: 2px
    this.dashHeight = 4,                  // Figma: Dashes 4
    this.dashGap = 4,                    // Figma: Dashes 4
  });

  @override
  void paint(Canvas canvas, Size size) {
    double startY = 0;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth;

    while (startY < size.height) {
      canvas.drawRect(
        Rect.fromLTWH((size.width - strokeWidth) / 2, startY, strokeWidth, dashHeight),
        paint,
      );
      startY += dashHeight + dashGap;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class DashedLine extends StatelessWidget {
  final double height;
  final double width;

  final Color color;

  const DashedLine({
    super.key,
    this.height = 55,
    this.width=2,
    this.color = const Color(0xFFBBBEC4),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: DashedLinePainter(color: color),
    );
  }
}