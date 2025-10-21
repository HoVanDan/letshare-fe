import 'package:letshare/src/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final bool circle;
  final BoxDecoration? decoration;
  final ValueChanged<bool> onChanged;

  const AppCheckbox({
    super.key,
    required this.value,
    this.circle = false,
    this.decoration,
    required this.onChanged,
  });

  const AppCheckbox.circle({
    super.key,
    this.circle = true,
    required this.value,
    this.decoration,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged.call(!value),
      child: Container(
        width: 24.0,
        height: 24.0,
        decoration:
            decoration ??
            BoxDecoration(
              shape: circle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: circle ? null : BorderRadius.circular(4.0),
              gradient: LinearGradient(
                colors: [
                  value ? AppColor.primary100 : Colors.transparent,
                  value ? AppColor.primary100 : Colors.transparent,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.0, 1.0],
              ),
              border: Border.all(
                color: value ? AppColor.primary100 : AppColor.hC9CACE,
                width: 1.0,
              ),
            ),
        child: Center(
          child: AppAsset.icons.icCheck1.svg(
            colorFilter: ColorFilter.mode(
              value ? AppColor.white : Colors.transparent,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
