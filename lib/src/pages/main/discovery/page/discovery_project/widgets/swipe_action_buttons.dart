import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/extension.dart';

class SwipeActionButtons extends StatelessWidget {
  final VoidCallback? onDislike;
  final VoidCallback? onLike;
  final VoidCallback? onSuperLike;

  const SwipeActionButtons({
    super.key,
    this.onDislike,
    this.onLike,
    this.onSuperLike,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildButton(
          child: AppAsset.icons.icX.svg(
            width: 16,
            height: 16,
            colorFilter: const ColorFilter.mode(
              AppColor.white,
              BlendMode.srcIn,
            ),
          ),
          size: 55,
          innerContainerColor: AppColor.red_5,
          onPressed: onDislike,
        ),
        15.sizedWidth,
        _buildButton(
          child: AppAsset.icons.icHeartSvg_.svg(
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColor.white,
              BlendMode.srcIn,
            ),
          ),
          size: 66,
          innerContainerColor: AppColor.purple_5,
          onPressed: onLike,
        ),
        15.sizedWidth,
        _buildButton(
          child: AppAsset.icons.icUndo.svg(
            width: 16,
            height: 16,
            colorFilter: const ColorFilter.mode(
              AppColor.white,
              BlendMode.srcIn,
            ),
          ),
          size: 55,
          innerContainerColor: AppColor.green_5,
          onPressed: onSuperLike,
        ),
      ],
    );
  }

  Widget _buildButton({
    IconData? icon,
    Color? color,
    Widget? child,
    required double size,
    Color? innerContainerColor,
    VoidCallback? onPressed,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Center(
            child: Container(
              width: size * 0.55,
              height: size * 0.55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                color: innerContainerColor ?? Colors.grey.shade100,
              ),
              child: Center(
                child: child ?? Icon(icon, color: color, size: size * 0.5),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
