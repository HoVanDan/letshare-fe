import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/enum.dart';

class CachedImage extends StatelessWidget {
  final String? url;
  final BorderRadiusGeometry borderRadius;
  final double? width;
  final double? height;
  final double? heightError;
  final Color? color;
  final BoxFit fit;
  final Alignment alignment;
  final ImageType type;

  const CachedImage(
    this.url, {
    super.key,
    this.borderRadius = BorderRadius.zero,
    this.width = double.infinity,
    this.height = 60.0,
    this.heightError,
    this.color,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.type = ImageType.network,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageError = ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        color: color ?? AppColor.primary10,
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AppAsset.icons.icDanger.svg(
            height: heightError,
            colorFilter: const ColorFilter.mode(
              AppColor.white,
              BlendMode.srcIn,
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
    if (url?.isEmpty ?? true) {
      return imageError;
    }
    return ClipRRect(
      borderRadius: borderRadius,
      child:
          type == ImageType.network
              ? CachedNetworkImage(
                imageUrl: url!,
                placeholder:
                    (_, __) => Container(
                      width: width,
                      height: height,
                      color: color ?? AppColor.divider,
                      alignment: Alignment.center,
                      child: const AppCircularProgress(),
                    ),
                errorWidget: (_, __, ___) => imageError,
                width: width,
                height: height,
                fit: fit,
                alignment: alignment,
              )
              : type == ImageType.asset
              ? Image.asset(
                url!,
                width: width,
                height: height,
                errorBuilder: (_, __, ___) => imageError,
                fit: fit,
                alignment: alignment,
              )
              : Image.file(
                File(url!),
                width: width,
                height: height,
                errorBuilder: (_, __, ___) => imageError,
                fit: fit,
                alignment: alignment,
              ),
    );
  }
}
