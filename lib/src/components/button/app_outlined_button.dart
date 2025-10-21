import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/extension.dart';

class AppOutlinedButton extends StatelessWidget {
  final double height;
  final String? text;
  final Widget? child;
  final Color? color;
  final Color outlineColor;
  final EdgeInsetsGeometry padding;
  final Color fontColor;
  final BorderRadiusGeometry borderRadius;
  final bool isLoading;
  final bool hasBorderIcon;
  final TextStyle? style;
  final void Function()? onPressed;

  const AppOutlinedButton({
    super.key,
    this.height = 44.0,
    this.text,
    this.child,
    this.color = AppColor.white,
    this.outlineColor = AppColor.border,
    this.padding = const EdgeInsets.symmetric(horizontal: 50.0),
    this.fontColor = AppColor.primaryText,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.isLoading = false,
    this.hasBorderIcon = true,
    this.style,
    this.onPressed,
  });

  const AppOutlinedButton.small({
    super.key,
    this.height = 32.0,
    this.text,
    this.child,
    this.color = AppColor.white,
    this.outlineColor = AppColor.border,
    this.padding = const EdgeInsets.symmetric(horizontal: 50.0),
    this.fontColor = AppColor.primaryText,
    this.borderRadius = const BorderRadius.all(Radius.circular(8.0)),
    this.isLoading = false,
    this.hasBorderIcon = true,
    this.style,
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
              color: color,
              border: Border.all(color: outlineColor, width: 1.0),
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
          if (hasBorderIcon) ...[
            Positioned(
              top: 10.0,
              left: 6.0,
              child: AppAsset.icons.icLeftBorder.svg(),
            ),
            Positioned(
              top: 5.0,
              right: 7.0,
              child: AppAsset.icons.icRightBorder.svg(),
            ),
          ],
        ],
      ),
    );
  }
}
