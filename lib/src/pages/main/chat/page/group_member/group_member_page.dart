import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/chat/page/group_member/group_member_vm.dart';
import 'package:letshare/src/pages/main/chat/page/group_member/widgets/member_item.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';

@RoutePage()
class GroupMemberPage extends StatelessWidget
    with MixinBasePage<GroupMemberVm> {
  GroupMemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: Colors.transparent,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SizedBox(
                height: constraints.maxHeight,
                child: Stack(
                  children: [
                    Positioned(
                      top: AppConstants.bottomSheetShadowPosition,
                      left: AppConstants.horizontalPadding + 6,
                      right: AppConstants.horizontalPadding + 6,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppConstants.bottomSheetBorderRadius,
                        ),
                        child: Container(
                          height: AppConstants.bottomSheetShadowHeight,
                          decoration: BoxDecoration(
                            color: AppColor.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: AppConstants.bottomSheetTopPosition,
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(
                            AppConstants.bottomSheetBorderRadius,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x0D4A2714),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SafeArea(
                            child: Column(
                              children: [
                                _buildHeader(context),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: provider.members.length,
                                    itemBuilder: (context, index) {
                                      final member = provider.members[index];
                                      return MemberItem(
                                        name: member.name,
                                        role: member.role,
                                        avatarUrl: member.avatarUrl,
                                        onMorePressed: () {
                                          // Handle more button pressed
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: AppConstants.bottomSheetHeaderHeight + 20,
      padding: EdgeInsets.only(
        left: AppConstants.horizontalPadding,
        right: AppConstants.horizontalPadding,
        top: 20,
        bottom: 20,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border(
          bottom: BorderSide(color: AppColor.coolgray10, width: 1),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Text(
              'Project members',
              style: context.appStyle.display20Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
          Positioned(
            left: 0,
            child: AppCircleButton(
              AppAsset.icons.icArrowLeft,
              onPressed: () => context.maybePop(),
              color: AppColor.coolgray10,
              iconColor: AppColor.black,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }

  @override
  GroupMemberVm create() => GroupMemberVm();

  @override
  void initialise(BuildContext context) {}
}
