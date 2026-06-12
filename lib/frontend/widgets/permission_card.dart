import 'package:flutter/material.dart';

import 'my_texte.dart';

class PermissionStatusCard extends StatelessWidget {

  final String permissionStatus;

  const PermissionStatusCard({
    super.key,
    required this.permissionStatus,
  });

  @override
  Widget build(BuildContext context) {
    final isAuthorized = permissionStatus == "Accordée";

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(
            isAuthorized ? Icons.verified_user : Icons.gpp_bad,
            color: isAuthorized ? Colors.green.shade700 : Colors.red.shade700,
            size: 28,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: AppText(
              fontWeight: FontWeight.bold, fontSize: 15,
              text: "Autorisation des Notifications",
            ),
          ),

          AppText(
            text: permissionStatus,
            color: isAuthorized ? Colors.green.shade700 : Colors.red.shade700,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}


