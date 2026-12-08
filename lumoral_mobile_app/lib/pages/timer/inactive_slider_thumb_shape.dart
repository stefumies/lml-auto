import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

class InactiveSliderThumbShape extends SliderComponentShape {
  final double thumbRadius;
  final double thumbHeight;
  final double min;
  final double max;

  const InactiveSliderThumbShape({
    required this.thumbRadius,
    required this.thumbHeight,
    required this.min,
    required this.max,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(thumbRadius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    Animation<double>? activationAnimation,
    Animation<double>? enableAnimation,
    bool? isDiscrete,
    TextPainter? labelPainter,
    RenderBox? parentBox,
    SliderThemeData? sliderTheme,
    TextDirection? textDirection,
    double? value,
    double? textScaleFactor,
    Size? sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;

    // Draw shadow
    canvas.drawShadow(
      Path()
        ..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: center,
              width: thumbHeight * 1,
              height: thumbHeight * 0.6,
            ),
            Radius.circular(thumbRadius * 0.4),
          ),
        ),
      Colors.black.withValues(alpha: 0.4),
      5.0, // shadow elevation
      false,
    );

    final rRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: thumbHeight, height: thumbHeight * .6),
      Radius.circular(thumbRadius * .4),
    );

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    TextSpan span = TextSpan(
        style: TextStyle(fontSize: thumbHeight * .3, fontWeight: FontWeight.w600, color: AppColors.gray3, height: 1),
        text: getValue(value ?? 0.0));
    TextPainter tp = TextPainter(text: span, textAlign: TextAlign.left, textDirection: TextDirection.ltr);
    tp.layout();
    Offset textCenter = Offset(center.dx - (tp.width / 2), center.dy - (tp.height / 2));

    canvas.drawRRect(rRect, paint);

    // Draw the border around the thumb
    final borderPaint = Paint()
      ..color = AppColors.gray3
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    canvas.drawRRect(rRect, borderPaint);
    tp.paint(canvas, textCenter);
  }

  String getValue(double value) {
    return (min + (max - min) * value).round().toString();
  }
}
