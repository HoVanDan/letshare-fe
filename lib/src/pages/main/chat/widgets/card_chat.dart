import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class CardChat extends StatelessWidget {
  final String imageUrl;
  final String distance;
  final String title;
  final List<String> avatars;

  const CardChat({
    super.key,
    required this.imageUrl,
    required this.distance,
    required this.title,
    required this.avatars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 175,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        image: DecorationImage(image: AssetImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          // Avatar group at top
          Positioned(top: 8, left: 8, child: _buildAvatarGroup()),
          // Info at bottom
          Positioned(
            left: 8,
            right: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      AppAsset.icons.icLocation.svg(
                        width: 14.0,
                        height: 14.0,
                        colorFilter: ColorFilter.mode(
                          AppColor.coolgray40,
                          BlendMode.srcIn,
                        ),
                      ),
                      4.sizedWidth,
                      Text(
                        distance,
                        style: context.appStyle.display12Regular.copyWith(
                          color: AppColor.coolgray40,
                        ),
                      ),
                    ],
                  ),
                  4.sizedHeight,
                  Text(
                    title,
                    style: context.appStyle.display12Bold.copyWith(
                      color: AppColor.black,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarGroup() {
    final displayCount = avatars.length > 3 ? 3 : avatars.length;
    final double avatarSize = 24;
    final double overlapOffset = 16; // Mỗi avatar chồng 8px
    final double totalWidth = avatarSize + (overlapOffset * (displayCount - 1));

    return Container(
      height: 30,
      width: totalWidth + 12, // padding 6 cho mỗi bên
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Stack(
        children: List.generate(
          displayCount,
          (index) => Positioned(
            left: index * overlapOffset,
            child: Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 0.5),
                image: DecorationImage(
                  image: AssetImage(avatars[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
