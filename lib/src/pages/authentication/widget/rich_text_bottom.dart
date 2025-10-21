import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class RichTextBottom extends StatelessWidget {
  final String textNoLink;
  final String text;
  final VoidCallback? onTap;
  const RichTextBottom({
    super.key,
    required this.textNoLink,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: RichText(
        text: TextSpan(
          text: textNoLink,
          style: context.appStyle.display14Bold.copyWith(
            color: AppColor.secondaryText,
          ),
          children: [
            const TextSpan(text: ' '),
            TextSpan(
              text: text,
              style: context.appStyle.display14Bold.copyWith(
                color: AppColor.h1717CA,
              ),
              recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      onTap?.call();
                    },
            ),
          ],
        ),
      ),
    );
  }
}
