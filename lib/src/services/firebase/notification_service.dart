import 'dart:convert';
import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/constants/firebase.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:rxdart/subjects.dart';

class NotificationService {
  NotificationService._internal();
  factory NotificationService() => _instance;
  static final _instance = NotificationService._internal();

  final _notificationPlugin = FlutterLocalNotificationsPlugin();
  final hasNotificationSubject = BehaviorSubject<bool?>.seeded(false);

  final AndroidNotificationChannel _channel = const AndroidNotificationChannel(
    FireBaseConfig.channelId,
    FireBaseConfig.channelName,
    description: FireBaseConfig.channelDescription,
    importance: Importance.high,
  );

  Future<void> initialize() async {
    const android = AndroidInitializationSettings("@mipmap/ic_launcher");
    final iOS = DarwinInitializationSettings();
    final settings = InitializationSettings(android: android, iOS: iOS);

    final appLaunchDetails =
        await _notificationPlugin.getNotificationAppLaunchDetails();

    await _notificationPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);

    await _notificationPlugin
        .initialize(
          settings,
          onDidReceiveNotificationResponse: (response) async {
            log("[onDidReceive] : ${response.payload}");
            _handlePayload(response.payload);
          },
        )
        .then((_) {
          log("[FCM 🔔] Setup success");
        })
        .catchError((onError) {
          log("[FCM 🔔] Setup error: $onError");
        });

    if (appLaunchDetails?.didNotificationLaunchApp ?? false) {
      log("[Notification]: Notification LaunchApp");
      _handlePayload(appLaunchDetails?.notificationResponse?.payload);
    }
  }

  Future<void> _handlePayload(String? payload) async {
    if (payload == null || payload.isEmpty) return;

    try {
      final Map<String, dynamic>? rawData = jsonDecode(payload);
      final token = locator<SharedPrefs>().accessToken;
      final appRouter = locator<AppRouter>();
      if (token != null || rawData != null) {
        appRouter.navigate(MainRoute(children: [NotificationRoute()]));
      }
    } catch (e) {
      log("[Notification] Error decoding payload: $e");
    }
  }

  Future<void> showNotification(
    RemoteNotification notification, {
    Map<String, dynamic>? data,
  }) async {
    try {
      int id = notification.hashCode;
      String title = notification.title ?? 'Notification';
      String body = notification.body ?? 'You have a new notification';
      String payload = jsonEncode(data ?? {});

      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          color: AppColor.secondary50,
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          sound: "default",
          presentAlert: false,
          presentBadge: true,
          presentSound: true,
        ),
      );

      hasNotificationSubject.sink.add(true);
      await _notificationPlugin.show(
        id,
        title,
        body,
        notificationDetails,
        payload: payload,
      );
    } catch (e) {
      log("[showNotification] error: $e");
    }
  }

  Future<void> onMessage(RemoteMessage message) async {
    log("[FCM 🔔] onMessage ${message.toMap()}");
    final notification = message.notification;
    if (notification != null) {
      showNotification(notification, data: message.data);
    }
  }

  Future<void> onBackgroundMessage(RemoteMessage message) async {
    log("[FCM 🔔] onBackgroundMessage ${message.toMap()}");
    final notification = message.notification;
    if (notification != null) {
      showNotification(notification, data: message.data);
    }
  }

  Future<void> onMessagingBackgroundHandler(RemoteMessage message) async {
    log("[Handling 📦] message: ${message.toMap()}");
    final notification = message.notification;
    if (notification != null) {
      showNotification(notification, data: message.data);
    }
  }

  Future<void> onMessageOpenedApp(RemoteMessage message) async {
    log('[FCM 🔔] onMessageOpenedApp ${message.toMap()}');
    _handlePayload(jsonEncode(message.data));
  }

  Future<int> getPendingNotificationCount() async {
    final total = await _notificationPlugin.pendingNotificationRequests();
    log("[total] notification: ${total.length}");
    return total.length;
  }

  Future<void> cancelAllNotifications() async {
    await _notificationPlugin.cancelAll();
  }
}
