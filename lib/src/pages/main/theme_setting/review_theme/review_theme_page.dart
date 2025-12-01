import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/button/app_outlined_button.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/pages/main/chat/page/chat/widgets/chat_bubble.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_card.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/pages/main/theme_setting/review_theme/review_theme_vm.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ReviewThemePage extends StatelessWidget
    with MixinBasePage<ReviewThemeVm> {
  final String chatId;
  final String themeType;

  ReviewThemePage({
    super.key,
    @PathParam('chatId') required this.chatId,
    @PathParam('themeType') required this.themeType,
  });

  ThemeType get _themeTypeEnum {
    switch (themeType.toLowerCase()) {
      case 'dark':
        return ThemeType.dark;
      case 'letshare':
        return ThemeType.letshare;
      default:
        return ThemeType.light;
    }
  }

  // Get theme config for easy access to all colors
  ThemeConfig get _config => ThemeConfig.getConfig(_themeTypeEnum);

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
                            color: _config.backgroundColor,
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
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    children: [
                                      _buildDateDivider(),
                                      16.sizedHeight,
                                      ChatBubble(
                                        message: _getWelcomeMessage(),
                                        time: '2:20pm',
                                        isSender: false,
                                        senderName: 'System',
                                        previewTheme: _themeTypeEnum,
                                      ),
                                      ChatBubble(
                                        message: _getUserMessage(),
                                        time: '2:21pm',
                                        isSender: true,
                                        previewTheme: _themeTypeEnum,
                                      ),
                                      // if (provider.isTyping)
                                      //   TypingIndicator(userName: 'System'),
                                    ],
                                  ),
                                ),
                                _buildBottomButtons(context),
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
        color: _config.headerBackgroundColor,
        border: Border(
          bottom: BorderSide(color: _config.borderColor, width: 1),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: AppConstants.closeButtonSize,
                height: AppConstants.closeButtonSize,
                decoration: BoxDecoration(
                  color: _config.closeButtonBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: _config.closeButtonIconColor,
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              '${ThemeConfig.getThemeName(_themeTypeEnum)} Theme Preview',
              style: context.appStyle.display20Bold.copyWith(
                color: _config.headerTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppConstants.horizontalPadding,
        right: AppConstants.horizontalPadding,
        top: 16.0,
        bottom: context.padding.bottom + 16.0,
      ),
      decoration: BoxDecoration(
        color: _config.headerBackgroundColor,
        border: Border(top: BorderSide(color: _config.borderColor, width: 1.0)),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppOutlinedButton(
              text: 'Cancel',
              onPressed: () => Navigator.pop(context),
              outlineColor: _config.borderColor,
              fontColor: _config.headerTextColor,
            ),
          ),
          12.sizedWidth,
          Expanded(
            child: AppMonoButton(
              text: 'Select',
              onPressed: () async {
                await provider.saveTheme();
                if (context.mounted) {
                  Navigator.pop(context);
                  Future.delayed(const Duration(milliseconds: 300), () {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Theme "${provider.getThemeName()}" applied to this chat!',
                          ),
                          duration: const Duration(seconds: 2),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  });
                }
              },
              colors: [_config.sendButtonColor, _config.sendButtonColor],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateDivider() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: _config.dividerBackgroundColor,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Text(
          '10 Aug 2025',
          style: TextStyle(fontSize: 12, color: _config.dividerTextColor),
        ),
      ),
    );
  }

  String _getWelcomeMessage() {
    switch (_themeTypeEnum) {
      case ThemeType.light:
        return '☀️ Welcome to Light Theme! Clean and bright interface for better readability.';
      case ThemeType.dark:
        return '🌙 Welcome to Dark Theme! Easy on the eyes with dark colors for night usage.';
      case ThemeType.letshare:
        return '🌱 Welcome to Letshare Theme! Our custom green theme for eco-friendly vibes.';
    }
  }

  String _getUserMessage() {
    return '✨ This theme looks great! I love it!';
  }

  @override
  ReviewThemeVm create() => ReviewThemeVm();

  @override
  void initialise(BuildContext context) {
    provider.setChatId(chatId);
    provider.setTheme(_themeTypeEnum);
  }
}
