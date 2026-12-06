import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/curriculum_data.dart';
import '../models/course_models.dart';
import '../providers/progress_provider.dart';

class SidebarNavigation extends StatelessWidget {
  final VoidCallback? onItemSelected;

  const SidebarNavigation({
    super.key,
    this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final reviewCount = progress.reviewExercises.length;

    void select(int index) {
      progress.selectNavIndex(index);
      onItemSelected?.call();
    }

    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        border: Border(
          right: BorderSide(color: cs.outlineVariant),
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              'DEIN COCKPIT',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
                color: cs.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 6),

          _NavTile(
            selected: progress.selectedNavIndex == 0,
            onTap: () => select(0),
            leading: Icon(
              Icons.dashboard_rounded,
              size: 20,
              color: progress.selectedNavIndex == 0 ? cs.primary : cs.onSurfaceVariant,
            ),
            title: 'Dashboard & Trophäen',
            subtitle:
                '${progress.solvedExercisesCount} / ${progress.totalExercisesCount} Aufgaben gelöst',
          ),

          const SizedBox(height: 4),

          // C-Arcade Mini-Games!
          _NavTile(
            selected: progress.selectedNavIndex == 9,
            onTap: () => select(9),
            leading: const Text('🎮', style: TextStyle(fontSize: 18)),
            title: 'C-Arcade (Mini-Games)',
            subtitle: 'Türsteher, Formatierer-Sprint & Karten',
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFC084FC).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(99),
              ),
              child: const Text(
                'NEU',
                style: TextStyle(
                  color: Color(0xFFC084FC),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),

          const SizedBox(height: 4),

          // %-Formatierer-Kürzel Übersicht
          _NavTile(
            selected: progress.selectedNavIndex == 12,
            onTap: () => select(12),
            leading: Icon(
              Icons.percent_rounded,
              size: 20,
              color: progress.selectedNavIndex == 12 ? cs.primary : const Color(0xFF34D399),
            ),
            title: '%-Formatierer-Kürzel',
            subtitle: 'Suche & Filter (%4d, %x, %.2f, %lf ...)',
          ),

          const SizedBox(height: 4),

          // Block-125 Spickzettel
          _NavTile(
            selected: progress.selectedNavIndex == 10,
            onTap: () => select(10),
            leading: const Text('📋', style: TextStyle(fontSize: 18)),
            title: 'Block-125 Spickzettel',
            subtitle: 'Alle Regeln, Stack/Heap & Muster',
          ),

          const SizedBox(height: 4),

          // Fehler-Training
          _NavTile(
            selected: progress.selectedNavIndex == 11,
            onTap: () => select(11),
            leading: Icon(
              Icons.replay_circle_filled_rounded,
              size: 20,
              color: reviewCount > 0 ? const Color(0xFFF59E0B) : cs.onSurfaceVariant,
            ),
            title: 'Fehler-Training (+Bonus-XP)',
            subtitle: reviewCount == 0
                ? 'Keine offenen Fehler – sauber!'
                : '$reviewCount Aufgabe(n) bereit zum Knacken',
            trailing: reviewCount > 0
                ? Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      '$reviewCount',
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  )
                : null,
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'BLOCK 125 · DIE 8 KAPITEL',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${progress.completedDaysCount}/${CurriculumData.totalDays} ✓',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: cs.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),

          for (final day in CurriculumData.days)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: _DayNavTile(
                day: day,
                selected: progress.selectedNavIndex == day.dayNumber,
                status: progress.dayStatus(day.dayNumber),
                progressFraction: progress.dayProgress(day.dayNumber),
                solvedCount: progress.solvedCountForDay(day.dayNumber),
                onTap: () => select(day.dayNumber),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final bool selected;
  final VoidCallback onTap;
  final Widget leading;
  final String title;
  final String subtitle;
  final Widget? trailing;

  const _NavTile({
    required this.selected,
    required this.onTap,
    required this.leading,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: selected ? cs.primary.withValues(alpha: 0.13) : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        color: selected ? cs.primary : cs.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _DayNavTile extends StatelessWidget {
  final CourseDay day;
  final bool selected;
  final ModuleStatus status;
  final double progressFraction;
  final int solvedCount;
  final VoidCallback onTap;

  const _DayNavTile({
    required this.day,
    required this.selected,
    required this.status,
    required this.progressFraction,
    required this.solvedCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final Widget statusBadge = switch (status) {
      ModuleStatus.completed => Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          color: Color(0xFF10B981),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check_rounded, size: 16, color: Colors.white),
      ),
      ModuleStatus.inProgress => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFF59E0B), width: 1.6),
        ),
        alignment: Alignment.center,
        child: Text(day.emoji, style: const TextStyle(fontSize: 13)),
      ),
      ModuleStatus.open => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: cs.surfaceContainerHighest.withValues(alpha: 0.6),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(day.emoji, style: const TextStyle(fontSize: 13)),
      ),
    };

    return Material(
      color: selected ? cs.primary.withValues(alpha: 0.14) : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: selected
                ? Border.all(color: cs.primary.withValues(alpha: 0.45))
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  statusBadge,
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                            color: selected ? cs.primary : cs.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$solvedCount/${day.exercises.length} Challenges · ${(progressFraction * 100).round()}%',
                          style: TextStyle(
                            fontSize: 11,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (progressFraction > 0) ...[
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progressFraction,
                    minHeight: 4,
                    color: status == ModuleStatus.completed
                        ? const Color(0xFF10B981)
                        : cs.primary,
                    backgroundColor: cs.surfaceContainerHighest,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
