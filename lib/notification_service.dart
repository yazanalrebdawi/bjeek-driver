import 'package:driver_app/src/core/utils/prints.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'firebase_options.dart';

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
  AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for important notifications',
    importance: Importance.high,
  );

  bool _initialized = false;

  /// ================= INITIALIZE =================
  Future<void> initialize() async {
    if (_initialized) return;

    await _requestPermission();
    await _initLocalNotifications();
    await _setupMessageHandlers();

    _initialized = true;
  }

  /// ================= PERMISSIONS =================
  Future<void> _requestPermission() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  /// ================= LOCAL NOTIFICATIONS =================
  Future<void> _initLocalNotifications() async {
    const androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(settings);

    await _localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_androidChannel);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  /// ================= HANDLERS =================
  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen(showNotification);

    FirebaseMessaging.onMessageOpenedApp.listen(_handleNavigation);

    final message = await _messaging.getInitialMessage();
    if (message != null) {
      _handleNavigation(message);
    }
  }

  /// ================= SHOW NOTIFICATION =================
  Future<void> showNotification(RemoteMessage message) async {
    if (kIsWeb) return;

    final notification = message.notification;
    final title = notification?.title ?? message.data['title'];
    final body = notification?.body ?? message.data['body'];

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: message.data.toString(),
    );
  }

  /// ================= BACKGROUND =================
  Future<void> handleBackgroundMessage(RemoteMessage message) async {
    await _initLocalNotifications();
    await showNotification(message);
  }

  /// ================= NAVIGATION =================
  void _handleNavigation(RemoteMessage message) {
    final type = message.data['NotificationType'];

    if (type == '1') {
      // Navigate to TripDetailsPage
    } else if (type == '2') {
      // Navigate to NotificationsPage
    }
  }

  /// ================= FCM TOKEN =================
  Future<String?> getFcmToken() async {
    final token = await _messaging.getToken();
    return token;
  }
}


@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.instance.handleBackgroundMessage(message);
}



