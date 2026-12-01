import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class IdeLauncher {
  static const String onlineIdeUrl = 'https://www.online-ide.com/';

  /// Öffnet https://www.online-ide.com/ zuverlässig in einem neuen Browser-Tab.
  static Future<void> openOnlineIde(BuildContext context) async {
    final uri = Uri.parse(onlineIdeUrl);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
        webOnlyWindowName: '_blank',
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Der externe C-Compiler konnte nicht geöffnet werden. Bitte öffne https://www.online-ide.com/ manuell.',
            ),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Fehler beim Öffnen von https://www.online-ide.com/.',
            ),
          ),
        );
      }
    }
  }

  /// Kopiert den übergebenen C-Code in die Zwischenablage und zeigt eine Bestätigung.
  static Future<void> copyCode(
    BuildContext context,
    String code, {
    String message = 'C-Code in die Zwischenablage kopiert!',
  }) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Color(0xFF34D399), size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(message)),
            ],
          ),
        ),
      );
    }
  }

  /// Kopiert den Code in die Zwischenablage und öffnet direkt im Anschluss die Online-IDE im neuen Tab.
  static Future<void> copyAndOpenIde(BuildContext context, String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 3),
          content: Row(
            children: [
              Icon(Icons.open_in_new_rounded, color: Color(0xFF38BDF8), size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Code kopiert! Füge ihn mit Strg+V / Cmd+V in der Online-IDE ein (Sprache „C“ wählen).',
                ),
              ),
            ],
          ),
        ),
      );
      await openOnlineIde(context);
    }
  }
}
