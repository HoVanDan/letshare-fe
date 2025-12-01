import 'package:flutter/material.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppLoading extends StatelessWidget {
  static const router = '/app_loading';
  final double radius;
  final EdgeInsetsGeometry? padding;
  const AppLoading({super.key, this.radius = 28.0, this.padding});

  static Future show(BuildContext context,
      {double radius = 28.0, EdgeInsetsGeometry? padding}) {
    return showDialog(
      context: context,
      routeSettings: const RouteSettings(name: AppLoading.router),
      barrierDismissible: false,
      barrierColor: AppColor.black.withValues(alpha: 0.6),
      useSafeArea: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AppLoading(
          radius: radius,
          padding: padding,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        height: radius * 2,
        width: radius * 2,
        padding: padding ?? const EdgeInsets.all(12.0),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: AppColor.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withValues(alpha: 0.5),
              blurRadius: 20.0,
            ),
          ],
        ),
        child: const AppCircularProgress(
          color: AppColor.black,
        ),
      ),
    );
  }
}
