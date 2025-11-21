import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class PushService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static Future<void> init() async {
    // Ask for permissions (especially for iOS)
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('Notification permission: ${settings.authorizationStatus}');

    // APNs token (iOS) – optional
    String? apnsToken = await _messaging.getAPNSToken();
    debugPrint('APNs token: $apnsToken');

    // Firebase Cloud Messaging token
    String? fcmToken = await _messaging.getToken();
    debugPrint('FCM Token: $fcmToken');
    _messaging.onTokenRefresh.listen((newToken) {
      debugPrint('FCM Token refreshed: $newToken');
    });

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground message: ${message.messageId}');
      debugPrint('Message data: ${message.data}');
      if (message.notification != null) {
        debugPrint('Notification: ${message.notification}');
      }
    });

    // When the app is opened from a notification (background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Opened app from notification: ${message.data}');
    });

    // When app was terminated and opened by tapping a notification
    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      debugPrint('Initial message: ${initialMessage.data}');
    
  }

  @pragma('vm:entry-point')
   Future<void> backgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp();
    debugPrint('Background message: ${message.messageId}');
    
  }
}
}
