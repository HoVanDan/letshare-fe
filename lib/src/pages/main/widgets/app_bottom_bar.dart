import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/components/button/app_bounce_button.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:flutter/services.dart';

class AppBottomBar extends StatelessWidget {
  final int tabIndex;
  final ValueChanged<int>? onPressed;

  const AppBottomBar({super.key, this.tabIndex = 1, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        CurvedNavBackground(tabIndex: tabIndex),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.sizedWidth,
            IconBottomBar(
              text: 'Footprint',
              icon: AppAsset.icons.icPet,
              isActive: tabIndex == 0,
              onPressed: () {
                if (context.router.canPop() && tabIndex == 0) {
                  context.router.maybePopTop();
                } else {
                  onPressed?.call(0);
                }
              },
            ),
            IconBottomBar(
              text: 'Recos',
              icon: AppAsset.icons.icNote,
              isActive: tabIndex == 1,
              onPressed: () {
                if (context.router.canPop() && tabIndex == 1) {
                  context.router.maybePopTop();
                } else {
                  onPressed?.call(1);
                }
              },
            ),
            Expanded(child: SizedBox.shrink()),
            IconBottomBar(
              text: 'Social',
              icon: AppAsset.icons.icGlobal,
              isActive: tabIndex == 2,
              onPressed: () {
                if (context.router.canPop() && tabIndex == 2) {
                  context.router.maybePopTop();
                } else {
                  onPressed?.call(2);
                }
              },
            ),
            IconBottomBar(
              text: 'Profile',
              icon: AppAsset.icons.icProfileCircle,
              isActive: tabIndex == 3,
              onPressed: () {
                if (context.router.canPop() && tabIndex == 3) {
                  context.router.maybePopTop();
                } else {
                  onPressed?.call(3);
                }
              },
            ),
            20.sizedWidth,
          ],
        ),
        Positioned(
          top: -16.0,
          child: Column(
            children: [
              AppBounceButton(
                onTap: () {},
                child: Container(
                  width: 55.0,
                  height: 55.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [AppColor.h063AD5, AppColor.h6B3DEF],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.h613EEA.withValues(alpha: 0.2),
                        blurRadius: 12.0,
                        offset: const Offset(0.0, 4.0),
                      ),
                    ],
                  ),
                  child: Center(child: AppAsset.icons.icAddCircle.svg()),
                ),
              ),
              4.sizedHeight,
              Text(
                'Camera',
                style: context.appStyle.display12Bold.copyWith(
                  color: AppColor.secondaryText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class IconBottomBar extends StatelessWidget {
  const IconBottomBar({
    super.key,
    required this.text,
    required this.icon,
    required this.isActive,
    required this.onPressed,
  });

  final String text;
  final SvgGenImage icon;
  final bool isActive;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          onPressed?.call();
        },
        behavior: HitTestBehavior.translucent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            16.sizedHeight,
            icon.svg(
              colorFilter: ColorFilter.mode(
                isActive ? AppColor.h1717CA : AppColor.coolgray30,
                BlendMode.srcIn,
              ),
            ),
            12.sizedHeight,
            Text(
              text,
              style: context.appStyle.display12Bold.copyWith(
                color: isActive ? AppColor.h1717CA : AppColor.coolgray30,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class CurvedNavBackground extends StatelessWidget {
  const CurvedNavBackground({super.key, required this.tabIndex});
  final int tabIndex;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(
        context.width,
        context.padding.bottom + (Platform.isIOS ? 70.0 : 80.0),
      ),
      painter: _NavPainter(tabIndex: tabIndex),
    );
  }
}

class _NavPainter extends CustomPainter {
  const _NavPainter({required this.tabIndex});
  final int tabIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    const cornerRadius = 22.0;
    const bumpWidth = 80.0;
    const bumpHeight = 50.0;

    final path = Path();
    path.moveTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    path.lineTo(centerX - bumpWidth / 2, 0);

    path.quadraticBezierTo(centerX, -bumpHeight, centerX + bumpWidth / 2, 0);

    path.lineTo(size.width - cornerRadius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    final shadowPaint =
        Paint()
          ..color = AppColor.black.withValues(alpha: 0.1)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20.0);
    canvas.drawPath(path.shift(const Offset(0, 4)), shadowPaint);

    final paint =
        Paint()
          ..color = AppColor.white
          ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
