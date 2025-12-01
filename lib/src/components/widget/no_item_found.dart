import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';

class NoItemFound extends StatelessWidget {
  final String? message;
  final double height;
  final Color? color;
  const NoItemFound({super.key, this.message, this.height = 120.0, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppAsset.icons.iconFR.image(
            height: height,
            fit: BoxFit.contain,
            color: color,
          ),
          if (message?.isNotEmpty ?? false) ...[
            const SizedBox(height: 16.0),
            Text(
              '“$message”',
              style: context.appStyle.display14Regular.copyWith(
                color: color ?? AppColor.primaryText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class NoMoreItemsIndicator extends StatelessWidget {
  const NoMoreItemsIndicator({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Center(child: SizedBox()),
    );
  }
}
