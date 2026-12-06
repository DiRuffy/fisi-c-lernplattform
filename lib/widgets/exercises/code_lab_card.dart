import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/course_models.dart';
import '../../providers/progress_provider.dart';
import '../../theme/app_theme.dart';
import '../c_code_block.dart';

class CodeLabCard extends StatefulWidget {
  final CodeLabExercise exercise;
  final int exerciseNumber;
  final bool isReviewMode;

  const CodeLabCard({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
    this.isReviewMode = false,
  });

  @override
  State<CodeLabCard> createState() => _CodeLabCardState();
}

class _CodeLabCardState extends State<CodeLabCard> {
  late final TextEditingController _codeController;
  List<bool>? _ruleResults;
  bool _allPassed = false;
  bool _showSolution = false;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController(text: widget.exercise.starterCode);
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  /// Entfernt C-Kommentare (//... und /*...*/), damit TODO-Kommentare keine Regeln fälschlich erfüllen.
  String _stripComments(String source) {
    final noBlock = source.replaceAll(RegExp(r'/\*[\s\S]*?\*/'), '');
    final lines = noBlock.split('\n').map((line) {
      bool inQuotes = false;
      for (int i = 0; i < line.length - 1; i++) {
        if (line[i] == '"' && (i == 0 || line[i - 1] != r'\')) {
          inQuotes = !inQuotes;
        }
        if (!inQuotes && line[i] == '/' && line[i + 1] == '/') {
          return line.substring(0, i);
        }
      }
      return line;
    });
    return lines.join('\n');
  }

  void _runAndCheckCode(ProgressProvider progress) {
    final cleanCode = _stripComments(_codeController.text);
    final results = widget.exercise.checkRules.map((rule) {
      final regex = RegExp(rule.regExpPattern, multiLine: true, dotAll: true);
      return regex.hasMatch(cleanCode);
    }).toList();

    final passedAll = results.every((ok) => ok);

    setState(() {
      _ruleResults = results;
      _allPassed = passedAll;
    });

    if (passedAll) {
      progress.markExerciseCompleted(
        widget.exercise.id,
        solvedInReview: widget.isReviewMode,
      );
    } else {
      progress.recordWrongAttempt(widget.exercise.id);
    }
  }

  void _resetToStarter() {
    setState(() {
      _codeController.text = widget.exercise.starterCode;
      _ruleResults = null;
      _allPassed = false;
    });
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
                    color: const Color(0xFF10B981).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.terminal_rounded, size: 15, color: Color(0xFF10B981)),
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
                          'Labor gemeistert',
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

            // Live-Checkliste der Anforderungen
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
                    'Anforderungs-Checkliste (wird direkt hier in der App geprüft):',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                      color: cs.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (int i = 0; i < widget.exercise.checkRules.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            _ruleResults == null
                                ? Icons.radio_button_unchecked_rounded
                                : (_ruleResults![i]
                                    ? Icons.check_circle_rounded
                                    : Icons.error_outline_rounded),
                            size: 18,
                            color: _ruleResults == null
                                ? cs.onSurfaceVariant
                                : (_ruleResults![i]
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFF59E0B)),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.exercise.checkRules[i].requirementLabel,
                                  style: const TextStyle(fontSize: 14, height: 1.45),
                                ),
                                if (_ruleResults != null && !_ruleResults![i])
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: Text(
                                      '💡 Tipp: ${widget.exercise.checkRules[i].hintIfMissing}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: Color(0xFFFBBF24),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Integrierter C-Code-Editor direkt in der Web-App!
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF090E1A),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _allPassed ? const Color(0xFF10B981) : cs.outline,
                  width: _allPassed ? 1.8 : 1,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    color: const Color(0xFF11192C),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.edit_note_rounded, size: 18, color: Color(0xFF38BDF8)),
                            const SizedBox(width: 6),
                            Text(
                              'labor.c – Direkt hier im Editor ergänzen:',
                              style: AppTheme.monoStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF38BDF8),
                              ),
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: _resetToStarter,
                          style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                          icon: const Icon(Icons.refresh_rounded, size: 15),
                          label: const Text('Starter-Code zurücksetzen', style: TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                  TextField(
                    controller: _codeController,
                    maxLines: null,
                    minLines: 11,
                    style: AppTheme.monoStyle(
                      fontSize: 13.5,
                      color: const Color(0xFFE2E8F0),
                    ),
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFF090E1A),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => _runAndCheckCode(progress),
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: const Text('Code prüfen & ausführen'),
                ),
                OutlinedButton.icon(
                  onPressed: () => setState(() => _showSolution = !_showSolution),
                  icon: Icon(
                    _showSolution ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                    size: 18,
                  ),
                  label: Text(
                    _showSolution ? 'Musterlösung ausblenden' : 'Musterlösung vergleichen',
                  ),
                ),
                if (_showSolution)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _codeController.text = widget.exercise.solutionCode;
                      });
                    },
                    icon: const Icon(Icons.download_done_rounded, size: 17),
                    label: const Text('Musterlösung in Editor übernehmen'),
                  ),
              ],
            ),

            // Integriertes In-App Terminal bei erfolgreichem Check!
            if (_allPassed) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF05130E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF10B981)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.check_circle_rounded, color: Color(0xFF34D399), size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            r'$ gcc labor.c -Wall -o labor && ./labor  (0 Warnungen!)',
                            style: AppTheme.monoStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF34D399),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(color: Color(0xFF064E3B), height: 1),
                    ),
                    SelectableText(
                      widget.exercise.simulatedTerminalOutput,
                      style: AppTheme.monoStyle(
                        fontSize: 13.5,
                        color: const Color(0xFFE2E8F0),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            if (_showSolution) ...[
              const SizedBox(height: 16),
              CCodeBlock(
                code: widget.exercise.solutionCode,
                caption: 'Vollständig kommentierte Musterlösung',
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
          ],
        ),
      ),
    );
  }
}
