import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_project/core/services/firebase_local_notification_service.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  Future<String?> getToken() async {
    String? token = await _messaging.getToken();
    print("FCM Token: $token");
    return token;
  }

  void listenForeground() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (kDebugMode) {
        print("🔔 Foreground Message: ${message.notification?.title}");
      }
      if (message.notification != null) {
        FirebaseLocalNotificationService.showNotification(title: message.notification?.title ?? "No Title", body: message.notification?.body ?? "No body");
      }
    });
  }

  static Future<void> backgroundHandler(RemoteMessage message) async {
    if (kDebugMode) {
      print("🔕 Background Message: ${message.notification?.title}");
    }
  }
}
