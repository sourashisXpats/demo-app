import 'package:flutter/material.dart';

class RotatingBorderPainter extends CustomPainter {
  final double progress;
  final double borderRadius;
  final double strokeWidth;
  final double inset;
  final List<Color> colors;

  const RotatingBorderPainter({
    required this.progress,
    required this.borderRadius,
    required this.strokeWidth,
    required this.inset,
    required this.colors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final halfStroke = strokeWidth / 2;
    final rect = Rect.fromLTWH(
      inset + halfStroke,
      inset + halfStroke,
      size.width - 2 * (inset + halfStroke),
      size.height - 2 * (inset + halfStroke),
    );

    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    final sweepGradient = SweepGradient(
      center: Alignment.center,
      startAngle: 0,
      endAngle: 6.2832,
      transform: GradientRotation(progress * 6.2832),
      colors: colors,
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
    );
    final shaderRect = Offset.zero & size;

    // Soft glow pass
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = sweepGradient.createShader(shaderRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 3
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // Crisp stroke pass
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = sweepGradient.createShader(shaderRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(RotatingBorderPainter old) => old.progress != progress;
}
