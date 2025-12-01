import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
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
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile tab
                IconBottomBar(
                  text: '',
                  icon: AppAsset.icons.icUser,
                  isActive: tabIndex == 0,
                  onPressed: () {
                    if (context.router.canPop() && tabIndex == 0) {
                      context.router.maybePopTop();
                    } else {
                      onPressed?.call(0);
                    }
                  },
                ),
                // Empty space for center button
                const Expanded(child: SizedBox()),
                // Chat tab
                IconBottomBar(
                  text: '',
                  icon: AppAsset.icons.icChat,
                  isActive: tabIndex == 2,
                  onPressed: () {
                    if (context.router.canPop() && tabIndex == 2) {
                      context.router.maybePopTop();
                    } else {
                      onPressed?.call(2);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
        // Floating Discovery button in center
        Positioned(
          top: -28.0,
          child: GestureDetector(
            onTap: () {
              HapticFeedback.mediumImpact();
              if (context.router.canPop() && tabIndex == 1) {
                context.router.maybePopTop();
              } else {
                onPressed?.call(1);
              }
            },
            child: Container(
              width: 58.0,
              height: 58.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors:
                      tabIndex == 1
                          ? [
                            AppColor.primaryDefault,
                            AppColor.primaryDefault.withValues(alpha: 0.8),
                          ]
                          : [AppColor.white, AppColor.white],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withValues(alpha: 0.12),
                    blurRadius: 16.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: AppAsset.icons.icDiscovery.svg(
                  width: 26.0,
                  height: 26.0,
                  colorFilter: ColorFilter.mode(
                    tabIndex == 1 ? AppColor.primary30 : AppColor.coolgray50,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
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
        child: Padding(
          padding: const EdgeInsets.only(
            top: 20.0,
          ), // 👈 thêm khoảng cách phía trên
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon.svg(
                width: 26.0,
                height: 26.0,
                colorFilter: ColorFilter.mode(
                  isActive ? AppColor.primary100 : AppColor.coolgray50,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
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

    const cornerRadius = 24.0;
    const buttonRadius = 29.0; // Bán kính button (58/2)
    const notchMargin = 10.0; // Khoảng cách giữa button và notch
    const notchRadius = buttonRadius + notchMargin; // Bán kính của notch
    const smoothCurve = 12.0; // Độ cong mượt hai bên

    final path = Path();

    path.moveTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    path.lineTo(centerX - notchRadius - smoothCurve, 0);

    path.quadraticBezierTo(
      centerX - notchRadius - (smoothCurve / 2),
      0,
      centerX - notchRadius + 2,
      6,
    );

    path.arcToPoint(
      Offset(centerX + notchRadius - 2, 6),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    path.quadraticBezierTo(
      centerX + notchRadius + (smoothCurve / 2),
      0,
      centerX + notchRadius + smoothCurve,
      0,
    );

    path.lineTo(size.width - cornerRadius, 0);

    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Vẽ shadow
    final shadowPaint =
        Paint()
          ..color = AppColor.black.withValues(alpha: 0.08)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16.0);
    canvas.drawPath(path.shift(const Offset(0, -2)), shadowPaint);

    // Vẽ nền trắng
    final paint =
        Paint()
          ..color = AppColor.white
          ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
