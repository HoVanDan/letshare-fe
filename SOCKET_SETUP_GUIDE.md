# Socket.IO Chat Setup Guide

## Tổng quan
Đã setup Socket.IO cho chức năng chat real-time với các tính năng:
- Gửi/nhận tin nhắn real-time
- Typing indicator
- Group chat (multi-user)
- Auto reconnection
- Message history

## Các file đã tạo

### 1. Models
- **`lib/src/models/chat_message_model.dart`**: Model cho tin nhắn chat
- **`lib/src/models/chat_group_model.dart`**: Model cho group chat
- **`lib/src/models/typing_indicator_model.dart`**: Model cho typing indicator

### 2. Service
- **`lib/src/services/socket/socket_service.dart`**: Service quản lý Socket.IO connection

### 3. Updated Files
- **`pubspec.yaml`**: Thêm `socket_io_client: ^2.0.3+1`
- **`lib/src/utils/locator.dart`**: Đăng ký SocketService
- **`lib/src/pages/main/chat/page/chat/chat_vm.dart`**: Tích hợp Socket.IO
- **`lib/src/pages/main/chat/list_chat_vm.dart`**: Listen real-time updates

## Cấu hình Backend

### Socket.IO Events (Backend cần implement)

#### Client → Server Events:
```javascript
// Join group chat
socket.on('group:join', { groupId: string })

// Leave group chat  
socket.on('group:leave', { groupId: string })

// Send message
socket.on('message:send', {
  groupId: string,
  message: string,
  messageType: string, // 'text', 'image', 'video', 'file'
  attachments?: string[],
  createdAt: string
})

// Typing status
socket.on('typing:status', {
  groupId: string,
  isTyping: boolean
})

// Mark as read
socket.on('message:read', {
  groupId: string,
  messageIds: string[]
})

// Get message history
socket.on('message:history', {
  groupId: string,
  page: number,
  limit: number
})
```

#### Server → Client Events:
```javascript
// New message received
socket.emit('message:new', {
  id: string,
  groupId: string,
  senderId: string,
  senderName: string,
  senderAvatar: string,
  message: string,
  messageType: string,
  attachments?: string[],
  createdAt: string,
  updatedAt: string
})

// Typing status update
socket.emit('typing:status', {
  groupId: string,
  userId: string,
  userName: string,
  userAvatar: string,
  isTyping: boolean
})

// Group updated
socket.emit('group:updated', {
  id: string,
  name: string,
  description: string,
  avatar: string,
  coverImage: string,
  memberIds: string[],
  memberCount: number,
  lastMessage: string,
  lastMessageTime: string,
  unreadCount: number,
  createdBy: string,
  createdAt: string,
  updatedAt: string
})

// User joined group
socket.emit('group:user_joined', { groupId: string })

// User left group
socket.emit('group:user_left', { groupId: string })
```

### Backend Authentication
Backend cần verify JWT token từ header:
```javascript
io.use((socket, next) => {
  const token = socket.handshake.headers.authorization?.split(' ')[1];
  // Verify token...
  next();
});
```

### Env Configuration
Thêm vào file `.env`:
```
BASE_SOCKET_URL=http://your-backend-url:port
# hoặc
BASE_SOCKET_URL=ws://your-backend-url:port
# hoặc production
BASE_SOCKET_URL=wss://your-backend-url
```

## Cách sử dụng

### Run build_runner để generate models:
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Khi Backend sẵn sàng:
1. Cập nhật `BASE_SOCKET_URL` trong file `.env`
2. Socket sẽ tự động connect khi vào màn hình chat
3. Messages sẽ được gửi/nhận real-time

## Tính năng đã implement

### ChatVm:
- ✅ Auto connect to socket khi init
- ✅ Join group khi vào chat room
- ✅ Send message real-time
- ✅ Receive message real-time
- ✅ Typing indicator (send & receive)
- ✅ Auto scroll to bottom on new message
- ✅ Leave group khi dispose
- ✅ Auto reconnect với error handling

### ListChatVm:
- ✅ Listen group updates (new messages, member changes)
- ✅ Update chat list real-time
- ✅ Connection status tracking

### SocketService:
- ✅ Singleton pattern qua GetIt
- ✅ Auto reconnection (5 attempts)
- ✅ JWT authentication via header
- ✅ Event-driven architecture
- ✅ Type-safe models with JSON serialization
- ✅ Error handling & logging
- ✅ Callback-based API

## Testing

Để test khi chưa có backend:
1. Code đã sẵn sàng, chỉ cần backend implement các events
2. Có thể dùng mock server hoặc socket.io test server
3. Check logs trong console với tag `[SocketService]`

## Notes

- Socket tự động reconnect khi mất kết nối
- Typing indicator tự động tắt sau 2 giây
- Messages được lưu local optimistically (hiển thị ngay, sau đó sync với server)
- Cần generate JSON serialization code cho các models
- User ID được lấy từ `prefs.appUser?.id`
