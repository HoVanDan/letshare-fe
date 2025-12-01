import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/utils/extension.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final Size headerSize;
  final double height;
  final Color? titleColor;
  final VoidCallback? onBack;
  final BoxDecoration? decoration;
  final EdgeInsets? padding;

  const AppBarWidget({
    super.key,
    this.title,
    this.leading,
    this.actions,
    required this.headerSize,
    this.height = 40.0,
    this.titleColor,
    this.onBack,
    this.decoration,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.padding.top + height,
      padding: padding ?? EdgeInsets.only(top: context.padding.top),
      decoration: decoration,
      child: Row(
        children: [
          // Leading section - always takes same space
          Flexible(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child:
                    leading ??
                    AppCircleButton(
                      AppAsset.icons.icArrowLeft,
                      onPressed: onBack ?? context.maybePop,
                    ),
              ),
            ),
          ),
          // Title section - centered
          Expanded(
            flex: 2,
            child: Text(
              title ?? '',
              style: context.appStyle.display18Bold.copyWith(
                color: titleColor ?? AppColor.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          // Actions section - always takes same space as leading
          Flexible(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: actions ?? [],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => headerSize;
}
