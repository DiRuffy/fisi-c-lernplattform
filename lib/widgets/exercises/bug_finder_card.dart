import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/course_models.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';
import '../../utils/code_validator.dart';
import '../c_code_block.dart';

class BugFinderCard extends StatefulWidget {
  final BugFinderExercise exercise;
  final int exerciseNumber;
  final bool isReviewMode;

  const BugFinderCard({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
    this.isReviewMode = false,
  });

  @override
  State<BugFinderCard> createState() => _BugFinderCardState();
}

class _BugFinderCardState extends State<BugFinderCard> {
  late final TextEditingController _fixController;
  int? _selectedLineNumber;
  bool _bugSolved = false;
  String? _feedbackMessage;
  bool _feedbackIsSuccess = false;
  int _revealedHints = 0;
  int _attempts = 0;
  bool _revealedFullSolution = false;

  @override
  void initState() {
    super.initState();
    _fixController = TextEditingController();
  }

  @override
  void dispose() {
    _fixController.dispose();
    super.dispose();
  }

  void _onLineClicked(int lineNum) {
    if (_bugSolved) return;
    final lineContent = widget.exercise.buggyLines[lineNum - 1].trim();
    setState(() {
      _selectedLineNumber = lineNum;
      _fixController.text = lineContent;
      _feedbackMessage = null;
    });
  }

  void _verifyFix(ProgressProvider progress) {
    if (_selectedLineNumber == null) {
      setState(() {
        _feedbackIsSuccess = false;
        _feedbackMessage =
            'Schritt 1 fehlt: Klicke zuerst oben im C-Code direkt auf die fehlerhafte Zeile!';
      });
      return;
    }

    if (_selectedLineNumber != widget.exercise.buggyLineNumber) {
      progress.recordWrongAttempt(widget.exercise.id);
      setState(() {
        _attempts += 1;
        _feedbackIsSuccess = false;
        _feedbackMessage =
            'Zeile $_selectedLineNumber ist nicht die Ursache des Bugs. Schau dir die anderen Zeilen im Codeblock noch einmal genau an!';
        if (_revealedHints == 0 && widget.exercise.hints.isNotEmpty) {
          _revealedHints = 1;
        }
      });
      return;
    }

    final codeOk = CodeValidator.checkExactAnswer(
      userInput: _fixController.text,
      acceptedAnswers: widget.exercise.acceptedFixedLines,
      caseSensitive: true,
      normalizeCWhitespace: true,
    );

    if (codeOk) {
      setState(() {
        _bugSolved = true;
        _feedbackIsSuccess = true;
        _feedbackMessage = 'Bug gefunden und sauber behoben! ${widget.exercise.explanation}';
      });
      progress.markExerciseCompleted(
        widget.exercise.id,
        solvedInReview: widget.isReviewMode,
      );
    } else {
      progress.recordWrongAttempt(widget.exercise.id);
      setState(() {
        _attempts += 1;
        _feedbackIsSuccess = false;
        _feedbackMessage =
            'Goldrichtig: Der Bug steckt tatsächlich in Zeile $_selectedLineNumber! Deine eingegebene Korrektur ist aber noch nicht ganz gültig – prüfe Syntax, Operatoren und Semikolon.';
        if (_revealedHints == 0 && widget.exercise.hints.isNotEmpty) {
          _revealedHints = 1;
        }
      });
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
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.bug_report_rounded, size: 15, color: Color(0xFFF59E0B)),
                      const SizedBox(width: 5),
                      Text(
                        'Aufgabe ${widget.exerciseNumber} · ${widget.exercise.typeLabel}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFF59E0B),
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
                          'Bug behoben',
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
              widget.exercise.instructions,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 14),

            if (!_bugSolved && !_revealedFullSolution) ...[
              CCodeBlock(
                code: widget.exercise.buggyCode,
                caption: '1. Klicke auf die fehlerhafte Zeile im Code',
                onLineTap: _onLineClicked,
                selectedLineNumber: _selectedLineNumber,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(
                    Icons.edit_note_rounded,
                    size: 20,
                    color: _selectedLineNumber != null ? cs.primary : cs.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _selectedLineNumber == null
                          ? 'Noch keine Zeile ausgewählt – klicke oben im Code auf die Zeile mit dem Bug.'
                          : 'Ausgewählt: Zeile $_selectedLineNumber – korrigiere jetzt den Code dieser Zeile:',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: _selectedLineNumber != null ? cs.primary : cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _fixController,
                enabled: _selectedLineNumber != null,
                style: AppTheme.monoStyle(fontSize: 14),
                onSubmitted: (_) => _verifyFix(progress),
                decoration: InputDecoration(
                  hintText: 'Korrigierte C-Zeile hier eingeben...',
                  prefixText: _selectedLineNumber != null ? 'Z.$_selectedLineNumber: ' : null,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => _verifyFix(progress),
                    icon: const Icon(Icons.build_circle_rounded, size: 18),
                    label: const Text('Bugfix testen'),
                  ),
                  if (_revealedHints < widget.exercise.hints.length)
                    OutlinedButton.icon(
                      onPressed: () => setState(() => _revealedHints += 1),
                      icon: const Icon(Icons.tips_and_updates_outlined, size: 18),
                      label: Text('Tipp ${_revealedHints + 1} anzeigen'),
                    ),
                  if (_attempts >= 1)
                    TextButton.icon(
                      onPressed: () => setState(() => _revealedFullSolution = true),
                      icon: const Icon(Icons.visibility_outlined, size: 18),
                      label: const Text('Reparierten Code zeigen'),
                    ),
                ],
              ),
            ],

            if (_revealedHints > 0 && !_bugSolved) ...[
              const SizedBox(height: 12),
              for (int i = 0; i < _revealedHints; i++)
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
                    child: Text(
                      widget.exercise.hints[i],
                      style: const TextStyle(fontSize: 13.5, height: 1.45),
                    ),
                  ),
                ),
            ],

            if (_feedbackMessage != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: (_feedbackIsSuccess
                          ? const Color(0xFF10B981)
                          : const Color(0xFFEF4444))
                      .withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: (_feedbackIsSuccess
                            ? const Color(0xFF10B981)
                            : const Color(0xFFEF4444))
                        .withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      _feedbackIsSuccess
                          ? Icons.check_circle_rounded
                          : Icons.error_outline_rounded,
                      color: _feedbackIsSuccess
                          ? const Color(0xFF10B981)
                          : const Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _feedbackMessage!,
                        style: const TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            if (_bugSolved || _revealedFullSolution) ...[
              const SizedBox(height: 14),
              CCodeBlock(
                code: widget.exercise.fullFixedCode,
                caption: 'Reparierter Code (Zeile ${widget.exercise.buggyLineNumber} hervorgehoben)',
                highlightedSuccessLine: widget.exercise.buggyLineNumber,
                showIdeTestButton: true,
              ),
              if (_revealedFullSolution && !_bugSolved) ...[
                const SizedBox(height: 10),
                Text(
                  widget.exercise.explanation,
                  style: TextStyle(fontSize: 13.5, color: cs.onSurfaceVariant, height: 1.5),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _revealedFullSolution = false;
                      _feedbackMessage = null;
                    });
                  },
                  icon: const Icon(Icons.edit_rounded, size: 16),
                  label: const Text('Jetzt selbst eintippen & XP sichern'),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
