import 'package:flutter/material.dart';

import '../widgets/my_texte.dart';

class NotifyDetailScreen extends StatelessWidget {

  final String title;
  final String body;

  const NotifyDetailScreen({
    super.key,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const AppText(
          text: 'Détail de la Notification',
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 18,
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade900,
        elevation: 0,

      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            Row(
              children: [
                Icon(Icons.mail_outline, color: Colors.blue.shade900, size: 22),
                const SizedBox(width: 8),
                const AppText(
                  text: "Payload Reçu",
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ],
            ),
            const SizedBox(height: 16),

            AppText(
              text: title.isNotEmpty ? title : "Sans titre",
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            const Divider(height: 32, thickness: 1),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: AppText(
                  text: body.isNotEmpty ? body : "Aucun contenu de message reçu.",
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.grey.shade800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}