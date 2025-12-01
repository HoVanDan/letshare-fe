// import 'dart:developer';
// import 'package:socket_io_client/socket_io_client.dart' as IO;
// import 'package:letshare/src/constants/app_base_url.dart';
// import 'package:letshare/src/models/chat_message_model.dart';
// import 'package:letshare/src/models/chat_group_model.dart';
// import 'package:letshare/src/models/typing_indicator_model.dart';
// import 'package:letshare/src/services/local/share_prefs.dart';
// import 'package:letshare/src/utils/locator.dart';

// /// Service to handle Socket.IO connections for real-time chat
// class SocketService {
//   IO.Socket? _socket;
//   final _prefs = locator<SharedPrefs>();

//   // Callbacks
//   Function(ChatMessageModel message)? onMessageReceived;
//   Function(ChatGroupModel group)? onGroupUpdated;
//   Function(TypingIndicatorModel typing)? onTypingStatusChanged;
//   Function(String groupId)? onUserJoinedGroup;
//   Function(String groupId)? onUserLeftGroup;
//   Function(bool connected)? onConnectionChanged;

//   bool get isConnected => _socket?.connected ?? false;

//   /// Initialize socket connection
//   Future<void> connect() async {
//     if (_socket?.connected ?? false) {
//       log('[SocketService] Already connected');
//       return;
//     }

//     try {
//       final token = _prefs.accessToken;
//       if (token == null || token.isEmpty) {
//         log('[SocketService] No access token available');
//         return;
//       }

//       log('[SocketService] Connecting to ${AppBaseUrl.socketUrl}');

//       _socket = IO.io(
//         AppBaseUrl.socketUrl,
//         IO.OptionBuilder()
//             .setTransports(['websocket'])
//             .enableAutoConnect()
//             .enableReconnection()
//             .setReconnectionAttempts(5)
//             .setReconnectionDelay(1000)
//             .setReconnectionDelayMax(5000)
//             .setExtraHeaders({'Authorization': 'Bearer $token'})
//             .build(),
//       );

//       _setupEventListeners();

//       _socket?.connect();
//     } catch (e) {
//       log('[SocketService] Connection error: $e');
//     }
//   }

//   /// Setup event listeners
//   void _setupEventListeners() {
//     _socket?.onConnect((_) {
//       log('[SocketService] Connected to server');
//       onConnectionChanged?.call(true);
//     });

//     _socket?.onDisconnect((_) {
//       log('[SocketService] Disconnected from server');
//       onConnectionChanged?.call(false);
//     });

//     _socket?.onConnectError((data) {
//       log('[SocketService] Connection error: $data');
//       onConnectionChanged?.call(false);
//     });

//     _socket?.onError((data) {
//       log('[SocketService] Error: $data');
//     });

//     // Chat message events
//     _socket?.on('message:new', (data) {
//       log('[SocketService] New message received: $data');
//       try {
//         final message = ChatMessageModel.fromJson(data as Map<String, dynamic>);
//         onMessageReceived?.call(message);
//       } catch (e) {
//         log('[SocketService] Error parsing message: $e');
//       }
//     });

//     // Typing indicator events
//     _socket?.on('typing:status', (data) {
//       log('[SocketService] Typing status: $data');
//       try {
//         final typing = TypingIndicatorModel.fromJson(
//           data as Map<String, dynamic>,
//         );
//         onTypingStatusChanged?.call(typing);
//       } catch (e) {
//         log('[SocketService] Error parsing typing status: $e');
//       }
//     });

//     // Group events
//     _socket?.on('group:updated', (data) {
//       log('[SocketService] Group updated: $data');
//       try {
//         final group = ChatGroupModel.fromJson(data as Map<String, dynamic>);
//         onGroupUpdated?.call(group);
//       } catch (e) {
//         log('[SocketService] Error parsing group update: $e');
//       }
//     });

//     _socket?.on('group:user_joined', (data) {
//       log('[SocketService] User joined group: $data');
//       if (data is Map && data['groupId'] != null) {
//         onUserJoinedGroup?.call(data['groupId'] as String);
//       }
//     });

//     _socket?.on('group:user_left', (data) {
//       log('[SocketService] User left group: $data');
//       if (data is Map && data['groupId'] != null) {
//         onUserLeftGroup?.call(data['groupId'] as String);
//       }
//     });
//   }

//   /// Join a chat group
//   void joinGroup(String groupId) {
//     if (!isConnected) {
//       log('[SocketService] Not connected, cannot join group');
//       return;
//     }

//     log('[SocketService] Joining group: $groupId');
//     _socket?.emit('group:join', {'groupId': groupId});
//   }

//   /// Leave a chat group
//   void leaveGroup(String groupId) {
//     if (!isConnected) {
//       log('[SocketService] Not connected, cannot leave group');
//       return;
//     }

