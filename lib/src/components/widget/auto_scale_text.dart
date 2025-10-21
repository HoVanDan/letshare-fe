import 'package:flutter/material.dart';

class AutoScaleText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final double maxWidth;
  final double maxFontSize;
  final double minFontSize;
  final int maxLines;

  const AutoScaleText({
    required this.text,
    required this.style,
    required this.maxWidth,
    this.maxFontSize = 24,
    this.minFontSize = 8,
    this.maxLines = 2,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double fontSize = maxFontSize;
        final tp = TextPainter(
          text: TextSpan(text: text, style: style.copyWith(fontSize: fontSize)),
          maxLines: maxLines,
          textDirection: TextDirection.ltr,
        );

        while (fontSize > minFontSize) {
          tp.text = TextSpan(
            text: text,
            style: style.copyWith(fontSize: fontSize),
          );
          tp.layout(maxWidth: constraints.maxWidth);
          if (!tp.didExceedMaxLines) break;
          fontSize -= 0.5;
        }

        return Text(
          text,
          style: style.copyWith(fontSize: fontSize),
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
        );
      },
    );
  }
}
