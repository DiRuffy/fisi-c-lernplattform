import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/course_models.dart';
import '../../providers/progress_provider.dart';
import '../../utils/ide_launcher.dart';
import '../c_code_block.dart';

class IdePracticeCard extends StatefulWidget {
  final IdePracticeExercise exercise;
  final int exerciseNumber;

  const IdePracticeCard({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
  });

  @override
  State<IdePracticeCard> createState() => _IdePracticeCardState();
}

class _IdePracticeCardState extends State<IdePracticeCard> {
  bool _showSolution = false;

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final isCompleted = progress.isExerciseCompleted(widget.exercise.id);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.code_rounded, size: 15, color: Color(0xFF10B981)),
                      const SizedBox(width: 5),
                      Text(
                        'Aufgabe ${widget.exerciseNumber} · ${widget.exercise.typeLabel}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF10B981),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: cs.secondaryContainer.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '+${widget.exercise.xp} XP',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: cs.onSecondaryContainer,
                    ),
                  ),
                ),
                if (isCompleted)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_rounded, size: 14, color: Color(0xFF10B981)),
                        SizedBox(width: 4),
                        Text(
                          'Praxis erledigt',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              widget.exercise.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.exercise.scenario,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
            ),

            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Deine Anforderungen für das C-Programm:',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (int i = 0; i < widget.exercise.requirements.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}.',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: cs.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.exercise.requirements[i],
                              style: const TextStyle(fontSize: 14, height: 1.45),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            CCodeBlock(
              code: widget.exercise.starterCode,
              caption: 'Starter-Code zum Kopieren',
            ),

            const SizedBox(height: 14),
            // Prominente Online-IDE Integration (Pflicht)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.primary.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.rocket_launch_rounded, size: 19, color: cs.primary),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Code kopieren und direkt im Browser testen (https://www.online-ide.com/)',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () =>
                            IdeLauncher.copyAndOpenIde(context, widget.exercise.starterCode),
                        icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        label: const Text('Starter-Code kopieren & Online-IDE öffnen'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => IdeLauncher.openOnlineIde(context),
                        icon: const Icon(Icons.terminal_rounded, size: 18),
                        label: const Text('online-ide.com öffnen'),
                      ),
                      TextButton.icon(
                        onPressed: () => setState(() => _showSolution = !_showSolution),
                        icon: Icon(
                          _showSolution
                              ? Icons.expand_less_rounded
                              : Icons.expand_more_rounded,
                          size: 20,
                        ),
                        label: Text(
                          _showSolution
                              ? 'Musterlösung zuklappen'
                              : 'Musterlösung anzeigen',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Aufklappbare Musterlösung
            if (_showSolution) ...[
              const SizedBox(height: 16),
              CCodeBlock(
                code: widget.exercise.solutionCode,
                caption: 'Vollständige Musterlösung',
                showIdeTestButton: true,
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Didaktische Erläuterung: ${widget.exercise.solutionExplanation}',
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.5,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],

            const SizedBox(height: 16),
            // Checkbox "Praxisaufgabe erledigt"
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () =>
                  progress.toggleIdePracticeCompleted(widget.exercise.id, !isCompleted),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? const Color(0xFF10B981).withValues(alpha: 0.14)
                      : cs.surfaceContainerHighest.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isCompleted
                        ? const Color(0xFF10B981)
                        : cs.outline.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: isCompleted,
                      activeColor: const Color(0xFF10B981),
                      onChanged: (val) => progress.toggleIdePracticeCompleted(
                        widget.exercise.id,
                        val ?? false,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Praxisaufgabe erledigt (Code in der Online-IDE kompiliert & getestet – +${widget.exercise.xp} XP)',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: isCompleted ? const Color(0xFF10B981) : cs.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
