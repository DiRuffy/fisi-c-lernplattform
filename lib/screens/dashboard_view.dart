import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/curriculum_data.dart';
import '../models/course_models.dart';
import '../providers/progress_provider.dart';
import '../utils/ide_launcher.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final rank = progress.currentRank;
    final nextDay = progress.recommendedNextDay;
    final nextDayObj = CurriculumData.getDay(nextDay);
    final reviewCount = progress.reviewExercises.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Hero-Banner
        Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                cs.primaryContainer.withValues(alpha: 0.85),
                cs.secondaryContainer.withValues(alpha: 0.75),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '10-TAGE-PRAXISKURS · FACHINFORMATIKER SYSTEMINTEGRATION',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: cs.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Grundlagen Programmieren mit C',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Verstehe Speicher, Ports, Betriebssystem-prozesse, Zeiger und Sicherheitslücken auf Code-Ebene – mit Micro-Learning, 50 interaktiven Aufgaben und direkter Browser-IDE-Anbindung.',
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.55,
                  color: cs.onPrimaryContainer.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () => progress.selectNavIndex(nextDay),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(
                      progress.solvedExercisesCount == 0
                          ? 'Jetzt mit Tag 1 starten'
                          : 'Weiterlernen: Tag $nextDay (${nextDayObj.title})',
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => IdeLauncher.openOnlineIde(context),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: cs.surface.withValues(alpha: 0.45),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: const Text('Online-IDE (online-ide.com) öffnen'),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 4 Gamification- & Fortschritts-Kacheln
        LayoutBuilder(
          builder: (context, constraints) {
            final crossCount = constraints.maxWidth >= 760
                ? 4
                : (constraints.maxWidth >= 460 ? 2 : 1);
            final spacing = 14.0;
            final cardWidth =
                (constraints.maxWidth - (spacing * (crossCount - 1))) / crossCount;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: _StatCard(
                    icon: Icons.donut_large_rounded,
                    accent: cs.primary,
                    label: 'Gesamtfortschritt',
                    value: '${progress.overallPercentage}%',
                    subtext: 'Animierter Kursfortschritt',
                    progressValue: progress.overallProgress,
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _StatCard(
                    icon: Icons.calendar_today_rounded,
                    accent: const Color(0xFF10B981),
                    label: 'Abgeschlossene Tage',
                    value: '${progress.completedDaysCount} / 10',
                    subtext: 'Tage komplett abgeschlossen',
                    progressValue: progress.completedDaysCount / 10.0,
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _StatCard(
                    icon: Icons.task_alt_rounded,
                    accent: const Color(0xFF818CF8),
                    label: 'Gelöste Übungen',
                    value: '${progress.solvedExercisesCount} / ${progress.totalExercisesCount}',
                    subtext: 'MC, Output, Bugsuche & IDE',
                    progressValue: progress.overallProgress,
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _StatCard(
                    icon: Icons.emoji_events_rounded,
                    accent: const Color(0xFFF59E0B),
                    label: 'Lern-Rang & XP',
                    value: '${rank.badgeEmoji} ${rank.title}',
                    subtext: rank.nextRankXp != null
                        ? '${progress.earnedXp} / ${rank.nextRankXp} XP bis ${rank.nextRankTitle}'
                        : '${progress.earnedXp} XP · Höchster Rang erreicht!',
                    progressValue: progress.rankProgress,
                  ),
                ),
              ],
            );
          },
        ),

        // Spaced-Repetition-Hinweis falls Aufgaben offen sind
        if (reviewCount > 0) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.45),
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.replay_circle_filled_rounded, color: Color(0xFFF59E0B), size: 26),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Spaced Repetition: $reviewCount Aufgabe(n) warten auf deine Wiederholung',
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                          ),
                          const Text(
                            'Wiederhole falsch beantwortete Übungen gezielt und sichere dir +10 Bonus-XP pro gemeisterter Aufgabe!',
                            style: TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                FilledButton.tonalIcon(
                  onPressed: () => progress.selectNavIndex(11),
                  icon: const Icon(Icons.fitness_center_rounded, size: 18),
                  label: const Text('Fehler-Training starten'),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 28),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Text(
              'Dein 10-Tage-Lernpfad im Überblick',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              'Max. ${CurriculumData.maxPossibleXp} XP',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: cs.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // 10 Tagesmodule als übersichtliches Grid / Kartenliste
        LayoutBuilder(
          builder: (context, constraints) {
            final twoCols = constraints.maxWidth >= 700;
            final spacing = 14.0;
            final itemWidth =
                twoCols ? (constraints.maxWidth - spacing) / 2 : constraints.maxWidth;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: CurriculumData.days.map((day) {
                final status = progress.dayStatus(day.dayNumber);
                final statusText = progress.dayStatusLabel(day.dayNumber);
                final frac = progress.dayProgress(day.dayNumber);
                final solved = progress.solvedCountForDay(day.dayNumber);

                return SizedBox(
                  width: itemWidth,
                  child: _DayOverviewCard(
                    day: day,
                    status: status,
                    statusLabel: statusText,
                    progressFraction: frac,
                    solvedCount: solved,
                    onOpen: () => progress.selectNavIndex(day.dayNumber),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String label;
  final String value;
  final String subtext;
  final double progressValue;

  const _StatCard({
    required this.icon,
    required this.accent,
    required this.label,
    required this.value,
    required this.subtext,
    required this.progressValue,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: accent),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: progressValue),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutCubic,
              builder: (context, val, _) => ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: val,
                  minHeight: 6,
                  color: accent,
                  backgroundColor: cs.surfaceContainerHighest,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtext,
              style: TextStyle(
                fontSize: 11.5,
                color: cs.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _DayOverviewCard extends StatelessWidget {
  final CourseDay day;
  final ModuleStatus status;
  final String statusLabel;
  final double progressFraction;
  final int solvedCount;
  final VoidCallback onOpen;

  const _DayOverviewCard({
    required this.day,
    required this.status,
    required this.statusLabel,
    required this.progressFraction,
    required this.solvedCount,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final Color badgeColor = switch (status) {
      ModuleStatus.completed => const Color(0xFF10B981),
      ModuleStatus.inProgress => const Color(0xFFF59E0B),
      ModuleStatus.open => cs.onSurfaceVariant,
    };

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: cs.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Tag ${day.dayNumber}',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: cs.primary,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (status == ModuleStatus.completed) ...[
                          Icon(Icons.check_circle_rounded, size: 13, color: badgeColor),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          statusLabel,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: badgeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                day.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                day.subtitle,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  color: cs.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.dns_outlined, size: 14, color: cs.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      day.fisiFocus,
                      style: TextStyle(
                        fontSize: 12,
                        color: cs.onSurface.withValues(alpha: 0.8),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progressFraction,
                  minHeight: 6,
                  color: status == ModuleStatus.completed
                      ? const Color(0xFF10B981)
                      : cs.primary,
                  backgroundColor: cs.surfaceContainerHighest,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$solvedCount / ${day.exercises.length} Aufgaben · ${(progressFraction * 100).round()}%',
                    style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                  ),
                  Text(
                    '${day.totalXp} XP →',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: cs.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
