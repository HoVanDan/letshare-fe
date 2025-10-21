import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppCircularProgress extends StatelessWidget {
  final Color? color;
  final double size;
  final AlignmentGeometry alignment;

  const AppCircularProgress({
    super.key,
    this.color,
    this.size = 24.0,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final baseColor = color ?? AppColor.black;

    return Align(
      alignment: alignment,
      child: LoadingAnimationWidget.discreteCircle(
        size: size,
        color: baseColor,
        secondRingColor: baseColor.withValues(alpha: 0.5),
        thirdRingColor: baseColor.withValues(alpha: 0.25),
      ),
    );
  }
}
