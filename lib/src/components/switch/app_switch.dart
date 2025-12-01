import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppSwitch extends StatelessWidget {
  final double height;
  final double width;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const AppSwitch({
    super.key,
    this.height = 22.0,
    this.width = 38.0,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const animationDuration = Duration(milliseconds: 250);
    return GestureDetector(
      onTap: () {
        !value ? onChanged?.call(true) : onChanged?.call(false);
      },
      child: AnimatedContainer(
        width: width,
        height: height,
        duration: animationDuration,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            height / 2.0,
          ),
          color: value
              ? AppColor.primary100
              : AppColor.primary100.withValues(alpha: 0.5),
        ),
        child: AnimatedAlign(
          duration: animationDuration,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: height - 2.0,
            height: height - 2.0,
            margin: const EdgeInsets.all(1.0),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.white,
            ),
          ),
        ),
      ),
    );
  }
}
