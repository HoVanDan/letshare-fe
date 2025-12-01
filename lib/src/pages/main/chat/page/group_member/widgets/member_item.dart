import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/cached_image_circle.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/enum.dart';
import 'package:letshare/src/utils/extension.dart';

class MemberItem extends StatelessWidget {
  final String name;
  final String role;
  final String? avatarUrl;
  final VoidCallback? onMorePressed;

  const MemberItem({
    super.key,
    required this.name,
    required this.role,
    this.avatarUrl,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      child: Row(
        children: [
          // Avatar
          CachedImageCircle(
            avatarUrl,
            radius: 24.0,
            imageType: ImageType.asset,
          ),
          16.sizedWidth,
          // Name and role
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.appStyle.display16Bold.copyWith(
                    color: AppColor.black,
                  ),
                ),
                4.sizedHeight,
                Text(
                  role,
                  style: context.appStyle.display14Regular.copyWith(
                    color: AppColor.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          // More button
          GestureDetector(
            onTap: onMorePressed,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              child: AppAsset.icons.icMore.svg(
                width: 18,
                height: 18,
                color: AppColor.coolgray60,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
