import 'package:material_ui/material_ui.dart';

import '../models/course_models.dart';
import 'c_code_block.dart';

class TheorySectionCard extends StatelessWidget {
  final TheorySection section;

  const TheorySectionCard({
    super.key,
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              section.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),

            for (int i = 0; i < section.paragraphs.length; i++) ...[
              Text(
                section.paragraphs[i],
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.6,
                  fontSize: 14.5,
                  color: cs.onSurface.withValues(alpha: 0.92),
                ),
              ),
              if (i < section.paragraphs.length - 1) const SizedBox(height: 10),
            ],

            if (section.bulletPoints.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: section.bulletPoints
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: Icon(
                                  Icons.chevron_right_rounded,
                                  size: 18,
                                  color: cs.primary,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  item,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.5,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],

            if (section.codeExample != null) ...[
              const SizedBox(height: 16),
              CCodeBlock(
                code: section.codeExample!,
                caption: section.codeCaption,
                showIdeTestButton: true,
              ),
            ],

            if (section.calloutType != null && section.calloutText != null) ...[
              const SizedBox(height: 16),
              _CalloutBox(
                type: section.calloutType!,
                title: section.calloutTitle ?? '',
                text: section.calloutText!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CalloutBox extends StatelessWidget {
  final CalloutType type;
  final String title;
  final String text;

  const _CalloutBox({
    required this.type,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (Color accent, IconData icon) = switch (type) {
      CalloutType.merksatz => (
        isDark ? const Color(0xFF38BDF8) : const Color(0xFF0284C7),
        Icons.lightbulb_outline_rounded,
      ),
      CalloutType.stolperfalle => (
        isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706),
        Icons.warning_amber_rounded,
      ),
      CalloutType.fisiPraxis => (
        isDark ? const Color(0xFF34D399) : const Color(0xFF059669),
        Icons.dns_rounded,
      ),
      CalloutType.funFact => (
        isDark ? const Color(0xFFC084FC) : const Color(0xFF7E22CE),
        Icons.auto_awesome_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: isDark ? 0.11 : 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border(
          left: BorderSide(color: accent, width: 4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accent, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty) ...[
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.5,
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.92),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
