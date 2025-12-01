import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/discovery_project_vm.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/widgets/swipeable_cards.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/widgets/swipe_action_buttons.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class DiscoveryProjectPage extends StatelessWidget
    with MixinBasePage<DiscoveryProjectVm> {
  DiscoveryProjectPage({super.key});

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
                child:
                    provider.projects.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : Column(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: SwipeableCards(
                                  cards: provider.projects,
                                  onSwipe: provider.onSwipe,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20,
                                bottom: 50,
                                left: 20,
                                right: 20,
                              ),
                              child: SwipeActionButtons(
                                onDislike: provider.onDislike,
                                onLike: provider.onLike,
                                onSuperLike: provider.onSuperLike,
                              ),
                            ),
                          ],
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
        IconButton(
          onPressed: () => context.router.maybePop(),
          icon: const Icon(Icons.arrow_back),
          color: AppColor.black,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        Expanded(
          child: Center(
            child: Text(
              'Discovery project',
              style: context.appStyle.display24Regular.copyWith(
                fontFamily: 'Satoshi',
                color: AppColor.black,
              ),
            ),
          ),
        ),
        IconButton(
          onPressed: provider.onNotificationPressed,
          icon: AppAsset.icons.icNotification.svg(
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
  DiscoveryProjectVm create() => DiscoveryProjectVm();

  @override
  void initialise(BuildContext context) {}
}
