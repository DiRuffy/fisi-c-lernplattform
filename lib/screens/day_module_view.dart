import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/curriculum_data.dart';
import '../models/course_models.dart';
import '../providers/progress_provider.dart';
import '../utils/ide_launcher.dart';
import '../widgets/exercises/exercise_card_builder.dart';
import '../widgets/theory_section_card.dart';

enum _ModuleSectionFilter { all, theoryOnly, exercisesOnly }

class DayModuleView extends StatefulWidget {
  final int dayNumber;

  const DayModuleView({
    super.key,
    required this.dayNumber,
  });

  @override
  State<DayModuleView> createState() => _DayModuleViewState();
}

class _DayModuleViewState extends State<DayModuleView> {
  _ModuleSectionFilter _filter = _ModuleSectionFilter.all;

  Future<void> _confirmResetModule(BuildContext context, ProgressProvider progress, CourseDay day) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Tag ${day.dayNumber} zurücksetzen?'),
        content: Text(
          'Möchtest du alle gelösten Aufgaben für „Tag ${day.dayNumber}: ${day.title}“ zurücksetzen, um dieses Tagesmodul komplett neu durchzuarbeiten?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Modul zurücksetzen'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await progress.resetDay(day.dayNumber);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Tag ${day.dayNumber} wurde zurückgesetzt.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final day = CurriculumData.getDay(widget.dayNumber);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final status = progress.dayStatus(day.dayNumber);
    final statusLabel = progress.dayStatusLabel(day.dayNumber);
    final dayFrac = progress.dayProgress(day.dayNumber);
    final solvedCount = progress.solvedCountForDay(day.dayNumber);

    final Color statusColor = switch (status) {
      ModuleStatus.completed => const Color(0xFF10B981),
      ModuleStatus.inProgress => const Color(0xFFF59E0B),
      ModuleStatus.open => cs.onSurfaceVariant,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Tagesmodul-Kopfkarte
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: cs.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'TAG ${day.dayNumber} VON 10',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                              color: cs.onPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Status: $statusLabel',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                              color: statusColor,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: cs.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.schedule_rounded, size: 14, color: cs.onSurfaceVariant),
                              const SizedBox(width: 5),
                              Text(
                                '~${day.estimatedMinutes} Min. · ${day.totalXp} XP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (solvedCount > 0)
                      TextButton.icon(
                        onPressed: () => _confirmResetModule(context, progress, day),
                        icon: const Icon(Icons.restart_alt_rounded, size: 18),
                        label: const Text('Modul zurücksetzen'),
                      ),
                  ],
                ),

                const SizedBox(height: 14),
                Text(
                  day.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  day.subtitle,
                  style: TextStyle(
                    fontSize: 15,
                    color: cs.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.09),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.lan_rounded, size: 18, color: cs.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'FiSi-Praxisfokus: ${day.fisiFocus}',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: cs.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: dayFrac,
                          minHeight: 8,
                          color: status == ModuleStatus.completed
                              ? const Color(0xFF10B981)
                              : cs.primary,
                          backgroundColor: cs.surfaceContainerHighest,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '$solvedCount / ${day.exercises.length} gelöst (${(dayFrac * 100).round()}%)',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Lernziele ("Nach diesem Modul kannst du...")
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.flag_circle_rounded, color: Color(0xFF34D399), size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Lernziele – Nach diesem Modul kannst du:',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final goal in day.learningGoals)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: Color(0xFF34D399),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            goal,
                            style: const TextStyle(fontSize: 14, height: 1.45),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 18),

        // Schnellfilter: Komplettes Modul / Theorie / Übungen + Online-IDE Link
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            SegmentedButton<_ModuleSectionFilter>(
              segments: [
                const ButtonSegment(
                  value: _ModuleSectionFilter.all,
                  label: Text('Komplettes Modul'),
                  icon: Icon(Icons.view_agenda_rounded, size: 17),
                ),
                ButtonSegment(
                  value: _ModuleSectionFilter.theoryOnly,
                  label: Text('Theorie (${day.theorySections.length})'),
                  icon: const Icon(Icons.menu_book_rounded, size: 17),
                ),
                ButtonSegment(
                  value: _ModuleSectionFilter.exercisesOnly,
                  label: Text('Übungen (${day.exercises.length})'),
                  icon: const Icon(Icons.fitness_center_rounded, size: 17),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (sel) => setState(() => _filter = sel.first),
            ),
            OutlinedButton.icon(
              onPressed: () => IdeLauncher.openOnlineIde(context),
              icon: const Icon(Icons.open_in_new_rounded, size: 17),
              label: const Text('C-Compiler (online-ide.com)'),
            ),
          ],
        ),

        // Theorie-Sektion
        if (_filter != _ModuleSectionFilter.exercisesOnly) ...[
          const SizedBox(height: 22),
          Row(
            children: [
              Icon(Icons.auto_stories_rounded, color: cs.primary, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Micro-Learning: Theorie & FiSi-Praxiswissen',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final section in day.theorySections) ...[
            TheorySectionCard(section: section),
            const SizedBox(height: 16),
          ],
        ],

        // Übungs-Sektion (alle 4 Aufgabentypen!)
        if (_filter != _ModuleSectionFilter.theoryOnly) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.psychology_rounded, color: cs.primary, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Interaktive Aufgaben (${day.exercises.length} Übungen zu Tag ${day.dayNumber})',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < day.exercises.length; i++) ...[
            ExerciseCardBuilder(
              key: ValueKey('day_${day.dayNumber}_ex_${day.exercises[i].id}'),
              exercise: day.exercises[i],
              exerciseNumber: i + 1,
            ),
            const SizedBox(height: 16),
          ],
        ],

        const SizedBox(height: 12),

        // Fuß-Navigation zwischen den Tagen
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                if (day.dayNumber > 1)
                  OutlinedButton.icon(
                    onPressed: () => progress.selectNavIndex(day.dayNumber - 1),
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: Text('Tag ${day.dayNumber - 1}'),
                  )
                else
                  OutlinedButton.icon(
                    onPressed: () => progress.selectNavIndex(0),
                    icon: const Icon(Icons.dashboard_rounded, size: 18),
                    label: const Text('Zurück zum Dashboard'),
                  ),
                if (day.dayNumber < 10)
                  FilledButton.icon(
                    onPressed: () => progress.selectNavIndex(day.dayNumber + 1),
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: Text('Weiter zu Tag ${day.dayNumber + 1}'),
                  )
                else
                  FilledButton.icon(
                    onPressed: () => progress.selectNavIndex(0),
                    icon: const Icon(Icons.emoji_events_rounded, size: 18),
                    label: const Text('Kurs-Übersicht & Abschluss-Status'),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
