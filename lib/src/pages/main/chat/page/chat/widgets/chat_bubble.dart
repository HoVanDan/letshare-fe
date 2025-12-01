import 'package:flutter/material.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_card.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/locator.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isSender;
  final String? senderName;
  final String? avatarUrl;
  final ThemeType? previewTheme; // For preview in review_theme_page

  ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isSender,
    this.senderName,
    this.avatarUrl,
    this.previewTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment:
            isSender ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isSender) _buildAvatar(),
          if (!isSender) 8.sizedWidth,
          if (isSender) const Spacer(flex: 2),
          Flexible(
            flex: 5,
            child: Column(
              crossAxisAlignment:
                  isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isSender ? 'You' : (senderName ?? ''),
                      style: context.appStyle.display10Bold.copyWith(
                        color: AppColor.black.withOpacity(0.6),
                      ),
                    ),
                    4.sizedWidth,
                    Text(
                      time,
                      style: context.appStyle.display10Regular.copyWith(
                        color: AppColor.coolgray40,
                      ),
                    ),
                  ],
                ),
                4.sizedHeight,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: _getBubbleColor(),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(isSender ? 16.0 : 4.0),
                      topRight: Radius.circular(isSender ? 4.0 : 16.0),
                      bottomLeft: const Radius.circular(16.0),
                      bottomRight: const Radius.circular(16.0),
                    ),
                  ),
                  child: Text(
                    message,
                    style: context.appStyle.display14Regular.copyWith(
                      color: _getTextColor(),
                    ),
                  ),
                ),
                4.sizedHeight,
              ],
            ),
          ),
          if (!isSender) const Spacer(flex: 2),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.coolgray10,
        image:
            avatarUrl != null
                ? DecorationImage(
                  image: AssetImage(avatarUrl!),
                  fit: BoxFit.cover,
                )
                : null,
      ),
      child:
          avatarUrl == null
              ? Icon(Icons.person, size: 18, color: AppColor.coolgray40)
              : null,
    );
  }

  Color _getBubbleColor() {
    if (previewTheme != null) {
      // Preview mode - use preview theme colors from ThemeConfig
      final config = ThemeConfig.getConfig(previewTheme!);
      return isSender
          ? config.primaryMessageColor
          : config.secondaryMessageColor;
    }
    // Normal mode - use saved theme from service
    final themeService = locator<ThemeService>();
    return isSender
        ? themeService.getSenderBubbleColor()
        : themeService.getReceiverBubbleColor();
  }

  Color _getTextColor() {
    if (previewTheme != null) {
      // Preview mode - use preview theme colors from ThemeConfig
      final config = ThemeConfig.getConfig(previewTheme!);
      return isSender ? config.primaryTextColor : config.secondaryTextColor;
    }
    // Normal mode - use saved theme from service
    final themeService = locator<ThemeService>();
    return isSender
        ? themeService.getSenderTextColor()
        : themeService.getReceiverTextColor();
  }
}
