import 'package:flutter/material.dart';

class AboutActionsSection extends StatelessWidget {
  final VoidCallback onRateTap;
  final VoidCallback onShareTap;
  final VoidCallback onLicensesTap;

  const AboutActionsSection({
    super.key,
    required this.onRateTap,
    required this.onShareTap,
    required this.onLicensesTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // =====================================================================
        // Rate App
        // =====================================================================

        ListTile(
          leading: const Icon(
            Icons.star_outline,
          ),

          title: const Text(
            'Rate App',
          ),

          subtitle: const Text(
            'Rate Radd Al-Mukhtar on the app store',
          ),

          trailing: const Icon(
            Icons.chevron_right,
          ),

          onTap: onRateTap,
        ),

        // =====================================================================
        // Share App
        // =====================================================================

        ListTile(
          leading: const Icon(
            Icons.share_outlined,
          ),

          title: const Text(
            'Share App',
          ),

          subtitle: const Text(
            'Share Radd Al-Mukhtar with others',
          ),

          trailing: const Icon(
            Icons.chevron_right,
          ),

          onTap: onShareTap,
        ),

        // =====================================================================
        // Licenses
        // =====================================================================

        ListTile(
          leading: const Icon(
            Icons.description_outlined,
          ),

          title: const Text(
            'Open Source Licenses',
          ),

          subtitle: const Text(
            'View licenses of third-party packages',
          ),

          trailing: const Icon(
            Icons.chevron_right,
          ),

          onTap: onLicensesTap,
        ),
      ],
    );
  }
}