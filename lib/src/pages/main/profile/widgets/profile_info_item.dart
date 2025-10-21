import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ProfileInfoItem extends StatelessWidget {
  final String label;
  final String value;

  const ProfileInfoItem({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: context.appStyle.display14Bold,
          ),
        ),
        8.sizedWidth,
        Text(
          value,
          style: context.appStyle.display14Regular.copyWith(
            color: AppColor.secondaryText,
          ),
        ),
      ],
    );
  }
}