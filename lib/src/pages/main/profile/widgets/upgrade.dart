import 'package:flutter/material.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class UpgradeWidget extends StatelessWidget {
  const UpgradeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -50,
            right: 1,
            child: Image.asset(
              'assets/images/chest.png',
              width: 160,
              height: 160,
              errorBuilder:
                  (context, error, stackTrace) => const Icon(
                    Icons.card_giftcard,
                    size: 80,
                    color: Colors.orange,
                  ),
            ),
          ),
          // Background card image
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24.0),
              child: Image.asset(
                'assets/images/upgrade_card.png',
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFB8F3D8), Color(0xFF8FE5BB)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.only(
              right: 25.0,
              left: 25.0,
              top: 25.0,
              bottom: 25,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upgrade',
                  style: context.appStyle.display20Bold.copyWith(
                    fontFamily: 'Satoshi',
                    color: AppColor.black,
                  ),
                ),
                6.sizedHeight,
                Padding(
                  padding: const EdgeInsets.only(right: 100.0),
                  child: Text(
                    'Get Premium+ for use everything features',
                    style: context.appStyle.display14Regular.copyWith(
                      fontFamily: 'Satoshi',
                      color: AppColor.black.withOpacity(0.7),
                    ),
                  ),
                ),
                12.sizedHeight,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 100,
                      height: 40,
                      child: AppMonoButton.small(
                        height: 40,
                        padding: EdgeInsets.zero,
                        colors: [AppColor.hB8F29E, AppColor.hB8F29E],
                        fontColor: AppColor.black,
                        borderRadius: BorderRadius.circular(10.0),
                        text: 'Upgrade',
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Chest image positioned at top right
        ],
      ),
    );
  }
}
