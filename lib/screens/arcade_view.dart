import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/arcade_data.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';

enum _ArcadeMode { bouncer, formatter, flashcards }

class ArcadeView extends StatefulWidget {
  const ArcadeView({super.key});

  @override
  State<ArcadeView> createState() => _ArcadeViewState();
}

class _ArcadeViewState extends State<ArcadeView> {
  _ArcadeMode _mode = _ArcadeMode.bouncer;

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Arcade Hero Banner
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF6D28D9).withValues(alpha: 0.85),
                cs.primaryContainer.withValues(alpha: 0.85),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cs.primary.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('🎮', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'C-Arcade: Spielend Block 125 meistern!',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Trainiere Variablen-Regeln (snake_case), alle Formatierer (%4d, %x, %.2f) und Kernkonzepte im Highscore-Modus – jedes Spiel bringt dir echte XP und schaltet Trophäen frei!',
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: Colors.white.withValues(alpha: 0.92),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  _HighscoreChip(
                    label: '🐍 Türsteher-Rekord',
                    value: '${progress.bouncerHighscore} / ${ArcadeData.bouncerItems.length}',
                  ),
                  _HighscoreChip(
                    label: '🎯 Formatierer-Rekord',
                    value: '${progress.formatterHighscore} Pkt.',
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // Spiel-Auswahl
        SegmentedButton<_ArcadeMode>(
          segments: const [
            ButtonSegment(
              value: _ArcadeMode.bouncer,
              icon: Icon(Icons.security_rounded, size: 18),
              label: Text('Variablen-Türsteher'),
            ),
            ButtonSegment(
              value: _ArcadeMode.formatter,
              icon: Icon(Icons.bolt_rounded, size: 18),
              label: Text('Formatierer-Sprint'),
            ),
            ButtonSegment(
              value: _ArcadeMode.flashcards,
              icon: Icon(Icons.style_rounded, size: 18),
              label: Text('3D-Flip-Karten'),
            ),
          ],
          selected: {_mode},
          onSelectionChanged: (sel) => setState(() => _mode = sel.first),
        ),

        const SizedBox(height: 20),

        switch (_mode) {
          _ArcadeMode.bouncer => const _VariableBouncerGame(),
          _ArcadeMode.formatter => const _FormatterSprintGame(),
          _ArcadeMode.flashcards => const _FlashcardsTrainer(),
        },
      ],
    );
  }
}

class _HighscoreChip extends StatelessWidget {
  final String label;
  final String value;

  const _HighscoreChip({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Text(
        '$label: $value',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12.5,
        ),
      ),
    );
  }
}

// ============================================================================
// MINI-GAME 1: VARIABLEN-TÜRSTEHER (Kapitel 2.1)
// ============================================================================
class _VariableBouncerGame extends StatefulWidget {
  const _VariableBouncerGame();

  @override
  State<_VariableBouncerGame> createState() => _VariableBouncerGameState();
}

class _VariableBouncerGameState extends State<_VariableBouncerGame> {
  int _index = 0;
  int _score = 0;
  bool? _lastWasCorrect;
  String? _lastFeedback;
  bool _finished = false;

  void _judge(bool allowIn, ProgressProvider progress) {
    final item = ArcadeData.bouncerItems[_index];
    final correct = (allowIn == item.isValidAndClean);

    setState(() {
      if (correct) _score += 1;
      _lastWasCorrect = correct;
      _lastFeedback = item.reason;
    });
  }