//     log('[SocketService] Leaving group: $groupId');
//     _socket?.emit('group:leave', {'groupId': groupId});
//   }

//   /// Send a message to a group
//   void sendMessage({
//     required String groupId,
//     required String message,
//     String messageType = 'text',
//     List<String>? attachments,
//   }) {
//     if (!isConnected) {
//       log('[SocketService] Not connected, cannot send message');
//       return;
//     }

//     final messageData = {
//       'groupId': groupId,
//       'message': message,
//       'messageType': messageType,
//       if (attachments != null && attachments.isNotEmpty)
//         'attachments': attachments,
//       'createdAt': DateTime.now().toIso8601String(),
//     };

//     log('[SocketService] Sending message: $messageData');
//     _socket?.emit('message:send', messageData);
//   }

//   /// Send typing status
//   void sendTypingStatus({required String groupId, required bool isTyping}) {
//     if (!isConnected) {
//       return;
//     }

//     _socket?.emit('typing:status', {'groupId': groupId, 'isTyping': isTyping});
//   }

//   /// Mark messages as read
//   void markAsRead({required String groupId, required List<String> messageIds}) {
//     if (!isConnected) {
//       return;
//     }

//     _socket?.emit('message:read', {
//       'groupId': groupId,
//       'messageIds': messageIds,
//     });
//   }

//   /// Get message history for a group
//   void getMessageHistory({
//     required String groupId,
//     int page = 1,
//     int limit = 50,
//   }) {
//     if (!isConnected) {
//       log('[SocketService] Not connected, cannot get history');
//       return;
//     }

//     log('[SocketService] Getting message history for group: $groupId');
//     _socket?.emit('message:history', {
//       'groupId': groupId,
//       'page': page,
//       'limit': limit,
//     });
//   }

//   /// Disconnect from socket
//   void disconnect() {
//     log('[SocketService] Disconnecting...');
//     _socket?.disconnect();
//     _socket?.dispose();
//     _socket = null;
//     onConnectionChanged?.call(false);
//   }

//   /// Dispose and clean up
//   void dispose() {
//     disconnect();
//     onMessageReceived = null;
//     onGroupUpdated = null;
//     onTypingStatusChanged = null;
//     onUserJoinedGroup = null;
//     onUserLeftGroup = null;
//     onConnectionChanged = null;
//   }
// }

// lib/src/services/socket/socket_service.dart
import 'dart:async';
import 'dart:developer';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:letshare/src/constants/app_base_url.dart';
import 'package:letshare/src/models/chat_message_model.dart';
import 'package:letshare/src/models/chat_group_model.dart';
import 'package:letshare/src/models/typing_indicator_model.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/utils/locator.dart';

class SocketService {
  IO.Socket? _socket;
  final _prefs = locator<SharedPrefs>();

  // Callbacks
  Function(ChatMessageModel message)? onMessageReceived;
  Function(ChatGroupModel group)? onGroupUpdated;
  Function(TypingIndicatorModel typing)? onTypingStatusChanged;
  Function(String groupId)? onUserJoinedGroup;
  Function(String groupId)? onUserLeftGroup;
  Function(bool connected)? onConnectionChanged;

  bool get isConnected => _socket?.connected ?? false;

  Future<void> connect() async {
    if (_socket?.connected ?? false) {
      log('[SocketService] Already connected');
      return;
    }

    try {
      final token = _prefs.accessToken;
      if (token == null || token.isEmpty) {
        log('[SocketService] No access token available');
        return;
      }

      // IMPORTANT:
      // AppBaseUrl.socketUrl must include namespace "/socket" and use http:// or https://
      // Example for local Android emulator: "http://10.0.2.2:3001/socket"
      log('[SocketService] Connecting to ${AppBaseUrl.socketUrl}');

      _socket = IO.io(
        AppBaseUrl.socketUrl,
        IO.OptionBuilder()
            .setTransports(['websocket'])
            .enableReconnection()
            .setReconnectionAttempts(9999)
            .setReconnectionDelay(1500)
            // .setExtraHeaders({'Authorization': 'Bearer $token'})
            .setExtraHeaders({'Authorization': token})
            .enableForceNew()
            .build(),
      );

      _setupEventListeners();

      _socket?.connect();
    } catch (e) {
      log('[SocketService] Connection error: $e');
    }
  }

