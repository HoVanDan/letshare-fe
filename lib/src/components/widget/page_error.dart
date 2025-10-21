import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:flutter/material.dart';

class PageError extends StatelessWidget {
  final VoidCallback? onRefresh;
  const PageError({super.key, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppAsset.icons.iconFR.image(height: 150.0),
        16.sizedHeight,
        IntrinsicWidth(
          child: AppMonoButton.small(
            text: S.of(context).btnRetry,
            onPressed: onRefresh,
          ),
        ),
      ],
    );
  }
}
