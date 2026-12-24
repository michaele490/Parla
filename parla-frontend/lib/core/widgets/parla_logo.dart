import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// The Parla speech-bubble logo, drawn in code so it stays crisp at any size.
/// Geometry is taken from the SVG in the Stitch splash design (128 x 120 viewBox).
class ParlaLogo extends StatelessWidget {
  const ParlaLogo({
    super.key,
    this.width = 128,
    this.bubbleColor = AppColors.surface,
    this.barColor = AppColors.primary,
  });

  final double width;
  final Color bubbleColor;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Parla logo',
      image: true,
      child: CustomPaint(
        size: Size(width, width * 120 / 128),
        painter: _ParlaLogoPainter(bubbleColor: bubbleColor, barColor: barColor),
      ),
    );
  }
}

class _ParlaLogoPainter extends CustomPainter {
  _ParlaLogoPainter({required this.bubbleColor, required this.barColor});

  final Color bubbleColor;
  final Color barColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 128, size.height / 120);

    final bubble = Path()
      ..moveTo(64, 8)
      ..cubicTo(34.1766, 8, 10, 30.8335, 10, 59)
      ..cubicTo(10, 70.4177, 13.9708, 80.9588, 20.6845, 89.4543)
      ..lineTo(13.1055, 106.794)
      ..cubicTo(11.9844, 109.359, 14.3756, 112.062, 17.0715, 111.277)
      ..lineTo(36.5579, 105.604)
      ..cubicTo(44.7634, 108.455, 54.1389, 110, 64, 110)
      ..cubicTo(93.8234, 110, 118, 87.1665, 118, 59)
      ..cubicTo(118, 30.8335, 93.8234, 8, 64, 8)
      ..close();

    canvas.drawShadow(bubble, const Color(0x40000000), 3, false);
    canvas.drawPath(bubble, Paint()..color = bubbleColor);

    // Italian flag accent along the bottom edge of the bubble.
    canvas.save();
    canvas.clipPath(bubble);
    canvas.drawRect(
      const Rect.fromLTWH(49, 102, 10, 10),
      Paint()..color = AppColors.success,
    );
    canvas.drawRect(
      const Rect.fromLTWH(59, 102, 10, 10),
      Paint()..color = AppColors.surface,
    );
    canvas.drawRect(
      const Rect.fromLTWH(69, 102, 10, 10),
      Paint()..color = AppColors.error,
    );
    canvas.restore();

    // Soundwave bars.
    final barPaint = Paint()..color = barColor;
    const bars = <Rect>[
      Rect.fromLTWH(30, 48, 8, 22),
      Rect.fromLTWH(45, 38, 8, 42),
      Rect.fromLTWH(60, 28, 8, 62),
      Rect.fromLTWH(75, 38, 8, 42),
      Rect.fromLTWH(90, 48, 8, 22),
    ];
    for (final bar in bars) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(bar, const Radius.circular(4)),
        barPaint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ParlaLogoPainter oldDelegate) =>
      oldDelegate.bubbleColor != bubbleColor || oldDelegate.barColor != barColor;
}
