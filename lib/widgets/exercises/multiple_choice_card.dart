import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/course_models.dart';
import '../../providers/progress_provider.dart';
import '../c_code_block.dart';

class MultipleChoiceCard extends StatefulWidget {
  final MultipleChoiceExercise exercise;
  final int exerciseNumber;
  final bool isReviewMode;

  const MultipleChoiceCard({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
    this.isReviewMode = false,
  });

  @override
  State<MultipleChoiceCard> createState() => _MultipleChoiceCardState();
}

class _MultipleChoiceCardState extends State<MultipleChoiceCard> {
  int? _selectedIndex;
  bool _submitted = false;
  bool _showAllExplanations = false;

  void _checkAnswer(ProgressProvider progress) {
    if (_selectedIndex == null) return;
    setState(() {
      _submitted = true;
    });
    if (_selectedIndex == widget.exercise.correctIndex) {
      _showAllExplanations = true;
      progress.markExerciseCompleted(
        widget.exercise.id,
        solvedInReview: widget.isReviewMode,
      );
    } else {
      progress.recordWrongAttempt(widget.exercise.id);
    }
  }

  void _retry() {
    setState(() {
      _selectedIndex = null;
      _submitted = false;
      _showAllExplanations = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final isCompleted = progress.isExerciseCompleted(widget.exercise.id);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    const letters = ['A', 'B', 'C', 'D'];

    final isCorrectSubmission =
        _submitted && _selectedIndex == widget.exercise.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ExerciseHeader(
              number: widget.exerciseNumber,
              typeLabel: widget.exercise.typeLabel,
              typeIcon: Icons.quiz_rounded,
              title: widget.exercise.title,
              xp: widget.exercise.xp,
              isCompleted: isCompleted,
            ),
            const SizedBox(height: 14),
            Text(
              widget.exercise.question,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
            if (widget.exercise.codeSnippet != null) ...[
              const SizedBox(height: 12),
              CCodeBlock(
                code: widget.exercise.codeSnippet!,
                showLineNumbers: false,
              ),
            ],
            const SizedBox(height: 16),

            // 4 Antwortoptionen
            for (int i = 0; i < widget.exercise.options.length; i++) ...[
              _OptionTile(
                letter: letters[i % letters.length],
                option: widget.exercise.options[i],
                isSelected: _selectedIndex == i,
                isSubmitted: _submitted,
                isCorrectOption: i == widget.exercise.correctIndex,
                showExplanation:
                    (_submitted && _selectedIndex == i) || _showAllExplanations,
                onTap: isCorrectSubmission
                    ? null
                    : () {
                        setState(() {
                          _selectedIndex = i;
                          if (_submitted) {
                            _submitted = false;
                          }
                        });
                      },
              ),
              const SizedBox(height: 10),
            ],

            const SizedBox(height: 6),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (!isCorrectSubmission)
                  FilledButton.icon(
                    onPressed: _selectedIndex == null
                        ? null
                        : () => _checkAnswer(progress),
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text('Antwort prüfen'),
                  ),
                if (_submitted && !isCorrectSubmission) ...[
                  OutlinedButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Erneut versuchen'),
                  ),
                  TextButton.icon(
                    onPressed: () => setState(() => _showAllExplanations = !_showAllExplanations),
                    icon: const Icon(Icons.school_rounded, size: 18),
                    label: Text(
                      _showAllExplanations
                          ? 'Alle Erklärungen ausblenden'
                          : 'Alle Optionen erklären',
                    ),
                  ),
                ],
                if (isCorrectSubmission)
                  TextButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.replay_rounded, size: 18),
                    label: const Text('Übung nochmals durchgehen'),
                  ),
              ],
            ),

            if (isCorrectSubmission) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.verified_rounded, color: Color(0xFF10B981)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Stark! Richtige Antwort ausgewählt. Oben siehst du die didaktische Erklärung zu allen 4 Optionen.',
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
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String letter;
  final McOption option;
  final bool isSelected;
  final bool isSubmitted;
  final bool isCorrectOption;
  final bool showExplanation;
  final VoidCallback? onTap;

  const _OptionTile({
    required this.letter,
    required this.option,
    required this.isSelected,
    required this.isSubmitted,
    required this.isCorrectOption,
    required this.showExplanation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    Color borderColor = cs.outline.withValues(alpha: 0.55);
    Color bgColor = cs.surfaceContainerHighest.withValues(alpha: 0.28);

    if (isSubmitted) {
      if (isSelected && isCorrectOption) {
        borderColor = const Color(0xFF10B981);
        bgColor = const Color(0xFF10B981).withValues(alpha: 0.14);
      } else if (isSelected && !isCorrectOption) {
        borderColor = const Color(0xFFEF4444);
        bgColor = const Color(0xFFEF4444).withValues(alpha: 0.14);
      } else if (showExplanation && isCorrectOption) {
        borderColor = const Color(0xFF10B981).withValues(alpha: 0.7);
        bgColor = const Color(0xFF10B981).withValues(alpha: 0.08);
      }
    } else if (isSelected) {
      borderColor = cs.primary;
      bgColor = cs.primary.withValues(alpha: 0.14);
    }

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: borderColor,
              width: isSelected || (showExplanation && isCorrectOption) ? 1.8 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: isSelected ? borderColor : cs.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      letter,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: isSelected ? Colors.white : cs.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        option.text,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ),
                  if (showExplanation)
                    Icon(
                      isCorrectOption
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      size: 20,
                      color: isCorrectOption
                          ? const Color(0xFF10B981)
                          : const Color(0xFFEF4444),
                    ),
                ],
              ),
              if (showExplanation) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: cs.surface.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    option.explanation,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: cs.onSurfaceVariant,
                    ),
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

class _ExerciseHeader extends StatelessWidget {
  final int number;
  final String typeLabel;
  final IconData typeIcon;
  final String title;
  final int xp;
  final bool isCompleted;

  const _ExerciseHeader({
    required this.number,
    required this.typeLabel,
    required this.typeIcon,
    required this.title,
    required this.xp,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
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
                color: cs.primary.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(typeIcon, size: 14, color: cs.primary),
                  const SizedBox(width: 5),
                  Text(
                    'Aufgabe $number · $typeLabel',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: cs.primary,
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
                '+$xp XP',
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
                  color: const Color(0xFF10B981).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle_rounded, size: 14, color: Color(0xFF10B981)),
                    SizedBox(width: 4),
                    Text(
                      'Gelöst',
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
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 17,
          ),
        ),
      ],
    );
  }
}
