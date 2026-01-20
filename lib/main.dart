import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_project/core/services/firebase_local_notification_service.dart';
import 'package:firebase_project/core/services/firebase_notification_service.dart';
import 'package:firebase_project/views/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FirebaseLocalNotificationService.initialize();
  FirebaseMessaging.onBackgroundMessage(NotificationService.backgroundHandler);
  await FirebaseAuth.instance.signInAnonymously();
  await FirebaseAppCheck.instance.activate(providerAndroid: AndroidDebugProvider());
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)), home: NotificationView());
  }
}
