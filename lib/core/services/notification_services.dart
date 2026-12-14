import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import 'package:http_task/firebase_options.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgrondHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPrint('Background message: ${message.messageId}');
}

class NotificationServices extends GetxService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
        'jeeb_high_importance',
        'High Importance Notifications',
        description: 'Used for important app notifications.',
        importance: Importance.high,
      );

  Future<NotificationServices> initialize() async {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgrondHandler);

    await _requestPermission();
    await _initializeLocalNotification();
    _configureForegroundMessages();
    await _configureNotificationClickHandle();

    return this;
  }

  Future<void> _requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  Future<void> _initializeLocalNotification() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _localNotifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (details) {
        debugPrint('Local notification tapped: ${details.payload}');
      },
    );

    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(_androidChannel);
  }

  void _configureForegroundMessages() {
    FirebaseMessaging.onMessage.listen((message) async {
      final notification = message.notification;

      if (notification == null) return;

      await _localNotifications.show(
        id: notification.hashCode,
        title: notification.title,
        body: notification.body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'jeeb_high_importance',
            'High Importance Notifications',
            channelDescription: 'Used for important app notifications.',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: message.data.toString(),
      );
    });
  }

  Future<void> _configureNotificationClickHandle() async {
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint('Opened from background: ${message.data}');
    });

    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      debugPrint('Opened from terminated: ${initialMessage.data}');
    }
  }

  Future<void> showLocalNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    await _localNotifications.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'jeeb_high_importance',
          'High Importance Notifications',
          channelDescription: 'Used for important app notifications.',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  Future<String?> getToken() => _messaging.getToken();
}
