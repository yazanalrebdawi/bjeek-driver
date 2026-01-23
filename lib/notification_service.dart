import 'package:driver_app/src/core/utils/prints.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationService.instance.setupNotifications();
  await NotificationService.instance.showNotification(message);
}

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();
  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationsInitialized = false;
  AndroidNotificationChannel channel = const AndroidNotificationChannel(
    '1234',
    'Android Channel',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  Future<void> initialize() async {
    await _requestPermission();
    await _setupMessageHandlers();
    try {
      final token = await _messaging.getToken();
      printBlue('fcmToken is $token');
      // Mypref.setUserFCMToken(token.toString());
      // await CacheHelper.setFcmToken(token.toString());
      // _messaging.subscribeToTopic('all');
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    } catch (e) {
      printRed('==== error is $e =====');
    }

  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    print('Permission status: ${settings.authorizationStatus}');
  }

  Future<void> setupNotifications() async {
    if (_isFlutterLocalNotificationsInitialized) return;

    await _localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    const initializationSettingAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSettingIos = DarwinInitializationSettings();

    const initializeSetting = InitializationSettings(
      android: initializationSettingAndroid,
      iOS: initializationSettingIos,
    );

    _localNotifications.initialize(
      initializeSetting,
      onDidReceiveNotificationResponse: (details) {},
      onDidReceiveBackgroundNotificationResponse: (details) {},
    );

    _isFlutterLocalNotificationsInitialized = true;
  }

  Future<void> showNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    printBlue('data is ${message.data}');
    printBlue('message body is ${message.notification?.body}');
    printBlue('message title is ${message.notification?.title}');
    if (notification != null && android != null && !kIsWeb) {
      _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(channel.id, channel.name,
              channelDescription: channel.description,
              icon: '@mipmap/ic_launcher',
              priority: Priority.max,
              importance: Importance.high),
          iOS: const DarwinNotificationDetails(
              presentAlert: true, presentBadge: true, presentSound: true),
        ),
        payload: message.data.toString(),
      );
    }
  }

  Future<void> _setupMessageHandlers() async {
    // here in foreground
    FirebaseMessaging.onMessage.listen((message) {
      printBlue('message listen $message');
      showNotification(message);

      // if(message.data['NotificationType'] == "2") {
      //   to(NavigationService.navigatorKey.currentContext!, const NotificationsPage(),);
      //   printGreen("here navigation");
      // }
    });

    // here when my app is working in background
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleBackgroundMessage(initialMessage);
    }
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    print('here handle background message');
    if(message.data['NotificationType'] == '2') {
      // to(NavigationService.navigatorKey.currentContext!, const NotificationsPage(),);
      // printGreen('here navigation');
    }
    if(message.data['NotificationType'] == '1') {
      // to(NavigationService.navigatorKey.currentContext!,  TripDetailsPage(id: message.data['TripId']),);
      // printBlue('here navigation');
    }
  }
}
