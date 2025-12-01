import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/models/chat_message_model.dart';
import 'package:letshare/src/models/typing_indicator_model.dart';
import 'package:letshare/src/services/socket/socket_service.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/locator.dart';

class ChatMessage {
  final String id;
  final String message;
  final String time;
  final bool isSender;
  final String? senderName;
  final String? avatarUrl;

  ChatMessage({
    required this.id,
    required this.message,
    required this.time,
    required this.isSender,
    this.senderName,
    this.avatarUrl,
  });
}

class ChatVm extends BaseViewModel {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final _socketService = locator<SocketService>();

  List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => _messages;

  bool _isTyping = false;
  bool get isTyping => _isTyping;

  String _chatId = '';
  String get chatId => _chatId;

  String _chatTitle = '';
  String get chatTitle => _chatTitle;

  String? _chatAvatar;
  String? get chatAvatar => _chatAvatar;

  bool _isConnected = false;
  bool get isConnected => _isConnected;

  Timer? _typingTimer;
  String? _currentUserId;

  @override
  void onInit() {
    _currentUserId = prefs.appUser?.id?.toString();
    _setupSocketListeners();
    _connectSocket();
    notifyListeners();
  }

  void _setupSocketListeners() {
    // Listen for new messages
    _socketService.onMessageReceived = (ChatMessageModel message) {
      log('[ChatVm] Message received: ${message.message}');

      // Only add if it's for this group
      if (message.groupId == _chatId) {
        final chatMessage = ChatMessage(
          id: message.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
          message: message.message ?? '',
          time: _formatTime(
            DateTime.tryParse(message.createdAt ?? '') ?? DateTime.now(),
          ),
          isSender: message.senderId == _currentUserId,
          senderName: message.senderName,
          avatarUrl: message.senderAvatar,
        );

        _messages.add(chatMessage);
        notifyListeners();
        _scrollToBottom();
      }
    };

    // Listen for typing status
    _socketService.onTypingStatusChanged = (TypingIndicatorModel typing) {
      if (typing.groupId == _chatId && typing.userId != _currentUserId) {
        _isTyping = typing.isTyping ?? false;
        notifyListeners();
      }
    };

    // Listen for connection status
    _socketService.onConnectionChanged = (bool connected) {
      _isConnected = connected;
      log('[ChatVm] Connection status: $connected');

      if (connected && _chatId.isNotEmpty) {
        // Rejoin group if reconnected
        _socketService.joinGroup(_chatId);
        _loadMessageHistory();
      }

      notifyListeners();
    };
  }

  Future<void> _connectSocket() async {
    if (!_socketService.isConnected) {
      await _socketService.connect();
    }
  }

  void initChat({
    required String chatId,
    required String title,
    String? avatar,
  }) {
    _chatId = chatId;
    _chatTitle = title;
    _chatAvatar = avatar;

    // Set active chat theme
    locator<ThemeService>().setActiveChatId(chatId);

    // Join the group chat room
    if (_socketService.isConnected) {
      _socketService.joinGroup(chatId);
      _loadMessageHistory();
    } else {
      // Connect and then join
      _connectSocket().then((_) {
        if (_socketService.isConnected) {
          _socketService.joinGroup(chatId);
          _loadMessageHistory();
        }
      });
    }

    notifyListeners();
  }

  void _loadMessageHistory() {
    // Request message history from server
    _socketService.getMessageHistory(groupId: _chatId, page: 1, limit: 50);
  }

  void refreshTheme() {
    // Reload theme from preferences and trigger rebuild
    locator<ThemeService>().reloadActiveTheme();
    notifyListeners();
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;

    if (!_socketService.isConnected) {
      onShowError?.call('Not connected to server');
      return;
    }

    // Send message via socket
    _socketService.sendMessage(
      groupId: _chatId,
      message: text,
      messageType: 'text',
    );

    // Add to local list optimistically
    final newMessage = ChatMessage(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      message: text,
      time: _formatTime(DateTime.now()),
      isSender: true,
    );

    _messages.add(newMessage);
    messageController.clear();
    notifyListeners();

    // Stop typing indicator
    _sendTypingStatus(false);
    _typingTimer?.cancel();

    // Scroll to bottom
    _scrollToBottom();
  }

  void onMessageChanged(String text) {
    if (text.trim().isNotEmpty) {
      _sendTypingStatus(true);

      // Reset typing timer
      _typingTimer?.cancel();
      _typingTimer = Timer(const Duration(seconds: 2), () {
        _sendTypingStatus(false);
      });
    } else {
      _sendTypingStatus(false);
      _typingTimer?.cancel();
    }
  }

  void _sendTypingStatus(bool isTyping) {
    if (_socketService.isConnected && _chatId.isNotEmpty) {
      _socketService.sendTypingStatus(groupId: _chatId, isTyping: isTyping);
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatTime(DateTime time) {
    final hour = time.hour > 12 ? time.hour - 12 : time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'pm' : 'am';
    return '$hour:$minute$period';
  }

  void onBackPressed() {
    // Leave the group chat room
    if (_chatId.isNotEmpty) {
      _socketService.leaveGroup(_chatId);
    }
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    _typingTimer?.cancel();

    // Leave group when disposing
    if (_chatId.isNotEmpty) {
      _socketService.leaveGroup(_chatId);
    }

    // Clear socket callbacks for this chat
    _socketService.onMessageReceived = null;
    _socketService.onTypingStatusChanged = null;

    super.dispose();
  }
}
