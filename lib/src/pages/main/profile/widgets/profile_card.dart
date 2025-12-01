import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/pages/main/profile/page/your_information/your_information_page.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFD4F1C5), Color(0xFFA8E6A1)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Stack(
        children: [
          // Profile Image
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Column(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    return AspectRatio(
                      aspectRatio: 0.75, // 3:4 ratio for portrait image
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.0),
                        child: Image.asset(
                          'assets/images/action.jpg',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) => Container(
                                width: double.infinity,
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.person,
                                  size: 100,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Alex Johnson, 29',
                  style: context.appStyle.display20Bold.copyWith(
                    fontFamily: 'Satoshi',
                    color: AppColor.white,
                  ),
                ),
                4.sizedHeight,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6.0,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    'Photographer & Traveler',
                    style: context.appStyle.display16Regular.copyWith(
                      fontFamily: 'Satoshi',
                      color: AppColor.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Edit Profile Button
          Positioned(
            top: 24,
            right: 24,
            child: GestureDetector(
              onTap: () async {
                final result = await showModalBottomSheet<LayoutType>(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  barrierColor: AppColor.black.withOpacity(0.5),
                  useSafeArea: false,
                  constraints: const BoxConstraints(minWidth: double.infinity),
                  builder:
                      (context) => DraggableScrollableSheet(
                        initialChildSize: 1,
                        minChildSize: 0.5,
                        maxChildSize: 1,
                        builder:
                            (context, scrollController) =>
                                YourInformationPage(),
                      ),
                );
                if (result != null) {
                  // Handle the result from YourInformationPage if needed
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppAsset.icons.icEdit.svg(
                      width: 16.0,
                      height: 16.0,
                      colorFilter: const ColorFilter.mode(
                        AppColor.black,
                        BlendMode.srcIn,
                      ),
                    ),
                    6.sizedWidth,
                    Text(
                      'Edit profile',
                      style: context.appStyle.display14Regular.copyWith(
                        fontFamily: 'Satoshi',
                        color: AppColor.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
