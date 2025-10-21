import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ChartLegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final double radius;

  const ChartLegendItem({
    super.key,
    required this.color,
    required this.label,
    this.radius = 4.5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: color,
        ),
        8.sizedWidth,
        Expanded(
          child: Text(
            label,
            style: context.appStyle.display14Regular.copyWith(
              color: AppColor.secondaryText,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}