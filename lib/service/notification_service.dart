import 'dart:developer' as developer;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../frontend/screens/notify_detail_screen.dart';


class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  // Clé globale pour gérer la navigation sans avoir besoin du BuildContext
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<void> initNotifications() async {
    // 1. Demande de permission
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      developer.log('Permission accordée.', name: 'ZALISSA');

      // Récupération du Token
      String? token = await _fcm.getToken();
      if (token != null) {
        developer.log('==================================================', name: 'ZALISSA');
        developer.log('TOKEN FCM : $token', name: 'ZALISSA');
        developer.log('==================================================', name: 'ZALISSA');
      }

      // 2. Configuration de la redirection au CLIC
      _setupNotificationClicks();

    } else {
      developer.log('Permission refusée.', name: 'ZALISSA');
    }
  }

  // Gestion des clics sur les notifications
  void _setupNotificationClicks() {
    // CAS 1 : L'application était en arrière-plan (Background) et l'utilisateur clique sur la notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessageRedirection(message);
    });

    // CAS 2 : L'application était complètement fermée (Terminated) et la notification l'a ouverte
    _fcm.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        _handleMessageRedirection(message);
      }
    });
  }

  // Logique de redirection vers l'écran de détail
  void _handleMessageRedirection(RemoteMessage message) {
    developer.log('Clic détecté sur la notification !', name: 'ZALISSA');

    // On extrait les données personnalisées envoyées par le serveur Node.js
    String title = message.data['title'] ?? message.notification?.title ?? "Notification";
    String body = message.data['body'] ?? message.notification?.body ?? "Pas de contenu";
    String screen = message.data['screen'] ?? "";

    // Si le serveur a dit d'aller sur l'écran "detail", on redirige
    if (screen == "detail") {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) => NotifyDetailScreen(title: title, body: body),
        ),
      );
    }
  }
}