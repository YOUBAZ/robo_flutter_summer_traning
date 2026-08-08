import 'package:flutter/material.dart';

/// The hand drawn coffee bean mark used on the splash screen.
///
/// It is painted instead of shipped as an image so it stays crisp at any size
/// and can be recoloured from the outside.
class BeanLogo extends StatelessWidget {
  const BeanLogo({super.key, this.size = 180, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _BeanPainter(color)),
    );
  }
}

class _BeanPainter extends CustomPainter {
  const _BeanPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = w * 0.075;

    // Left swash: sweeps down the left side and tucks under the bean.
    final Path left = Path()
      ..moveTo(w * 0.62, h * 0.06)
      ..cubicTo(w * 0.14, h * 0.10, w * 0.02, h * 0.62, w * 0.34, h * 0.92);

    // Right loop: the tall closed curve that gives the mark its "N" feel.
    final Path right = Path()
      ..moveTo(w * 0.86, h * 0.04)
      ..cubicTo(w * 0.98, h * 0.42, w * 0.98, h * 0.80, w * 0.66, h * 0.94)
      ..cubicTo(w * 0.42, h * 1.04, w * 0.36, h * 0.72, w * 0.46, h * 0.40)
      ..cubicTo(w * 0.52, h * 0.20, w * 0.62, h * 0.10, w * 0.72, h * 0.08);

    canvas.drawPath(left, stroke);
    canvas.drawPath(right, stroke);
  }

  @override
  bool shouldRepaint(_BeanPainter oldDelegate) => oldDelegate.color != color;
}
