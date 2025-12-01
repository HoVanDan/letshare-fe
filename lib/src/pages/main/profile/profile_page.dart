import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/profile/profile_vm.dart';
import 'package:letshare/src/pages/main/profile/widgets/upgrade.dart';
import 'package:letshare/src/pages/main/profile/widgets/profile_card.dart';
import 'package:letshare/src/pages/main/profile/widgets/interest.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ProfilePage extends StatelessWidget with MixinBasePage<ProfileVm> {
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background_chat.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    bottom: 110.0,
                  ), // Add space for bottom bar
                  child: Column(
                    children: [
                      16.sizedHeight,
                      const UpgradeWidget(),
                      16.sizedHeight,
                      const ProfileCard(),
                      16.sizedHeight,
                      const InterestWidget(),
                      24.sizedHeight,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.sizedHeight,
              _buildHeaderTitle(context),
              12.sizedHeight,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Profile',
              style: context.appStyle.display24Regular.copyWith(
                fontFamily: 'Satoshi',
                color: AppColor.black,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: AppAsset.icons.icFilterApp.svg(
            width: 24.0,
            height: 24.0,
            colorFilter: ColorFilter.mode(AppColor.black, BlendMode.srcIn),
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  @override
  ProfileVm create() => ProfileVm();

  @override
  void initialise(BuildContext context) {}
}
