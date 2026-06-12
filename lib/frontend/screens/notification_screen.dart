import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/my_texte.dart';
import '../widgets/permission_card.dart';
import '../widgets/token_display_card.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  String _permissionStatus = "Vérification...";
  String? _fcmToken;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkConfiguration();
  }

  Future<void> _checkConfiguration() async {
    NotificationSettings settings =
    await FirebaseMessaging.instance.getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      String? token = await FirebaseMessaging.instance.getToken();
      setState(() {
        _permissionStatus = "Accordée";
        _fcmToken = token;
        _isLoading = false;
      });
    } else {
      setState(() {
        _permissionStatus = "Refusée";
        _isLoading = false;
      });
    }
  }

  void _copyTokenToClipboard() {
    if (_fcmToken != null) {
      Clipboard.setData(ClipboardData(text: _fcmToken!));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white, size: 20),
              SizedBox(width: 10),
              AppText(text: "Token copié avec succès !",)
            ],
          ),
          backgroundColor: Colors.blue.shade900,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(

        title: AppText(
          text: 'FCM Security Audit',
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 20,
        ),

        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: _isLoading ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PermissionStatusCard(permissionStatus: _permissionStatus),
            const SizedBox(height: 24),
            TokenDisplayCard(
              fcmToken: _fcmToken,
              onCopyPressed: _copyTokenToClipboard,
            ),
          ],
        ),
      ),
    );
  }
}