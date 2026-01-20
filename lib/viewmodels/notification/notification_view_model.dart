import 'dart:async';

import 'package:firebase_project/viewmodels/notification/notification_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationViewModel extends AsyncNotifier<String?> {
  @override
  FutureOr<String?> build() async {
    final repo = ref.read(notificationRepositoryProvider);
    await repo.initNotification();
    return await repo.fetchToken();
  }
}
