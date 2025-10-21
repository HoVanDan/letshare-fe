import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppCircleButton extends StatelessWidget {
  final SvgGenImage icon;
  final double size;
  final Color? iconColor;
  final Color? color;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onPressed;
  final BorderRadius? borderRadius;
  final bool isLoading;
  final double? elevation;
  final List<BoxShadow>? boxShadow;
  final OutlinedBorder? shape;

  const AppCircleButton(
    this.icon, {
    super.key,
    this.size = 24.0,
    this.iconColor,
    this.color,
    this.padding = const EdgeInsets.all(10.0),
    this.isLoading = false,
    this.elevation = 0.0,
    this.shape,
    this.boxShadow,
    this.onPressed,
  }) : borderRadius = null;

  const AppCircleButton.radius(
    this.icon, {
    super.key,
    this.size = 24.0,
    this.iconColor,
    this.color,
    this.padding = const EdgeInsets.all(10.0),
    this.isLoading = false,
    this.elevation = 0.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(16.0)),
    this.shape,
    this.boxShadow,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        shape:
            shape ??
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(size * 2),
            ),
        padding: EdgeInsets.zero,
        minimumSize: Size(0.0, 0.0),
        backgroundColor: Colors.transparent,
        elevation: elevation,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shadowColor: AppColor.splashColor,
        visualDensity: VisualDensity.compact,
        overlayColor: AppColor.splashColor,
      ),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          shape: borderRadius != null ? BoxShape.rectangle : BoxShape.circle,
          color:
              onPressed == null
                  ? Colors.transparent
                  : color,
          boxShadow: boxShadow,
          border: Border.all(color: AppColor.white.withValues(alpha: 0.1)),
        ),
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Visibility(
              visible: !isLoading,
              replacement: AppCircularProgress(color: iconColor),
              child: icon.svg(
                colorFilter:
                    iconColor != null
                        ? ColorFilter.mode(
                          iconColor ?? AppColor.primaryText,
                          BlendMode.srcIn,
                        )
                        : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