  void _setupEventListeners() {
    _socket?.onConnect((_) {
      log('[SocketService] Connected to server (${_socket?.id})');
      onConnectionChanged?.call(true);
    });

    _socket?.onDisconnect((reason) {
      log('[SocketService] Disconnected: $reason');
      onConnectionChanged?.call(false);
    });

    _socket?.onConnectError((data) {
      log('[SocketService] Connect error: $data');
      onConnectionChanged?.call(false);
    });

    _socket?.onError((data) {
      log('[SocketService] Socket error: $data');
    });

    // Server-side new message event (backend uses 'receive_message')
    _socket?.on('receive_message', (data) {
      log('[SocketService] receive_message: $data');
      try {
        final mapped = _mapServerMessageToClient(data);
        final message = ChatMessageModel.fromJson(mapped);
        onMessageReceived?.call(message);
      } catch (e) {
        log('[SocketService] Error parsing receive_message: $e');
      }
    });

    // Some backends emit 'new_message' to update list UI (room list). We treat it similarly.
    _socket?.on('new_message', (data) {
      log('[SocketService] new_message: $data');
      try {
        // new_message typically contains room info + last_message_info
        // Optionally map if you need group update
        if (data is Map) {
          try {
            final group = ChatGroupModel.fromJson(
              Map<String, dynamic>.from(data),
            );
            onGroupUpdated?.call(group);
          } catch (_) {
            // ignore if mapping fails
            log('[SocketService] new_message -> cannot map to ChatGroupModel');
          }
        }
        // Also if server includes last_message, pass it to onMessageReceived
        if (data is Map && data['last_message_info'] != null) {
          final mapped = _mapServerMessageToClient(data['last_message_info']);
          final message = ChatMessageModel.fromJson(mapped);
          onMessageReceived?.call(message);
        }
      } catch (e) {
        log('[SocketService] Error handling new_message: $e');
      }
    });

    // Room messages history response
    _socket?.on('room:messages:response', (data) {
      log('[SocketService] room:messages:response received');
      try {
        if (data is Map &&
            data['data'] != null &&
            data['data']['messages'] != null) {
          final List msgs = data['data']['messages'] as List;
          for (final m in msgs) {
            try {
              final mapped = _mapServerMessageToClient(m);
              final message = ChatMessageModel.fromJson(mapped);
              onMessageReceived?.call(message);
            } catch (e) {
              log('[SocketService] Error mapping history message: $e');
            }
          }
        }
      } catch (e) {
        log('[SocketService] Error handling room:messages:response: $e');
      }
    });

    _socket?.on('room:messages:error', (err) {
      log('[SocketService] room:messages:error: $err');
    });

    // Join/leave ack & notifications
    _socket?.on('join_room_ack', (data) {
      log('[SocketService] join_room_ack: $data');
      if (data is Map && (data['roomId'] != null || data['room_id'] != null)) {
        final rid = (data['roomId'] ?? data['room_id']).toString();
        onUserJoinedGroup?.call(rid);
      }
    });

    _socket?.on('joined_room', (data) {
      log('[SocketService] joined_room: $data');
      if (data is Map && data['roomId'] != null) {
        onUserJoinedGroup?.call(data['roomId']);
      }
    });

    _socket?.on('left_room', (data) {
      log('[SocketService] left_room: $data');
      if (data is Map && data['roomId'] != null) {
        onUserLeftGroup?.call(data['roomId']);
      }
    });

    // Seen updates
    _socket?.on('room:seen-update', (data) {
      log('[SocketService] room:seen-update: $data');
      // We don't have a dedicated callback for seen-update; you can extend if needed
    });

    _socket?.on('room:seen-ack', (data) {
      log('[SocketService] room:seen-ack: $data');
    });

    // Server typing broadcast (backend uses 'on_typing_message')
    _socket?.on('on_typing_message', (data) {
      log('[SocketService] on_typing_message: $data');
      try {
        final map = Map<String, dynamic>.from(data ?? {});
        final typing = TypingIndicatorModel.fromJson(
          _mapServerTypingToClient(map),
        );
        onTypingStatusChanged?.call(typing);
      } catch (e) {
        log('[SocketService] Error parsing typing event: $e');
      }
    });

    // Fallback generic events server may emit
    _socket?.onAny((event, data) {
      log('[SocketService] event: $event, data: $data');
    });
  }

