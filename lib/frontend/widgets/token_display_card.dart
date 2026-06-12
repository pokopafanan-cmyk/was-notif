import 'package:flutter/material.dart';
import 'my_texte.dart';


class TokenDisplayCard extends StatelessWidget {

  final String? fcmToken;
  final VoidCallback onCopyPressed;

  const TokenDisplayCard({
    super.key,
    required this.fcmToken,
    required this.onCopyPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Row(
          children: [
            Icon(Icons.terminal, color: Colors.black87, size: 20),
            SizedBox(width: 8),
            AppText(
              fontWeight: FontWeight.bold, fontSize: 15,
              text: "FCM Token (Identifiant)",
            ),
          ],
        ),
        const SizedBox(height: 12),

        Container(
          height: 110,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(10),
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Text(
              fcmToken ?? "Aucun token disponible.",
              style: const TextStyle(
                fontFamily: 'monospace',
                color: Colors.greenAccent,
                fontSize: 13,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        OutlinedButton.icon(
          onPressed: fcmToken != null ? onCopyPressed : null,
          icon: const Icon(Icons.biotech, size: 20),
          label: const AppText(
            fontWeight: FontWeight.bold, letterSpacing: 0.5,
            text: "LANCER LE COPIER-TEST",
          ),
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: fcmToken != null ? Colors.blue.shade900 : Colors.grey,
              width: 1.5,
            ),
            foregroundColor: Colors.blue.shade900,
            disabledForegroundColor: Colors.grey,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}