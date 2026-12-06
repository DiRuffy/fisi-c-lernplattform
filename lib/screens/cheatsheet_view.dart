import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/c_code_block.dart';

class CheatsheetView extends StatelessWidget {
  const CheatsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    const formatRows = [
      ('%d, %4d', 'dezimale Ganzzahl (mit min. 4 Stellen Breite)'),
      ('%i', 'Ganzzahl (in printf wie %d; in scanf auch Hex/Oktal)'),
      ('%u', 'unsigned int (vorzeichenlose Ganzzahl)'),
      ('%lu', 'unsigned long'),
      ('%hd', 'short (kleine Ganzzahl)'),
      ('%x, %o', 'Hexadezimal (Basis 16), Oktal (Basis 8)'),
      ('%f, %.2f', 'Kommazahl (mit Anzahl Stellen nach dem Punkt)'),
      ('%c, %s', 'einzelnes Zeichen (\'A\'), Zeichenkette ("Text")'),
      ('%p', 'Speicheradresse eines Pointers'),
    ];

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
                    const Text('📋', style: TextStyle(fontSize: 26)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Spickzettel: 125 Grundlagen Programmieren mit C',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Deine kompakte Gedächtnisstütze zu allen 8 Kapiteln der Kurs-Übersicht – perfekt zum schnellen Nachschlagen beim Lösen der Aufgaben!',
                  style: TextStyle(fontSize: 14.5, color: cs.onSurfaceVariant, height: 1.5),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // 1. Kompilieren & Regeln
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '1 & 2 · Kompiliervorgang, Variablen-Regeln & Type Conversion',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                const CCodeBlock(
                  showLineNumbers: false,
                  caption: 'Kompilierkette: hello.c -> hello.obj -> hello.exe',
                  code: '''// Standard & mit allen Warnungen (-Wall, Reihenfolge egal!):
gcc hello.c -o hello
gcc hello.c -Wall -o hello

// Variablen in snake_case, Konstanten GROSS:
int messwert_cm = 5;
const int MAX_LENGTH = 100;

// Speicherbedarf & expliziter Typecast (22/7):
printf("int: %d Byte\\n", (int)sizeof(int));
double grob = 22 / 7;         // -> 3.0000 (Ganzzahldivision!)
double genau = (double)22 / 7; // -> 3.1429 (Explicit Cast!)''',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // 3. Formatierer-Tabelle aus dem Skript
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3 · Formatierer-Tabelle (printf) & Eingabe über scanf',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: cs.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < formatRows.length; i++)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: i.isEven
                                ? cs.surfaceContainerHighest.withValues(alpha: 0.35)
                                : Colors.transparent,
                            border: i < formatRows.length - 1
                                ? Border(bottom: BorderSide(color: cs.outlineVariant))
                                : null,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 95,
                                child: Text(
                                  formatRows[i].$1,
                                  style: AppTheme.monoStyle(
                                    fontWeight: FontWeight.w700,
                                    color: cs.primary,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  formatRows[i].$2,
                                  style: const TextStyle(fontSize: 13.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const CCodeBlock(
                  showLineNumbers: false,
                  caption: 'Wichtig bei scanf: Adressoperator & nicht vergessen!',
                  code: '''int num = 0;
scanf("%i", &num);
printf("Der eingegebene Wert ist %d\\n", num);''',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // 4 bis 8 Kurzreferenz
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '4 bis 8 · Kontrollstrukturen, Pointer, Arrays & Funktionen',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                const CCodeBlock(
                  showLineNumbers: false,
                  caption: 'Die wichtigsten Muster auf einen Blick',
                  code: '''// Kap. 4 & 5: Verzweigung & Iteration
if (wert >= 1 && wert <= 100) { /* ... */ }
for (int i = 0; i < 10; i++) { /* ... */ }

// Kap. 6: Pointer (Zeiger)
int zahl = 42;
int *ptr = &zahl; // & holt Adresse
*ptr = 99;        // * aendert Zielwert (zahl ist jetzt 99!)

// Kap. 7: Arrays (Index 0..n-1) & Strings (inkl. '\\0'!)
int daten[3] = {10, 20, 30};
char wort[6] = "Hallo"; // 5 Buchstaben + 1 Nullbyte '\\0'

// Kap. 8: Funktionen
int verdopple(int x) {
    return x * 2;
}''',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
