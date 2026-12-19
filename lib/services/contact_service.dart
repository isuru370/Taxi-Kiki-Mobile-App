import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/app_config.dart';

/// Opens phone / WhatsApp / website. Every method returns true when it worked,
/// so the UI can show a message instead of failing silently.
class ContactService {
  const ContactService();

  Future<bool> call() =>
      _open(Uri(scheme: 'tel', path: AppConfig.phoneDisplay));

  Future<bool> whatsApp([String message = '']) {
    final uri = Uri.https('wa.me', '/${AppConfig.phoneDigits}', {
      if (message.isNotEmpty) 'text': message,
    });
    return _open(uri);
  }

  Future<bool> website() => _open(Uri.parse(AppConfig.website));

  /// Google Maps link for a coordinate (opens the Maps app if installed).
  static Uri mapsLink(double lat, double lng) => Uri.https(
        'www.google.com',
        '/maps/search/',
        {'api': '1', 'query': '$lat,$lng'},
      );

  Future<bool> _open(Uri uri) async {
    try {
      // No canLaunchUrl pre-check: on Android 11+ it returns false unless the
      // scheme is declared in <queries>, which wrongly blocks working links.
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not open $uri: $e');
      return false;
    }
  }
}
