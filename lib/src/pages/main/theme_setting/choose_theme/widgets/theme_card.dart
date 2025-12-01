import 'package:flutter/material.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

// Export ThemeType from theme_config for convenience
export 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart'
    show ThemeType;

class ThemeCard extends StatelessWidget {
  final ThemeType themeType;
  final bool isSelected;
  final VoidCallback onTap;

  const ThemeCard({
    super.key,
    required this.themeType,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 115,
        height: 189,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color:
                isSelected
                    ? _getBorderColor()
                    : AppColor.coolgray20.withOpacity(0.3),
            width: isSelected ? 1.2 : 1,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 0,
                ),
                decoration: BoxDecoration(
                  color: _getBackgroundColor(),
                  borderRadius: const BorderRadius.all(Radius.circular(28)),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 14,
                    right: 14,
                    top: 30,
                    bottom: 13,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // First message bubble
                      Container(
                        width: 60,
                        height: 20,
                        decoration: BoxDecoration(
                          color: _getPrimaryMessageColor(),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      12.sizedHeight,
                      // Second message bubble
                      Container(
                        width: 50,
                        height: 18,
                        decoration: BoxDecoration(
                          color: _getSecondaryMessageColor(),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const Spacer(),
                      // Third message bubble (smaller line at bottom)
                      Container(
                        width: 32,
                        height: 5,
                        decoration: BoxDecoration(
                          color: _getTertiaryMessageColor(),
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        height: 5,
                        decoration: BoxDecoration(
                          color: _getPrimaryMessageColor(),
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 20,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _getLabelBackgroundColor(),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(22),
                          ),
                        ),
                        child: Text(
                          _getThemeLabel(),
                          style: context.appStyle.display14Regular.copyWith(
                            color: _getTextColor(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.hF3F4F6;
      case ThemeType.dark:
        return AppColor.h111927;
      case ThemeType.letshare:
        return AppColor.h084C2E;
    }
  }

  Color _getBorderColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.h45B931;
      case ThemeType.dark:
        return AppColor.h45B931;
      case ThemeType.letshare:
        return AppColor.h45B931;
    }
  }

  Color _getPrimaryMessageColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.hCBD5E1;
      case ThemeType.dark:
        return AppColor.h334155;
      case ThemeType.letshare:
        return AppColor.h45B931;
    }
  }

  Color _getSecondaryMessageColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.hE2E8F0;
      case ThemeType.dark:
        return AppColor.h64748B;
      case ThemeType.letshare:
        return AppColor.hB8F29E;
    }
  }

  Color _getTertiaryMessageColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.hE2E8F0;
      case ThemeType.dark:
        return AppColor.h64748B;
      case ThemeType.letshare:
        return AppColor.hB8F29E;
    }
  }

  Color _getTextColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.primaryText;
      case ThemeType.dark:
        return AppColor.h64748B;
      case ThemeType.letshare:
        return AppColor.primaryText;
    }
  }

  Color _getLabelBackgroundColor() {
    switch (themeType) {
      case ThemeType.light:
        return AppColor.background;
      case ThemeType.dark:
        return AppColor.h111927;
      case ThemeType.letshare:
        return AppColor.hB8F29E;
    }
  }

  String _getThemeLabel() {
    switch (themeType) {
      case ThemeType.light:
        return 'Light';
      case ThemeType.dark:
        return 'Dark';
      case ThemeType.letshare:
        return 'Letshare';
    }
  }
}
