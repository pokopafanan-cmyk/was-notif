import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:test_notification/service/notification_service.dart';
import 'firebase_options.dart';
import 'frontend/screens/notification_screen.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation globale de Firebase avec les options générées pour ta plateforme
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Instanciation et initialisation de notre service de notifications push
  final NotificationService notificationService = NotificationService();
  await notificationService.initNotifications();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FCM Test Mission',
      debugShowCheckedModeBanner: false,
      navigatorKey: NotificationService.navigatorKey,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),

      home: const NotificationScreen(),
    );
  }
}