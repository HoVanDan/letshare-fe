import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/extension.dart';

class AppMonoButton extends StatelessWidget {
  final double height;
  final String? text;
  final Widget? child;
  final List<Color> colors;
  final EdgeInsetsGeometry padding;
  final Color fontColor;
  final BorderRadiusGeometry borderRadius;
  final bool isLoading;
  final TextStyle? style;
  final List<BoxShadow>? boxShadow;
  final Color? iconColor;
  final void Function()? onPressed;

  const AppMonoButton({
    super.key,
    this.height = 44.0,
    this.text,
    this.child,
    this.colors = const [AppColor.primary100, AppColor.primary100],
    this.padding = const EdgeInsets.symmetric(horizontal: 50.0),
    this.fontColor = AppColor.white,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.isLoading = false,
    this.boxShadow,
    this.style,
    this.iconColor,
    this.onPressed,
  });

  const AppMonoButton.small({
    super.key,
    this.height = 32.0,
    this.text,
    this.child,
    this.colors = const [AppColor.primary100, AppColor.primary100],
    this.padding = const EdgeInsets.symmetric(horizontal: 50.0),
    this.fontColor = AppColor.white,
    this.borderRadius = const BorderRadius.all(Radius.circular(8.0)),
    this.isLoading = false,
    this.boxShadow,
    this.style,
    this.iconColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        isLoading ? null : onPressed?.call();
      },
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        maximumSize: Size(double.infinity, height),
        minimumSize: Size(double.infinity, height),
        elevation: 0.0,
        shadowColor: AppColor.black.withValues(alpha: 0.2),
      ),
      child: Stack(
        children: [
          Container(
            padding: padding,
            height: height,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              gradient: LinearGradient(
                colors: () {
                  return onPressed == null
                      ? colors
                          .map((color) => color.withValues(alpha: 0.2))
                          .toList()
                      : colors;
                }(),
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 1.0],
              ),
              boxShadow: boxShadow,
            ),
            child: Center(
              child: Visibility(
                visible: !isLoading,
                replacement: AppCircularProgress(
                  color: fontColor,
                  size: height / 1.5,
                ),
                child: Visibility(
                  visible: child == null,
                  replacement: child ?? SizedBox.shrink(),
                  child: Text(
                    (text ?? '').toCapitalized,
                    style:
                        style ??
                        context.appStyle.display16Bold.copyWith(
                          color: () {
                            return onPressed == null
                                ? AppColor.white
                                : fontColor;
                          }(),
                        ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
