import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:flutter/services.dart';

class AppRefreshIndicator extends StatelessWidget {
  const AppRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
    this.color = AppColor.secondary50,
    this.backgroundColor = AppColor.white,
    this.displacement = 40.0,
    this.notificationPredicate = defaultScrollNotificationPredicate,
    this.semanticsLabel,
    this.semanticsValue,
  });

  final Widget child;
  final RefreshCallback onRefresh;
  final Color color;
  final Color backgroundColor;
  final double displacement;
  final ScrollNotificationPredicate notificationPredicate;
  final String? semanticsLabel;
  final String? semanticsValue;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        HapticFeedback.mediumImpact();
        onRefresh.call();
      },
      color: color,
      backgroundColor: backgroundColor,
      displacement: displacement,
      notificationPredicate: notificationPredicate,
      semanticsLabel: semanticsLabel,
      semanticsValue: semanticsValue,
      child: child,
    );
  }
}
