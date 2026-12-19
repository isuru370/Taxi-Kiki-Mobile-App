import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

/// Opens something and shows a SnackBar if it failed.
Future<void> runOrWarn(BuildContext context, Future<bool> Function() action) async {
  final msg = AppLocalizations.of(context).couldNotOpen;
  final messenger = ScaffoldMessenger.of(context);
  final ok = await action();
  if (!ok) messenger.showSnackBar(SnackBar(content: Text(msg)));
}

class CallButton extends StatelessWidget {
  const CallButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.ink,
      ),
      onPressed: () => runOrWarn(context, () => const ContactService().call()),
      icon: const Icon(Icons.call_rounded),
      label: Text(l.callNow),
    );
  }
}

class WhatsAppButton extends StatelessWidget {
  final String? label;
  final String? message;
  const WhatsAppButton({super.key, this.label, this.message});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.whatsapp,
        foregroundColor: Colors.white,
      ),
      onPressed: () => runOrWarn(
        context,
        () => const ContactService().whatsApp(message ?? l.quoteMessage),
      ),
      icon: const Icon(Icons.chat_rounded),
      label: Text(label ?? l.contactViaWhatsapp),
    );
  }
}
