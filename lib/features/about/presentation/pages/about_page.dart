import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/about_actions_section.dart';
import '../widgets/about_contact_section.dart';
import '../widgets/about_feature_tile.dart';
import '../widgets/about_header.dart';
import '../widgets/about_info_section.dart';
import '../widgets/about_version_tile.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  // ===========================================================================
  // Contact Information
  // ===========================================================================

  static const String _email = 'nabiullahhabibikdr@gmail.com';
  static const String _phone = '0093707130885';

  // ===========================================================================
  // Contact Actions
  // ===========================================================================

  Future<void> _sendEmail(BuildContext context) async {
    final uri = Uri(
      scheme: 'mailto',
      path: _email,
      query: _encodeQueryParameters(
        {
          'subject': 'Radd Al-Mukhtar App',
        },
      ),
    );

    await _launchUri(
      context,
      uri,
      failureMessage: 'Unable to open your email application.',
    );
  }

  Future<void> _callPhone(BuildContext context) async {
    final uri = Uri(
      scheme: 'tel',
      path: _phone,
    );

    await _launchUri(
      context,
      uri,
      failureMessage: 'Unable to open the phone application.',
    );
  }

  // ===========================================================================
  // Share
  // ===========================================================================

  Future<void> _shareApp(BuildContext context) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          title: 'Radd Al-Mukhtar',
          subject: 'Radd Al-Mukhtar',
          text: '''
Radd Al-Mukhtar

A digital reader application for Radd Al-Mukhtar with Arabic and Pashto content.

Features:
• Chapters
• Topics
• Arabic & Pashto reader
• Search
• Bookmarks
• Reader customization
• Light, dark and system themes
''',
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      _showMessage(
        context,
        'Unable to share the application.',
      );
    }
  }

  // ===========================================================================
  // Rate App
  // ===========================================================================

  Future<void> _rateApp(BuildContext context) async {
    /*
     * IMPORTANT:
     *
     * Replace these URLs with your real Google Play Store / App Store
     * URLs after publishing the application.
     *
     * Example:
     *
     * Android:
     * https://play.google.com/store/apps/details?id=YOUR_PACKAGE_NAME
     *
     * iOS:
     * https://apps.apple.com/app/idYOUR_APP_ID
     */

    const storeUrl =
        'https://play.google.com/store/apps/details?id=com.example.radd_al_mukhtar';

    final uri = Uri.parse(storeUrl);

    await _launchUri(
      context,
      uri,
      failureMessage: 'Unable to open the app store.',
    );
  }

  // ===========================================================================
  // Licenses
  // ===========================================================================

  void _showLicenses(BuildContext context) {
    showLicensePage(
      context: context,
      applicationName: 'Radd Al-Mukhtar',
      applicationLegalese: '© 2026 Radd Al-Mukhtar',
    );
  }

  // ===========================================================================
  // Helpers
  // ===========================================================================

  static String _encodeQueryParameters(
    Map<String, String> params,
  ) {
    return params.entries
        .map(
          (entry) =>
              '${Uri.encodeComponent(entry.key)}='
              '${Uri.encodeComponent(entry.value)}',
        )
        .join('&');
  }

  Future<void> _launchUri(
    BuildContext context,
    Uri uri, {
    required String failureMessage,
  }) async {
    try {
      final launched = await launchUrl(uri);

      if (!launched && context.mounted) {
        _showMessage(context, failureMessage);
      }
    } catch (_) {
      if (!context.mounted) return;

      _showMessage(
        context,
        failureMessage,
      );
    }
  }

  void _showMessage(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // ===========================================================================
  // Build
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),

      body: ListView(
        padding: const EdgeInsets.only(
          top: 24,
          bottom: 32,
        ),
        children: [
          // ===================================================================
          // Header
          // ===================================================================

          const AboutHeader(),

          const SizedBox(height: 32),

          // ===================================================================
          // About Application
          // ===================================================================

          const AboutInfoSection(
            title: 'About the App',
            description:
                'Radd Al-Mukhtar is a digital reader application '
                'designed for reading and studying Radd Al-Mukhtar '
                'with Arabic and Pashto content.',
          ),

          const SizedBox(height: 24),

          // ===================================================================
          // Features
          // ===================================================================

          const _SectionTitle(
            title: 'Features',
          ),

          const AboutFeatureTile(
            icon: Icons.menu_book_outlined,
            title: 'Chapters',
            description:
                'Browse the book by chapters and topics.',
          ),

          const AboutFeatureTile(
            icon: Icons.chrome_reader_mode_outlined,
            title: 'Reader',
            description:
                'Read Arabic and Pashto content comfortably.',
          ),

          const AboutFeatureTile(
            icon: Icons.search,
            title: 'Search',
            description:
                'Search through topics and their content.',
          ),

          const AboutFeatureTile(
            icon: Icons.bookmark_outline,
            title: 'Bookmarks',
            description:
                'Save topics for quick access later.',
          ),

          const AboutFeatureTile(
            icon: Icons.text_fields,
            title: 'Reader Customization',
            description:
                'Adjust the reader text size to your preference.',
          ),

          const AboutFeatureTile(
            icon: Icons.palette_outlined,
            title: 'Themes',
            description:
                'Use light, dark, or system theme mode.',
          ),

          const SizedBox(height: 24),

          // ===================================================================
          // Version
          // ===================================================================

          const _SectionTitle(
            title: 'Application',
          ),

          const AboutVersionTile(),

          const SizedBox(height: 24),

          // ===================================================================
          // Contact
          // ===================================================================

          AboutContactSection(
            email: _email,
            phone: _phone,
            onEmailTap: () {
              _sendEmail(context);
            },
            onPhoneTap: () {
              _callPhone(context);
            },
          ),

          const SizedBox(height: 24),

          // ===================================================================
          // Actions
          // ===================================================================

          const _SectionTitle(
            title: 'More',
          ),

          AboutActionsSection(
            onRateTap: () {
              _rateApp(context);
            },
            onShareTap: () {
              _shareApp(context);
            },
            onLicensesTap: () {
              _showLicenses(context);
            },
          ),

          const SizedBox(height: 32),

          // ===================================================================
          // Copyright
          // ===================================================================

          Text(
            '© 2026 Radd Al-Mukhtar',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),

          const SizedBox(height: 8),

          Text(
            'All rights reserved.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// =============================================================================
// Section Title
// =============================================================================

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        0,
        20,
        8,
      ),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}