import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashedBorderPainter extends CustomPainter {
  const DashedBorderPainter({
    this.color = const Color(0xFFFFB380),
    this.width = 4,
    this.dashWidth = 6,
    this.dashSpace = 4,
    this.radius = 32,
  });

  final Color color;
  final double width;
  final double dashWidth;
  final double dashSpace;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;

    final double currentDashWidth = dashWidth.w;
    final double currentDashSpace = dashSpace.w;
    final double currentRadius = radius.r;

    final RRect rrect = RRect.fromLTRBR(
      0,
      0,
      size.width,
      size.height,
      Radius.circular(currentRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashedPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        dashedPath.addPath(
          metric.extractPath(distance, distance + currentDashWidth),
          Offset.zero,
        );
        distance += currentDashWidth + currentDashSpace;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
