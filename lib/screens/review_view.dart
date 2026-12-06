import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/progress_provider.dart';
import '../widgets/exercises/exercise_card_builder.dart';

class ReviewView extends StatelessWidget {
  const ReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final reviewList = progress.reviewExercises;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.replay_circle_filled_rounded,
                      color: Color(0xFFF59E0B),
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Wiederholung & Fehler-Training (Spaced Repetition)',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Aufgaben, bei denen ein Fehlversuch auftrat, landen automatisch hier. Wenn du sie jetzt fehlerfrei löst, erhältst du +10 Bonus-XP und die Aufgabe gilt als sicher gemeistert!',
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.5,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        if (reviewList.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
              child: Column(
                children: [
                  const Icon(
                    Icons.verified_rounded,
                    size: 56,
                    color: Color(0xFF10B981),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Keine offenen Wiederholungs-Aufgaben!',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Aktuell stehen keine falsch beantworteten Aufgaben auf deiner Wiederholungsliste. Arbeite weiter in den 8 Kapiteln oder hol dir Highscores in der C-Arcade!',
                    style: TextStyle(
                      fontSize: 14.5,
                      color: cs.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () =>
                        progress.selectNavIndex(progress.recommendedNextDay),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text('Zu Kapitel ${progress.recommendedNextDay} wechseln'),
                  ),
                ],
              ),
            ),
          )
        else
          for (int i = 0; i < reviewList.length; i++) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 6),
                  child: Text(
                    'Aus Kapitel ${reviewList[i].dayNumber}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                      color: cs.primary,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => progress.removeFromReview(reviewList[i].id),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Aus Liste entfernen'),
                ),
              ],
            ),
            ExerciseCardBuilder(
              key: ValueKey('review_${reviewList[i].id}'),
              exercise: reviewList[i],
              exerciseNumber: i + 1,
              isReviewMode: true,
            ),
            const SizedBox(height: 18),
          ],
      ],
    );
  }
}