  // Map server message shape to client ChatMessageModel expected shape
  Map<String, dynamic> _mapServerMessageToClient(dynamic raw) {
    if (raw is! Map) {
      try {
        return Map<String, dynamic>.from(raw);
      } catch (_) {
        return {};
      }
    }
    final Map m = Map<String, dynamic>.from(raw);

    // server fields: _id, room_id, content, createdAt or created_at, sender_id, sender_info
    final id = m['_id'] ?? m['id'] ?? m['message_id'] ?? m['messageId'];
    final roomId = m['room_id'] ?? m['roomId'] ?? m['room'];
    final content = m['content'] ?? m['message'] ?? m['body'];
    final createdAt = m['createdAt'] ?? m['created_at'] ?? m['created_at_iso'];
    final senderId = m['sender_id'] ?? m['senderId'] ?? m['from'];
    final senderInfo = m['sender_info'] ?? m['sender'] ?? {};
    final senderName =
        (senderInfo is Map)
            ? (senderInfo['full_name'] ??
                senderInfo['user_name'] ??
                senderInfo['name'])
            : null;
    final senderAvatar =
        (senderInfo is Map)
            ? (senderInfo['avatar'] ?? senderInfo['avatar_url'])
            : null;

    return {
      'id': id?.toString(),
      'groupId': roomId?.toString(),
      'message': content,
      'createdAt': createdAt?.toString() ?? DateTime.now().toIso8601String(),
      'senderId': senderId?.toString(),
      'senderName': senderName,
      'senderAvatar': senderAvatar,
      // keep original payload for debugging if needed
      'raw': m,
    };
  }

  // Map typing payload to TypingIndicatorModel-friendly shape if needed
  Map<String, dynamic> _mapServerTypingToClient(Map<String, dynamic> m) {
    // server payload: { _id: userId, full_name, avatar, user_name, is_typing, is_no_avatar }
    // client TypingIndicatorModel might expect: { userId, userName, avatar, groupId, isTyping }
    final userId = m['_id'] ?? m['userId'] ?? m['user_id'];
    return {
      'userId': userId?.toString(),
      'userName': m['full_name'] ?? m['user_name'] ?? m['userName'],
      'avatar': m['avatar'],
      'groupId': m['room_id'] ?? m['roomId'] ?? m['groupId'],
      'isTyping': m['is_typing'] ?? m['isTyping'] ?? m['isTyping'],
    };
  }

  // --- Emits adapted to backend naming & payload ---

  /// Join a room (backend expects 'join_room' with { room_id } or {roomId})
  void joinGroup(String groupId) {
    if (!isConnected) {
      log('[SocketService] Not connected, cannot join group');
      return;
    }
    log('[SocketService] join_room -> $groupId');
    _socket?.emit('join_room', {'room_id': groupId});
  }

  /// Leave a room
  void leaveGroup(String groupId) {
    if (!isConnected) {
      log('[SocketService] Not connected, cannot leave group');
      return;
    }
    log('[SocketService] leave_room -> $groupId');
    _socket?.emit('leave_room', {'room_id': groupId});
  }

  /// Send message (backend expects 'send_message' with { room_id, content, type })
  void sendMessage({
    required String groupId,
    required String message,
    String messageType = 'TEXT',
    List<String>? attachments,
  }) {
    if (!isConnected) {
      log('[SocketService] Not connected, cannot send message');
      return;
    }

    final payload = {
      'room_id': groupId,
      'content': message,
      'type': messageType.toUpperCase(),
      if (attachments != null && attachments.isNotEmpty)
        'attachments': attachments,
    };

    log('[SocketService] send_message -> $payload');
    _socket?.emit('send_message', payload);
  }

  /// Send typing (backend expects 'typing_message' with { room_id, is_typing })
  void sendTypingStatus({required String groupId, required bool isTyping}) {
    if (!isConnected) return;
    _socket?.emit('typing_message', {
      'room_id': groupId,
      'is_typing': isTyping,
    });
  }

  /// Mark seen (backend expects 'room:seen' { roomId, messageId })
  void markAsRead({required String groupId, required List<String> messageIds}) {
    if (!isConnected) return;
    // server expects a single messageId sometimes; but we'll emit batch as array
    _socket?.emit('room:seen', {
      'roomId': groupId,
      'messageId': messageIds.isNotEmpty ? messageIds.last : null,
    });
  }

  /// Request message history (backend expects 'room:messages' { roomId, limit, before })
  void getMessageHistory({
    required String groupId,
    int page = 1,
    int limit = 50,
    String? before,
  }) {
    if (!isConnected) {
      log('[SocketService] Not connected, cannot get history');
      return;
    }
    log('[SocketService] room:messages -> $groupId');
    final payload = {
      'roomId': groupId,
      'limit': limit,
      if (before != null) 'before': before,
      if (page != null) 'page': page,
    };
    _socket?.emit('room:messages', payload);
  }

  void disconnect() {
    log('[SocketService] Disconnecting...');
    try {
      _socket?.disconnect();
      _socket?.dispose();
      _socket = null;
      onConnectionChanged?.call(false);
    } catch (e) {
      log('[SocketService] Error during disconnect: $e');
    }
  }

  void dispose() {
    disconnect();
    onMessageReceived = null;
    onGroupUpdated = null;
    onTypingStatusChanged = null;
    onUserJoinedGroup = null;
    onUserLeftGroup = null;
    onConnectionChanged = null;
  }
}
