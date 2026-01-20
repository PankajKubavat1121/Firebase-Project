import 'package:firebase_project/core/services/firebase_notification_service.dart';

class NotificationRepository {
  final NotificationService _service;

  NotificationRepository(this._service);

  Future<void> initNotification() async {
    await _service.requestPermission();
    _service.listenForeground();
  }

  Future<String?> fetchToken() async {
    return await _service.getToken();
  }
}
