import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/course_models.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';
import '../../utils/code_validator.dart';
import '../c_code_block.dart';

class ExactInputCard extends StatefulWidget {
  final ExactInputExercise exercise;
  final int exerciseNumber;
  final bool isReviewMode;

  const ExactInputCard({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
    this.isReviewMode = false,
  });

  @override
  State<ExactInputCard> createState() => _ExactInputCardState();
}

class _ExactInputCardState extends State<ExactInputCard> {
  late final TextEditingController _controller;
  bool? _isCorrect;
  int _revealedHintsCount = 0;
  int _attempts = 0;
  bool _showSolution = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkInput(ProgressProvider progress) {
    final text = _controller.text;
    if (text.trim().isEmpty) return;

    final matched = CodeValidator.checkExactAnswer(
      userInput: text,
      acceptedAnswers: widget.exercise.acceptedAnswers,
      caseSensitive: widget.exercise.caseSensitive,
      normalizeCWhitespace: widget.exercise.normalizeCWhitespace,
    );

    setState(() {
      _attempts += 1;
      _isCorrect = matched;
      if (matched) {
        _showSolution = true;
      } else if (_revealedHintsCount == 0 && widget.exercise.hints.isNotEmpty) {
        _revealedHintsCount = 1; // Automatisch ersten Tipp einblenden
      }
    });

    if (matched) {
      progress.markExerciseCompleted(
        widget.exercise.id,
        solvedInReview: widget.isReviewMode,
      );
    } else {
      progress.recordWrongAttempt(widget.exercise.id);
    }
  }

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
                    color: cs.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.keyboard_alt_rounded, size: 14, color: cs.primary),
                      const SizedBox(width: 5),
                      Text(
                        'Aufgabe ${widget.exerciseNumber} · ${widget.exercise.typeLabel}',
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
              widget.exercise.title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.exercise.prompt,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),

            if (widget.exercise.codeSnippet != null) ...[
              const SizedBox(height: 14),
              CCodeBlock(
                code: widget.exercise.codeSnippet!,
                showIdeTestButton: true,
              ),
            ],

            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              style: AppTheme.monoStyle(fontSize: 14),
              onSubmitted: (_) => _checkInput(progress),
              decoration: InputDecoration(
                hintText: widget.exercise.placeholder,
                prefixIcon: const Icon(Icons.chevron_right_rounded),
              ),
            ),

            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => _checkInput(progress),
                  icon: const Icon(Icons.fact_check_rounded, size: 18),
                  label: const Text('Lösung prüfen'),
                ),
                if (_revealedHintsCount < widget.exercise.hints.length)
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _revealedHintsCount += 1;
                      });
                    },
                    icon: const Icon(Icons.tips_and_updates_outlined, size: 18),
                    label: Text('Tipp ${_revealedHintsCount + 1} anzeigen'),
                  ),
                if (_attempts >= 1 && !_showSolution)
                  TextButton.icon(
                    onPressed: () => setState(() => _showSolution = true),
                    icon: const Icon(Icons.visibility_outlined, size: 18),
                    label: const Text('Musterlösung anzeigen'),
                  ),
              ],
            ),

            // Gestufte Hinweise
            if (_revealedHintsCount > 0) ...[
              const SizedBox(height: 14),
              for (int i = 0; i < _revealedHintsCount; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBBF24).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: const Color(0xFFFBBF24).withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.lightbulb_rounded,
                          size: 18,
                          color: Color(0xFFFBBF24),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.exercise.hints[i],
                            style: const TextStyle(fontSize: 13.5, height: 1.45),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],

            // Feedback-Box bei Prüfung
            if (_isCorrect != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: (_isCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                      .withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: (_isCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                        .withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      _isCorrect! ? Icons.check_circle_rounded : Icons.error_outline_rounded,
                      color: _isCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _isCorrect!
                            ? 'Exakt gelöst! ${widget.exercise.explanation}'
                            : 'Noch nicht ganz exakt. Prüfe Groß-/Kleinschreibung, Sonderzeichen und Formatierung anhand der Tipps!',
                        style: const TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Musterlösung & Begründung
            if (_showSolution) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Musterlösung:',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: cs.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    SelectableText(
                      widget.exercise.sampleSolution,
                      style: AppTheme.monoStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF34D399),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.exercise.explanation,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.45,
                        color: cs.onSurfaceVariant,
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
