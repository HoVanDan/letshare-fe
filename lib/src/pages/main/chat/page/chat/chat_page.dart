import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/chat/page/chat/chat_vm.dart';
import 'package:letshare/src/pages/main/chat/page/chat_setting/chat_setting_page.dart';
import 'package:letshare/src/pages/main/chat/page/chat/widgets/chat_bubble.dart';
import 'package:letshare/src/pages/main/chat/page/chat/widgets/typing_indicator.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/locator.dart';

@RoutePage()
class ChatPage extends StatefulWidget {
  final String chatId; // Unique chat ID
  final String chatTitle;
  final String? chatAvatar;

  const ChatPage({
    super.key,
    @PathParam('chatId') required this.chatId,
    @PathParam('title') this.chatTitle = 'Green Hearts Communi...',
    this.chatAvatar,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> with MixinBasePage<ChatVm> {
  @override
  Widget build(BuildContext context) {
    final themeService = locator<ThemeService>();

    return builder(
      () => AnimatedBuilder(
        animation: themeService,
        builder: (context, child) {
          return Scaffold(
            backgroundColor: themeService.getBackgroundColor(),
            body: Column(
              children: [
                _buildHeader(context, themeService),
                _buildDateDivider(context, themeService),
                Expanded(child: _buildMessagesList(context)),
                _buildInputArea(context, themeService),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ThemeService themeService) {
    return Container(
      color: themeService.getHeaderBackgroundColor(),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              AppCircleButton(
                AppAsset.icons.icArrowLeft,
                onPressed: () => context.maybePop(),
                iconColor: themeService.getHeaderTextColor(),
                size: 24,
              ),
              12.sizedWidth,
              _buildChatAvatar(),
              12.sizedWidth,
              Expanded(
                child: Text(
                  provider.chatTitle.isNotEmpty
                      ? provider.chatTitle
                      : widget.chatTitle,
                  style: context.appStyle.display16Bold.copyWith(
                    color: themeService.getHeaderTextColor(),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              AppCircleButton(
                AppAsset.icons.icMore,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    barrierColor: Colors.black.withOpacity(0.5),
                    useSafeArea: false,
                    constraints: const BoxConstraints(
                      minWidth: double.infinity,
                    ),
                    builder:
                        (context) => DraggableScrollableSheet(
                          initialChildSize: 1,
                          minChildSize: 0.5,
                          maxChildSize: 1,
                          builder:
                              (context, scrollController) => ChatSettingPage(
                                chatId: provider.chatId,
                                chatTitle:
                                    provider.chatTitle.isNotEmpty
                                        ? provider.chatTitle
                                        : widget.chatTitle,
                                chatAvatar:
                                    provider.chatAvatar ?? widget.chatAvatar,
                              ),
                        ),
                  ).then((_) {
                    provider.refreshTheme();
                  });
                },
                iconColor: themeService.getHeaderTextColor(),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatAvatar() {
    final themeService = locator<ThemeService>();
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: themeService.getBorderColor(),
        image:
            provider.chatAvatar != null || widget.chatAvatar != null
                ? DecorationImage(
                  image: AssetImage(
                    provider.chatAvatar ?? widget.chatAvatar ?? '',
                  ),
                  fit: BoxFit.cover,
                )
                : null,
      ),
      child:
          provider.chatAvatar == null && widget.chatAvatar == null
              ? Icon(
                Icons.group,
                color: themeService.getHintTextColor(),
                size: 24,
              )
              : null,
    );
  }

  Widget _buildDateDivider(BuildContext context, ThemeService themeService) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          decoration: BoxDecoration(
            color: themeService.getDividerBackgroundColor(),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Text(
            '10 Aug 2025',
            style: context.appStyle.display12Regular.copyWith(
              color: themeService.getDividerTextColor(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessagesList(BuildContext context) {
    return ListView.builder(
      controller: provider.scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      itemCount: provider.messages.length + (provider.isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.messages.length && provider.isTyping) {
          return TypingIndicator(
            userName: 'Brandon Geidt',
            avatarUrl: 'assets/images/avatar2.jpg',
          );
        }

        final message = provider.messages[index];
        return ChatBubble(
          message: message.message,
          time: message.time,
          isSender: message.isSender,
          senderName: message.senderName,
          avatarUrl: message.avatarUrl,
        );
      },
    );
  }

  Widget _buildInputArea(BuildContext context, ThemeService themeService) {
    return Container(
      padding: EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        top: 12.0,
        bottom: context.padding.bottom + 12.0,
      ),
      decoration: BoxDecoration(
        color: themeService.getHeaderBackgroundColor(),
        border: Border(
          top: BorderSide(color: themeService.getBorderColor(), width: 1.0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: themeService.getInputBackgroundColor(),
                borderRadius: BorderRadius.circular(24.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: provider.messageController,
                      decoration: InputDecoration(
                        hintText: 'Input',
                        hintStyle: context.appStyle.display14Regular.copyWith(
                          color: themeService.getHintTextColor(),
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                        ),
                      ),
                      style: context.appStyle.display14Regular.copyWith(
                        color: themeService.getHeaderTextColor(),
                      ),
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => provider.sendMessage(),
                      onChanged: provider.onMessageChanged,
                    ),
                  ),
                ],
              ),
            ),
          ),
          12.sizedWidth,
          GestureDetector(
            onTap: provider.sendMessage,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: themeService.getSendButtonColor(),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.send,
                color: themeService.getHeaderTextColor(),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  ChatVm create() => ChatVm();

  @override
  void initialise(BuildContext context) {
    provider.initChat(
      chatId: widget.chatId,
      title: widget.chatTitle,
      avatar: widget.chatAvatar,
    );
  }
}
