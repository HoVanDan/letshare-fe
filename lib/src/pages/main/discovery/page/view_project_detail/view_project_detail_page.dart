import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/discovery/page/view_project_detail/view_project_detail_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ViewProjectDetailPage extends StatelessWidget
    with MixinBasePage<ViewProjectDetailVm> {
  final String? imageUrl;
  final String? title;
  final String? description;
  final String? distance;
  final String? members;
  final int? matchPercentage;

  ViewProjectDetailPage({
    super.key,
    this.imageUrl,
    this.title,
    this.description,
    this.distance,
    this.members,
    this.matchPercentage,
  });

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: Stack(
          children: [
            _buildBackgroundImage(context),
            _buildHeader(context),
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundImage(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity, //MediaQuery.of(context).size.height * 0.5
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/images/action.jpg',
          ), //imageUrl ?? 'assets/images/bg-signin.png'
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => context.router.maybePop(),
            icon: const Icon(Icons.arrow_back),
            color: AppColor.black,
            padding: const EdgeInsets.all(8),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Content scrollable
              Flexible(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        20.sizedHeight,
                        Text(
                          title ?? 'Roller skating crew in lyon',
                          style: context.appStyle.display24Bold.copyWith(
                            color: AppColor.black,
                            fontFamily: 'Satoshi',
                          ),
                        ),
                        16.sizedHeight,
                        Row(
                          children: [
                            AppAsset.icons.icLocation.svg(
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                AppColor.coolgray50,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              distance ?? '2.0 km',
                              style: context.appStyle.display14Regular.copyWith(
                                color: AppColor.coolgray50,
                              ),
                            ),
                            const SizedBox(width: 20),
                            AppAsset.icons.icUsersRound.svg(
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                AppColor.coolgray50,
                                BlendMode.srcIn,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              members ?? '30 / 150 members',
                              style: context.appStyle.display14Regular.copyWith(
                                color: AppColor.coolgray50,
                              ),
                            ),
                          ],
                        ),
                        24.sizedHeight,
                        Text(
                          'Join our vibrant roller skating crew and ride the streets of Lyon together! We welcome skaters of all levels to practice, share tricks, and enjoy the thrill of skating. Whether you\'re a beginner or advanced, you\'ll find friends and fun here.', //description ??
                          style: context.appStyle.display14Regular.copyWith(
                            color: AppColor.coolgray80,
                            height: 1.5,
                          ),
                        ),
                        32.sizedHeight,
                        Text(
                          'Team activities',
                          style: context.appStyle.display18Bold.copyWith(
                            color: AppColor.black,
                            fontFamily: 'Satoshi',
                          ),
                        ),
                        16.sizedHeight,
                        _buildActivitiesGrid(),
                        24.sizedHeight,
                      ],
                    ),
                  ),
                ),
              ),
              // Button cố định ở bottom
              _buildJoinButton(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivitiesGrid() {
    final activities = [
      'assets/images/action.jpg',
      'assets/images/action.jpg',
      'assets/images/action.jpg',
      'assets/images/action.jpg',
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: activities.length,
        itemBuilder: (context, index) {
          return Container(
            width: 90,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(activities[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildJoinButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppConstants.horizontalPadding,
        right: AppConstants.horizontalPadding,
        bottom: context.padding.bottom + 20,
        top: 16,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border(top: BorderSide(color: AppColor.coolgray10, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppMonoButton(
              text: 'Join',
              colors: const [AppColor.hB8F29E, AppColor.hB8F29E],
              fontColor: AppColor.black,
              onPressed: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Join',
                    style: context.appStyle.display16Bold.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                  8.sizedWidth,
                  Icon(Icons.arrow_forward, color: AppColor.black, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  ViewProjectDetailVm create() => ViewProjectDetailVm();

  @override
  void initialise(BuildContext context) {
    if (imageUrl != null) {
      provider.setProjectData(
        imageUrl: imageUrl!,
        title: title ?? '',
        description: description ?? '',
        distance: distance ?? '',
        members: members ?? '',
        matchPercentage: matchPercentage ?? 0,
      );
    }
  }
}