  void _next(ProgressProvider progress) {
    if (_index + 1 >= ArcadeData.bouncerItems.length) {
      progress.recordBouncerScore(_score);
      setState(() {
        _finished = true;
      });
    } else {
      setState(() {
        _index += 1;
        _lastWasCorrect = null;
        _lastFeedback = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _lastWasCorrect = null;
      _lastFeedback = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.read<ProgressProvider>();
    final cs = Theme.of(context).colorScheme;
    final total = ArcadeData.bouncerItems.length;

    if (_finished) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Text(
                _score >= 10 ? '🏆' : (_score >= 8 ? '🐍' : '💪'),
                style: const TextStyle(fontSize: 52),
              ),
              const SizedBox(height: 12),
              Text(
                'Schicht beendet! $_score von $total Bezeichnern richtig geprüft!',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _score >= 8
                    ? 'Stark! Du hast ein messerscharfes Auge für snake_case, Keywords und Sonderzeichen!'
                    : 'Fast! Denk dran: Keine Ziffer am Anfang, keine Operatoren (-, &, /) und keine C-Keywords!',
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 14.5),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Noch eine Runde spielen'),
              ),
            ],
          ),
        ),
      );
    }

    final current = ArcadeData.bouncerItems[_index];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kandidat ${_index + 1} / $total',
                  style: TextStyle(fontWeight: FontWeight.w700, color: cs.primary),
                ),
                Text(
                  'Treffer: $_score',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF10B981),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: (_index + 1) / total,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Du bist der Compiler-Türsteher! Darf dieser Bezeichner in unseren C-Club (Kapitel 2.1)?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: cs.primary.withValues(alpha: 0.4), width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text(
                current.identifier,
                style: AppTheme.monoStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: cs.primary,
                ),
              ),
            ),
            const SizedBox(height: 22),

            if (_lastWasCorrect == null)
              Wrap(
                spacing: 16,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: () => _judge(false, progress),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4444),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    ),
                    icon: const Icon(Icons.block_rounded),
                    label: const Text(
                      'Rauswurf (Verboten!)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _judge(true, progress),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    ),
                    icon: const Icon(Icons.check_circle_rounded),
                    label: const Text(
                      'Reinlassen (Gültig!)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              )
            else ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: (_lastWasCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                      .withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _lastWasCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _lastWasCorrect! ? Icons.celebration_rounded : Icons.error_outline_rounded,
                      color: _lastWasCorrect! ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${_lastWasCorrect! ? "Richtig entschieden!" : "Knapp daneben!"} $_lastFeedback',
                        style: const TextStyle(fontSize: 14, height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _next(progress),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: Text(_index + 1 >= total ? 'Auswertung anzeigen' : 'Nächster Kandidat'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// MINI-GAME 2: FORMATIERER-SPRINT (Kapitel 3.1)
// ============================================================================
class _FormatterSprintGame extends StatefulWidget {
  const _FormatterSprintGame();

  @override
  State<_FormatterSprintGame> createState() => _FormatterSprintGameState();
}

class _FormatterSprintGameState extends State<_FormatterSprintGame> {
  int _qIndex = 0;
  int _points = 0;
  int _streak = 0;
  int? _picked;
  bool _done = false;

  void _pick(int choiceIdx, ProgressProvider progress) {
    if (_picked != null) return;
    final q = ArcadeData.formatterQuestions[_qIndex];
    final right = choiceIdx == q.correctIndex;
    setState(() {
      _picked = choiceIdx;
      if (right) {
        _streak += 1;
        _points += 10 + (_streak >= 3 ? 5 : 0);
      } else {
        _streak = 0;
      }
    });
  }

  void _nextQuestion(ProgressProvider progress) {
    if (_qIndex + 1 >= ArcadeData.formatterQuestions.length) {
      progress.recordFormatterScore(_points);
      setState(() {
        _done = true;
      });
    } else {
      setState(() {
        _qIndex += 1;
        _picked = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _qIndex = 0;
      _points = 0;
      _streak = 0;
      _picked = null;
      _done = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.read<ProgressProvider>();
    final cs = Theme.of(context).colorScheme;
    final total = ArcadeData.formatterQuestions.length;

    if (_done) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Text('🎯', style: TextStyle(fontSize: 52)),
              const SizedBox(height: 12),
              Text(
                'Sprint abgeschlossen: $_points Punkte erreicht!',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _points >= 70
                    ? 'Scharfschütze! Die Formatierer-Tabelle aus Kapitel 3.1 sitzt wie eine Eins!'
                    : 'Guter Lauf! Ab 70 Punkten schaltest du die Trophäe „Formatierer-Ass“ frei!',
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 14.5),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Highscore jagen'),
              ),
            ],
          ),
        ),
      );
    }

    final q = ArcadeData.formatterQuestions[_qIndex];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              children: [
                Text(
                  'Frage ${_qIndex + 1} / $total',
                  style: TextStyle(fontWeight: FontWeight.w700, color: cs.primary),
                ),
                Text(
                  'Punkte: $_points  ${_streak >= 2 ? "· 🔥 ${_streak}x Serie!" : ""}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              q.task,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF090E1A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Text(
                q.exampleCode,
                style: AppTheme.monoStyle(
                  fontSize: 15,
                  color: const Color(0xFF38BDF8),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(q.choices.length, (i) {
                Color? btnColor;
                if (_picked != null) {
                  if (i == q.correctIndex) {
                    btnColor = const Color(0xFF10B981);
                  } else if (i == _picked) {
                    btnColor = const Color(0xFFEF4444);
                  }
                }
                return SizedBox(
                  width: 140,
                  child: FilledButton.tonal(
                    onPressed: _picked == null ? () => _pick(i, progress) : null,
                    style: btnColor != null
                        ? FilledButton.styleFrom(
                            backgroundColor: btnColor,
                            disabledBackgroundColor: btnColor,
                            disabledForegroundColor: Colors.white,
                          )
                        : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        q.choices[i],
                        style: AppTheme.monoStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            if (_picked != null) ...[
              const SizedBox(height: 16),
              Text(
                '${_picked == q.correctIndex ? "✅ Volltreffer!" : "❌ Nicht ganz!"} ${q.tip}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.icon(
                  onPressed: () => _nextQuestion(progress),
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(_qIndex + 1 >= total ? 'Ergebnis ansehen' : 'Weiter'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// MINI-GAME 3: 3D-FLIP-LERNKARTEN (Kapitel 1 bis 8)
// ============================================================================
class _FlashcardsTrainer extends StatefulWidget {
  const _FlashcardsTrainer();

  @override
  State<_FlashcardsTrainer> createState() => _FlashcardsTrainerState();
}

class _FlashcardsTrainerState extends State<_FlashcardsTrainer> {
  int _cardIdx = 0;
  bool _showBack = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final card = ArcadeData.flashcards[_cardIdx];
    final total = ArcadeData.flashcards.length;

    return Column(
      children: [
        GestureDetector(
          onTap: () => setState(() => _showBack = !_showBack),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _showBack ? math.pi : 0),
            duration: const Duration(milliseconds: 380),
            curve: Curves.easeInOutCubic,
            builder: (context, angle, _) {
              final isBackVisible = angle >= (math.pi / 2);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(angle),
                child: Card(
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 240),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: LinearGradient(
                        colors: isBackVisible
                            ? [
                                const Color(0xFF065F46).withValues(alpha: 0.35),
                                cs.surface,
                              ]
                            : [
                                cs.primaryContainer.withValues(alpha: 0.45),
                                cs.surface,
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: isBackVisible
                          ? (Matrix4.identity()..rotateY(math.pi))
                          : Matrix4.identity(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: cs.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${card.chapterTag} · ${isBackVisible ? "ANTWORT" : "FRAGE (Klicken zum Umdrehen)"}',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: cs.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            isBackVisible ? card.backAnswer : card.frontQuestion,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isBackVisible ? 16.5 : 18.5,
                              fontWeight: FontWeight.w700,
                              height: 1.5,
                            ),
                          ),
                          if (isBackVisible && card.codeHint != null) ...[
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF090E1A),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                card.codeHint!,
                                style: AppTheme.monoStyle(
                                  fontSize: 13.5,
                                  color: const Color(0xFF34D399),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 18),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.touch_app_rounded, size: 16, color: cs.onSurfaceVariant),
                              const SizedBox(width: 6),
                              Text(
                                'Karte antippen zum Umdrehen',
                                style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: _cardIdx > 0
                  ? () => setState(() {
                        _cardIdx -= 1;
                        _showBack = false;
                      })
                  : null,
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('Vorherige'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                'Karte ${_cardIdx + 1} / $total',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            FilledButton.icon(
              onPressed: () => setState(() {
                _cardIdx = (_cardIdx + 1) % total;
                _showBack = false;
              }),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: const Text('Nächste'),
            ),
          ],
        ),
      ],
    );
  }
}
