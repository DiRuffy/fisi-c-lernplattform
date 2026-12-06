import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/curriculum_data.dart';
import '../providers/progress_provider.dart';
import '../utils/ide_launcher.dart';

class TopProgressHeader extends StatelessWidget {
  final bool isCompactLayout;
  final VoidCallback? onOpenDrawer;

  const TopProgressHeader({
    super.key,
    required this.isCompactLayout,
    this.onOpenDrawer,
  });

  Future<void> _confirmGlobalReset(BuildContext context, ProgressProvider progress) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Gesamten Lernfortschritt zurücksetzen?'),
        content: const Text(
          'Möchtest du wirklich alle abgeschlossenen Kapitel, gelösten Aufgaben, Trophäen, Highscores und XP auf 0 zurücksetzen?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Alles zurücksetzen'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await progress.resetAllProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Der gesamte Kursfortschritt wurde auf den Startzustand zurückgesetzt.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final rank = progress.currentRank;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompactLayout ? 12 : 24,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: theme.appBarTheme.backgroundColor,
        border: Border(
          bottom: BorderSide(color: cs.outlineVariant),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 10,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isCompactLayout) ...[
                  IconButton(
                    onPressed: onOpenDrawer,
                    tooltip: 'Lernpfad-Menü öffnen',
                    icon: const Icon(Icons.menu_rounded),
                  ),
                  const SizedBox(width: 4),
                ],
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => progress.selectNavIndex(0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [cs.primary, cs.secondary],
                            ),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              isCompactLayout
                                  ? '125 Grundlagen C'
                                  : '125 Grundlagen Programmieren mit C',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: isCompactLayout ? 80 : 120,
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween<double>(
                                      begin: 0,
                                      end: progress.overallProgress,
                                    ),
                                    duration: const Duration(milliseconds: 450),
                                    curve: Curves.easeOutCubic,
                                    builder: (context, val, _) => ClipRRect(
                                      borderRadius: BorderRadius.circular(99),
                                      child: LinearProgressIndicator(
                                        value: val,
                                        minHeight: 6,
                                        backgroundColor: cs.surfaceContainerHighest,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${progress.overallPercentage}% (${progress.completedDaysCount}/${CurriculumData.totalDays} Kap.)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: cs.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Rechts: Combo + XP/Rang + Streak + Arcade + C-Compiler + Theme + Reset
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                if (progress.currentCombo >= 2)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '⚡ ${progress.currentCombo}x Combo!',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),

                // XP & Lern-Rang Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(rank.badgeEmoji, style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(
                        '${progress.earnedXp} XP · ${rank.title}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),

                // Streak-Anzeige
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        size: 16,
                        color: Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${progress.streakDays}d',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFF59E0B),
                        ),
                      ),
                    ],
                  ),
                ),

                // Externe Online-IDE öffnen
                FilledButton.icon(
                  onPressed: () => IdeLauncher.openOnlineIde(context),
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  icon: const Icon(Icons.terminal_rounded, size: 17),
                  label: const Text(
                    'C-Compiler öffnen',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                ),

                IconButton(
                  onPressed: progress.toggleTheme,
                  tooltip: progress.isDarkMode
                      ? 'Zum hellen Design wechseln'
                      : 'Zum dunklen Entwickler-Design wechseln',
                  icon: Icon(
                    progress.isDarkMode
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
                    size: 20,
                  ),
                ),

                IconButton(
                  onPressed: () => _confirmGlobalReset(context, progress),
                  tooltip: 'Gesamten Fortschritt zurücksetzen',
                  icon: const Icon(Icons.restart_alt_rounded, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
