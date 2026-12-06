import 'package:material_ui/material_ui.dart';

import '../data/format_specifiers_data.dart';
import '../theme/app_theme.dart';
import '../widgets/c_code_block.dart';

class FormatSpecifiersView extends StatefulWidget {
  const FormatSpecifiersView({super.key});

  @override
  State<FormatSpecifiersView> createState() => _FormatSpecifiersViewState();
}

class _FormatSpecifiersViewState extends State<FormatSpecifiersView> {
  String _selectedCategory = 'Alle';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final filtered = FormatSpecifiersData.entries.where((item) {
      final matchesCat =
          _selectedCategory == 'Alle' || item.category == _selectedCategory;
      if (!matchesCat) return false;
      if (_searchQuery.trim().isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return item.specifier.toLowerCase().contains(q) ||
          item.dataType.toLowerCase().contains(q) ||
          item.meaning.toLowerCase().contains(q);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Kopfbereich
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                cs.primaryContainer.withValues(alpha: 0.9),
                cs.secondaryContainer.withValues(alpha: 0.75),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: cs.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '%...',
                      style: AppTheme.monoStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: cs.onPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Große Übersicht aller %-Formatierer-Kürzel',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Alle Format-Spezifizierer für printf() und scanf() aus Block 125 (und darüber hinaus) – mit Datentyp, kommentiertem Code-Beispiel, exakter Ausgabe und Stolperfallen-Warnung!',
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: cs.onPrimaryContainer.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Suche & Kategorie-Chips
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: const InputDecoration(
                    hintText: 'Kürzel oder Datentyp suchen (z. B. %4d, %x, double, unsigned, pointer)...',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: FormatSpecifiersData.categories.map((cat) {
                    final selected = _selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Schnell-Vergleichsbox: printf vs. scanf Falle!
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFBBF24).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFBBF24).withValues(alpha: 0.45)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.warning_amber_rounded, color: Color(0xFFFBBF24), size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Merke dir den wichtigsten Unterschied zwischen printf und scanf:\n'
                  '• Bei printf("%f", x) klappt %f für float UND double gleichermaßen.\n'
                  '• Bei scanf MUSS der Typ exakt stimmen: float braucht scanf("%f", &f), aber double braucht zwingend scanf("%lf", &d)!',
                  style: TextStyle(fontSize: 13.5, height: 1.5),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        if (filtered.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(28),
              child: Center(
                child: Text('Kein passendes Formatierer-Kürzel zur Suche gefunden.'),
              ),
            ),
          )
        else
          for (final entry in filtered) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: cs.primary.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: cs.primary.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                entry.specifier,
                                style: AppTheme.monoStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: cs.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                entry.dataType,
                                style: AppTheme.monoStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: cs.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: cs.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            entry.category,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      entry.meaning,
                      style: const TextStyle(fontSize: 14.5, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    CCodeBlock(
                      code: entry.codeExample,
                      showLineNumbers: false,
                      caption: 'Ausgabe -> ${entry.exampleOutput}',
                    ),
                    if (entry.importantNote != null) ...[
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline_rounded, size: 17, color: cs.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              entry.importantNote!,
                              style: TextStyle(
                                fontSize: 13,
                                color: cs.onSurfaceVariant,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],
      ],
    );
  }
}
