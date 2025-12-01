import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class DottedLine extends StatelessWidget {
  final List<Color>? colors;
  final double lineThickness;
  final double dashGap;
  final double dashWidth;
  final double height;
  final Axis axis;
  final Color shadowColor;
  final double shadowBlurRadius;

  const DottedLine({
    super.key,
    this.colors,
    this.lineThickness = 2.0,
    this.dashGap = 12.0,
    this.height = 1.0,
    this.dashWidth = 6.0,
    this.axis = Axis.horizontal,
    this.shadowColor = Colors.transparent,
    this.shadowBlurRadius = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DottedLinePainter(
        colors: colors ?? [AppColor.border.withValues(alpha: 0.6)],
        lineThickness: lineThickness,
        dashGap: dashGap,
        dashWidth: dashWidth,
        axis: axis,
        shadowColor: shadowColor,
        shadowBlurRadius: shadowBlurRadius,
      ),
      size:
          axis == Axis.horizontal
              ? Size(double.infinity, height)
              : Size(1, height),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final List<Color> colors;
  final double lineThickness;
  final double dashGap;
  final double dashWidth;
  final Axis axis;
  final Color shadowColor;
  final double shadowBlurRadius;

  _DottedLinePainter({
    required this.colors,
    required this.lineThickness,
    required this.dashGap,
    required this.dashWidth,
    required this.axis,
    required this.shadowColor,
    required this.shadowBlurRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = lineThickness
          ..strokeCap = StrokeCap.round;

    final Paint shadowPaint =
        Paint()
          ..color = shadowColor
          ..strokeWidth = lineThickness
          ..strokeCap = StrokeCap.round
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadowBlurRadius);

    if (colors.length > 1) {
      paint.shader = LinearGradient(
        colors: colors,
        begin:
            axis == Axis.horizontal
                ? Alignment.centerLeft
                : Alignment.topCenter,
        end:
            axis == Axis.horizontal
                ? Alignment.centerRight
                : Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    } else {
      paint.color = colors.first;
    }

    double startPos = 0.0;
    bool isGap = false;

    while (startPos < (axis == Axis.horizontal ? size.width : size.height)) {
      if (!isGap) {
        final Offset startOffset =
            axis == Axis.horizontal
                ? Offset(startPos, size.height / 2)
                : Offset(size.width / 2, startPos);
        final Offset endOffset =
            axis == Axis.horizontal
                ? Offset(startPos + dashWidth, size.height / 2)
                : Offset(size.width / 2, startPos + dashWidth);

        canvas.drawLine(
          startOffset.translate(2, 2),
          endOffset.translate(2, 2),
          shadowPaint,
        );

        canvas.drawLine(startOffset, endOffset, paint);
      }
      startPos += isGap ? dashGap : dashWidth;
      isGap = !isGap;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
