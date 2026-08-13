import 'package:flutter/material.dart';

class AboutContactSection extends StatelessWidget {
  final String email;
  final String phone;

  final VoidCallback onEmailTap;
  final VoidCallback onPhoneTap;

  const AboutContactSection({
    super.key,
    required this.email,
    required this.phone,
    required this.onEmailTap,
    required this.onPhoneTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            8,
          ),
          child: Text(
            'Contact Us',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),

        // =====================================================================
        // Email
        // =====================================================================

        ListTile(
          leading: const Icon(
            Icons.email_outlined,
          ),

          title: const Text(
            'Email',
          ),

          subtitle: Text(
            email,
          ),

          trailing: const Icon(
            Icons.open_in_new,
            size: 20,
          ),

          onTap: onEmailTap,
        ),

        // =====================================================================
        // Phone
        // =====================================================================

        ListTile(
          leading: const Icon(
            Icons.phone_outlined,
          ),

          title: const Text(
            'Phone',
          ),

          subtitle: Text(
            phone,
          ),

          trailing: const Icon(
            Icons.phone_forwarded_outlined,
            size: 20,
          ),

          onTap: onPhoneTap,
        ),
      ],
    );
  }
}