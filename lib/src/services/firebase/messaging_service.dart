import 'dart:async';
import 'dart:developer';
import 'package:letshare/src/services/firebase/notification_service.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class MessagingService {
  MessagingService._internal();

  factory MessagingService() => _instance;
  static final _instance = MessagingService._internal();

  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final _notificationService = locator<NotificationService>();

  Future<void> initialize() async {
    try {
      await messaging.setForegroundNotificationPresentationOptions(
        badge: true,
        sound: true,
      );

      NotificationSettings settings = await messaging.requestPermission();

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        try {
          String? newToken = await messaging.getToken();
          log('[FCM 🔔] Token: $newToken');
                } catch (e) {
          log('[FCM 🔔] getToken error: $e');
        }

        try {
          RemoteMessage? message = await messaging.getInitialMessage();
          if (message != null) {
            log('[FCM 🔔] initialMessage: ${message.data}');
            _notificationService.onMessageOpenedApp(message);
          }
        } catch (e) {
          log('[FCM 🔔] getInitialMessage error: $e');
        }

        FirebaseMessaging.onMessage.listen(_notificationService.onMessage);
        FirebaseMessaging.onMessageOpenedApp.listen(
          _notificationService.onMessageOpenedApp,
        );
      } else {
        log('[FCM 🔔] Permission not granted');
      }
    } catch (e) {
      log('[FCM 🔔] initialize error: $e');
    }
  }

  Future<String?> get getDeviceToken async {
    try {
      return await messaging.getToken();
    } catch (e) {
      log('[FCM 🔔] getDeviceToken error: $e');
      return null;
    }
  }

  Future<void> get deleteDeviceToken async {
    try {
      await messaging.deleteToken();
      log('[FCM 🔔] Token deleted');
    } catch (e) {
      log('[FCM 🔔] deleteDeviceToken error: $e');
    }
  }
}
