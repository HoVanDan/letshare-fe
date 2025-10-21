import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/enum.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CachedImageCircle extends StatelessWidget {
  final String? url;
  final double radius;
  final BoxFit fit;
  final ImageType imageType;
  final String? fallbackWidget;

  const CachedImageCircle(
    this.url, {
    super.key,
    this.radius = 10.0,
    this.fit = BoxFit.cover,
    this.imageType = ImageType.network,
    this.fallbackWidget,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageError = CircleAvatar(
      backgroundColor: AppColor.primary100,
      radius: radius,
      child: Center(
        child: SvgPicture.asset(
          fallbackWidget ?? AppAsset.icons.icDanger.path,
          width: radius * 1.2,
          height: radius * 1.2,
          colorFilter: const ColorFilter.mode(AppColor.white, BlendMode.srcIn),
          fit: BoxFit.cover,
        ),
      ),
    );
    if (url?.isEmpty ?? true) return imageError;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child:
          imageType == ImageType.network
              ? CachedNetworkImage(
                imageUrl: url!,
                imageBuilder:
                    (context, imageProvider) => CircleAvatar(
                      backgroundColor: Colors.transparent,
                      backgroundImage: imageProvider,
                      radius: radius,
                    ),
                placeholder:
                    (context, url) => CircleAvatar(
                      backgroundColor: AppColor.divider,
                      radius: radius,
                      child: Padding(
                        padding: EdgeInsets.all(radius * 0.5),
                        child: const Center(child: AppCircularProgress()),
                      ),
                    ),
                errorWidget: (_, __, ___) => imageError,
              )
              : imageType == ImageType.asset
              ? Image.asset(
                url!,
                width: radius * 2,
                height: radius * 2,
                fit: fit,
                errorBuilder: (_, __, ___) => imageError,
              )
              : imageType == ImageType.file
              ? Image.file(
                File(url!),
                width: radius * 2,
                height: radius * 2,
                fit: fit,
                errorBuilder: (_, __, ___) => imageError,
              )
              : imageType == ImageType.memory
              ? Image.memory(
                base64Decode(url!),
                width: radius * 2,
                height: radius * 2,
                fit: fit,
                errorBuilder: (_, __, ___) => imageError,
              )
              : imageType == ImageType.bytes
              ? Image.memory(
                // const Base64Decoder().convert(url!),
                base64Decode(url!),
                width: radius * 2,
                height: radius * 2,
                fit: fit,
                errorBuilder: (_, __, ___) => imageError,
              )
              : CircleAvatar(
                backgroundColor: AppColor.divider,
                radius: radius,
                child: AppAsset.icons.icApple.svg(
                  width: radius,
                  height: radius,
                  colorFilter: const ColorFilter.mode(
                    AppColor.secondary50,
                    BlendMode.srcIn,
                  ),
                  fit: fit,
                ),
              ),
    );
  }
}
