import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/theme_vm.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_card.dart';
import 'package:letshare/src/pages/main/theme_setting/review_theme/review_theme_page.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ThemePage extends StatelessWidget with MixinBasePage<ThemeVm> {
  final String chatId;

  ThemePage({super.key, @PathParam('chatId') required this.chatId});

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
                                  child: Column(
                                    children: [
                                      32.sizedHeight,
                                      _buildThemeCards(context),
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
              'Theme Settings',
              style: context.appStyle.display20Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
          Positioned(
            right: 0,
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
        ],
      ),
    );
  }

  Widget _buildThemeCards(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppConstants.sectionSpacing),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ThemeCard(
            themeType: ThemeType.light,
            isSelected: provider.selectedTheme == ThemeType.light,
            onTap: () => _onThemeSelected(context, ThemeType.light),
          ),
          ThemeCard(
            themeType: ThemeType.dark,
            isSelected: provider.selectedTheme == ThemeType.dark,
            onTap: () => _onThemeSelected(context, ThemeType.dark),
          ),
          ThemeCard(
            themeType: ThemeType.letshare,
            isSelected: provider.selectedTheme == ThemeType.letshare,
            onTap: () => _onThemeSelected(context, ThemeType.letshare),
          ),
        ],
      ),
    );
  }

  void _onThemeSelected(BuildContext context, ThemeType theme) {
    provider.selectTheme(theme);
    Navigator.pop(context);
    Future.delayed(const Duration(milliseconds: 100), () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        barrierColor: Colors.black.withOpacity(0.5),
        useSafeArea: false,
        constraints: const BoxConstraints(minWidth: double.infinity),
        builder:
            (context) => DraggableScrollableSheet(
              initialChildSize: 1,
              minChildSize: 0.5,
              maxChildSize: 1,
              builder:
                  (context, scrollController) =>
                      ReviewThemePage(chatId: chatId, themeType: theme.name),
            ),
      );
    });
  }

  @override
  ThemeVm create() => ThemeVm();

  @override
  void initialise(BuildContext context) {
    provider.setChatId(chatId);
  }
}
