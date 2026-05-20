import 'dart:math' as math;
import 'package:flutter/material.dart';

class BeakerPainter extends CustomPainter {
  final double wavePhase;
  final double fillLevel;
  final Color liquidColor;
  final double steamOffset;

  BeakerPainter({
    required this.wavePhase,
    required this.fillLevel,
    required this.liquidColor,
    required this.steamOffset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = liquidColor
      ..style = PaintingStyle.fill;

    final double width = size.width;
    final double height = size.height;
    final double beakerWidth = width * 0.7;
    final double beakerHeight = height * 0.75;
    final double left = (width - beakerWidth) / 2;
    final double top = height - beakerHeight - 10;

    final path = Path();
    final double currentFluidHeight = top + beakerHeight * (1.0 - fillLevel);

    path.moveTo(left + 8, height - 15);
    path.lineTo(left + beakerWidth - 8, height - 15);
    path.lineTo(left + beakerWidth - 8, currentFluidHeight);

    for (double x = left + beakerWidth - 8; x >= left + 8; x -= 2) {
      final double relativeX = (x - (left + 8)) / (beakerWidth - 16);
      final double wave =
          math.sin(relativeX * 2 * math.pi * 1.2 + wavePhase) * 5;
      path.lineTo(x, currentFluidHeight + wave);
    }
    path.close();
    canvas.drawPath(path, paint);

    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;
    final highlightPath = Path();
    highlightPath.moveTo(left + 8, height - 15);
    highlightPath.lineTo(left + beakerWidth - 8, height - 15);
    highlightPath.lineTo(left + beakerWidth - 8, currentFluidHeight);
    for (double x = left + beakerWidth - 8; x >= left + 8; x -= 2) {
      final double relativeX = (x - (left + 8)) / (beakerWidth - 16);
      final double wave =
          math.sin(relativeX * 2 * math.pi * 1.2 + wavePhase) * 5;
      highlightPath.lineTo(x, currentFluidHeight + wave + 2);
    }
    highlightPath.close();
    canvas.drawPath(highlightPath, highlightPaint);

    final glassPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final beakerPath = Path();
    beakerPath.moveTo(left - 4, top);
    beakerPath.lineTo(left + 8, top);
    beakerPath.quadraticBezierTo(left + 8, height - 25, left + 8, height - 18);
    beakerPath.quadraticBezierTo(
      left + beakerWidth / 2,
      height - 8,
      left + beakerWidth - 8,
      height - 18,
    );
    beakerPath.quadraticBezierTo(
      left + beakerWidth - 8,
      height - 25,
      left + beakerWidth - 8,
      top,
    );
    beakerPath.lineTo(left + beakerWidth + 4, top);
    canvas.drawPath(beakerPath, glassPaint);

    final handlePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final handlePath = Path();
    handlePath.moveTo(left + beakerWidth - 8, top + beakerHeight * 0.25);
    handlePath.cubicTo(
      left + beakerWidth + 18,
      top + beakerHeight * 0.2,
      left + beakerWidth + 18,
      top + beakerHeight * 0.7,
      left + beakerWidth - 8,
      top + beakerHeight * 0.65,
    );
    canvas.drawPath(handlePath, handlePaint);

    final scalePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    for (int i = 1; i <= 4; i++) {
      final double y = height - 15 - (beakerHeight * 0.7) * (i / 4.0);
      canvas.drawLine(Offset(left + 16, y), Offset(left + 24, y), scalePaint);
    }

    if (fillLevel > 0.2) {
      final steamPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      for (int i = 0; i < 3; i++) {
        final double steamX =
            left + beakerWidth * 0.35 + (i * beakerWidth * 0.18);
        final steamPath = Path();
        steamPath.moveTo(steamX, top - 6);
        steamPath.quadraticBezierTo(
          steamX + math.sin(steamOffset * 2 * math.pi + i) * 5,
          top - 15 - (steamOffset * 10),
          steamX + math.cos(steamOffset * 2 * math.pi + i) * 3,
          top - 25 - (steamOffset * 15),
        );
        canvas.drawPath(steamPath, steamPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant BeakerPainter oldDelegate) {
    return oldDelegate.wavePhase != wavePhase ||
        oldDelegate.fillLevel != fillLevel ||
        oldDelegate.liquidColor != liquidColor ||
        oldDelegate.steamOffset != steamOffset;
  }
}
