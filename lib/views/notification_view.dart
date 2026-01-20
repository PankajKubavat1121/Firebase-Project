import 'package:firebase_project/viewmodels/notification/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationView extends ConsumerWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokenAsync = ref.watch(notificationViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("FCM + Riverpod")),
      body: Center(
        child: tokenAsync.when(
          data: (token) => SelectableText(token ?? "No token", textAlign: TextAlign.center),
          error: (error, _) => Text("Error: $error"),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
