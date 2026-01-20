import 'package:firebase_project/core/services/firebase_notification_service.dart';
import 'package:firebase_project/repositories/notification_repository.dart';
import 'package:firebase_project/viewmodels/notification/notification_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationServiceProvider = Provider((ref) => NotificationService());

final notificationRepositoryProvider = Provider((ref) => NotificationRepository(ref.read(notificationServiceProvider)));

final notificationViewModelProvider = AsyncNotifierProvider<NotificationViewModel, String?>(NotificationViewModel.new);
