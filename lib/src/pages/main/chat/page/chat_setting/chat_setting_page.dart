import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/pages/main/chat/page/chat_setting/chat_setting_vm.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/theme_page.dart';
import 'package:letshare/src/pages/main/chat/page/group_member/group_member_page.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ChatSettingPage extends StatelessWidget
    with MixinBasePage<ChatSettingVm> {
  final String chatId;
  final String chatTitle;
  final String? chatAvatar;

  ChatSettingPage({
    super.key,
    @PathParam('chatId') required this.chatId,
    @PathParam('title') this.chatTitle = '',
    this.chatAvatar,
  });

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
                                  child: ListView(
                                    padding: EdgeInsets.all(
                                      AppConstants.cardPadding,
                                    ),
                                    children: [
                                      _buildProjectInfo(context),
                                      AppConstants.sectionSpacing.sizedHeight,
                                      _buildSettingItem(
                                        context,
                                        icon: Icons.palette_outlined,
                                        title: 'Theme',
                                        onTap: () {
                                          Navigator.pop(context);
                                          Future.delayed(
                                            const Duration(milliseconds: 100),
                                            () {
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
                                                barrierColor: Colors.black
                                                    .withOpacity(0.5),
                                                useSafeArea: false,
                                                constraints:
                                                    const BoxConstraints(
                                                      minWidth: double.infinity,
                                                    ),
                                                builder:
                                                    (context) =>
                                                        DraggableScrollableSheet(
                                                          initialChildSize: 1,
                                                          minChildSize: 0.5,
                                                          maxChildSize: 1,
                                                          builder:
                                                              (
                                                                context,
                                                                scrollController,
                                                              ) => ThemePage(
                                                                chatId:
                                                                    provider
                                                                        .chatId,
                                                              ),
                                                        ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      _buildDivider(),
                                      _buildSettingItem(
                                        context,
                                        icon: Icons.info_outline,
                                        title: 'Project info',
                                        onTap: () {},
                                      ),
                                      _buildDivider(),
                                      _buildSettingItem(
                                        context,
                                        icon: Icons.people_outline,
                                        title: 'View project members',
                                        onTap: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            barrierColor: Colors.black
                                                .withOpacity(0.5),
                                            useSafeArea: false,
                                            constraints: const BoxConstraints(
                                              minWidth: double.infinity,
                                            ),
                                            builder:
                                                (context) =>
                                                    DraggableScrollableSheet(
                                                      initialChildSize: 1,
                                                      minChildSize: 0.5,
                                                      maxChildSize: 1,
                                                      builder:
                                                          (
                                                            context,
                                                            scrollController,
                                                          ) =>
                                                              GroupMemberPage(),
                                                    ),
                                          );
                                        },
                                      ),
                                      _buildDivider(),
                                      _buildSettingItem(
                                        context,
                                        icon: Icons.notifications_outlined,
                                        title: 'Notification',
                                        onTap: () {},
                                      ),
                                      _buildDivider(),
                                      _buildSettingItem(
                                        context,
                                        icon: Icons.exit_to_app,
                                        title: 'Leave chat',
                                        onTap: () {},
                                        isDestructive: true,
                                        showArrow: false,
                                      ),
                                    ],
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
      height: AppConstants.bottomSheetHeaderHeight,
      padding: EdgeInsets.all(AppConstants.horizontalPadding - 2),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border(
          bottom: BorderSide(color: AppColor.coolgray10, width: 1),
        ),
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: AppConstants.closeButtonSize,
            height: AppConstants.closeButtonSize,
            decoration: BoxDecoration(
              color: AppColor.coolgray10,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.close, size: 20, color: AppColor.black),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectInfo(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.coolgray10,
            image:
                provider.chatAvatar != null || chatAvatar != null
                    ? DecorationImage(
                      image: AssetImage(
                        provider.chatAvatar ?? chatAvatar ?? '',
                      ),
                      fit: BoxFit.cover,
                    )
                    : null,
          ),
          child:
              provider.chatAvatar == null && chatAvatar == null
                  ? Icon(Icons.group, color: AppColor.coolgray40, size: 40)
                  : null,
        ),
        AppConstants.itemSpacing.sizedHeight,
        Text(
          provider.projectName,
          style: context.appStyle.display18Bold.copyWith(color: AppColor.black),
          textAlign: TextAlign.center,
        ),
        8.sizedHeight,
        GestureDetector(
          onTap: () {},
          child: Text(
            'Edit project',
            style: context.appStyle.display14Regular.copyWith(
              color: AppColor.primary100,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
    bool showArrow = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.cardPadding),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: isDestructive ? AppColor.error : AppColor.black,
            ),
            AppConstants.itemSpacing.sizedWidth,
            Expanded(
              child: Text(
                title,
                style: context.appStyle.display16Regular.copyWith(
                  color: isDestructive ? AppColor.error : AppColor.black,
                ),
              ),
            ),
            if (showArrow)
              Icon(Icons.chevron_right, size: 24, color: AppColor.coolgray40),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1, color: AppColor.coolgray10);
  }

  @override
  ChatSettingVm create() => ChatSettingVm();

  @override
  void initialise(BuildContext context) {
    provider.initChatSetting(
      chatId: chatId,
      title: chatTitle,
      avatar: chatAvatar,
    );
  }
}
