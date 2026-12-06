import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class ClipboardHelper {
  static Future<void> copyCode(
    BuildContext context,
    String code, {
    String message = 'Code in die Zwischenablage kopiert!',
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
}
