import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppSnackBar extends StatelessWidget {
  final String message;
  final Color textColor;
  final String icon;
  final Color iconColor;
  final Color backgroundColor;
  final TextStyle? textStyle;
  final int maxLines;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry messagePadding;

  AppSnackBar.info({
    super.key,
    required this.message,
    this.textColor = AppColor.primaryText,
    this.messagePadding = kDefaultPadding,
    this.iconColor = AppColor.info,
    this.textStyle,
    this.maxLines = 2,

    this.backgroundColor = AppColor.white,
    this.borderRadius = kDefaultBorderRadius,
  }) : icon = AppAsset.icons.icInfoCircle.path;

  AppSnackBar.warning({
    super.key,
    required this.message,
    this.textColor = AppColor.primaryText,
    this.messagePadding = kDefaultPadding,
    this.iconColor = AppColor.warning,
    this.textStyle,
    this.maxLines = 2,
    this.backgroundColor = AppColor.white,
    this.borderRadius = kDefaultBorderRadius,
  }) : icon = AppAsset.icons.icDanger.path;

  AppSnackBar.success({
    super.key,
    required this.message,
    this.textColor = AppColor.primaryText,
    this.messagePadding = kDefaultPadding,
    this.iconColor = AppColor.success,
    this.textStyle,
    this.maxLines = 2,
    this.backgroundColor = AppColor.white,
    this.borderRadius = kDefaultBorderRadius,
  }) : icon = AppAsset.icons.icDanger.path;

  AppSnackBar.error({
    super.key,
    required this.message,
    this.textColor = AppColor.primaryText,
    this.messagePadding = kDefaultPadding,
    this.iconColor = AppColor.error,
    this.textStyle,
    this.maxLines = 2,
    this.backgroundColor = AppColor.white,
    this.borderRadius = kDefaultBorderRadius,
  }) : icon = AppAsset.icons.icDanger.path;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: borderRadius,
      color: Colors.transparent,
      child: Container(
        height: 62.0,
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withValues(alpha: 0.16),
              offset: const Offset(0.0, 16.0),
              blurRadius: 40.0,
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              height: 24.0,
              width: 24.0,
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Text(
                message,
                style:
                    textStyle ??
                    context.appStyle.display16Regular.copyWith(
                      color: textColor,
                    ),
                overflow: TextOverflow.ellipsis,
                maxLines: maxLines,
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const kDefaultPadding = EdgeInsets.only(top: 16.0, right: 0.0, bottom: 0.0);
const kDefaultBorderRadius = BorderRadius.all(Radius.circular(16.0));
