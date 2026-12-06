import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/progress_provider.dart';
import '../widgets/c_code_block.dart';

class CheatsheetView extends StatelessWidget {
  const CheatsheetView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final progress = context.read<ProgressProvider>();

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
                  'Deine voll kommentierte Gedächtnisstütze zu allen 8 Kapiteln inkl. Stack vs. Heap & malloc()/free() – direkt in der App nachschlagbar!',
                  style: TextStyle(fontSize: 14.5, color: cs.onSurfaceVariant, height: 1.5),
                ),
                const SizedBox(height: 14),
                FilledButton.tonalIcon(
                  onPressed: () => progress.selectNavIndex(12),
                  icon: const Icon(Icons.percent_rounded, size: 18),
                  label: const Text('Zur großen %-Formatierer-Kürzel-Übersicht wechseln'),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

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
                  code: '''// Standard & mit allen Warnungen (-Wall, Reihenfolge der Flags egal!):
gcc hello.c -o hello
gcc hello.c -Wall -o hello

// Variablen in kleinem snake_case, Konstanten komplett GROSS:
int messwert_cm = 5;       // Erlaubt (ebenso _call_me_ishmael, num42_return_val)
const int MAX_LENGTH = 100; // Verboten waeren: main-var, too&late, 4wall!

// Speicherbedarf & expliziter Typecast (22/7):
printf("int: %d Byte\\n", (int)sizeof(int)); // Cast auf (int) passend fuer %d
double grob = 22 / 7;         // -> 3.0000 (Ganzzahldivision schneidet ab!)
double genau = (double)22 / 7; // -> 3.1429 (Explicit Cast vor der Division!)''',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3 bis 5 · Ein-/Ausgabe (printf / scanf), Verzweigungen & Schleifen',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                const CCodeBlock(
                  showLineNumbers: false,
                  caption: 'Wichtig: Adressoperator & bei scanf & doppeltes == bei Vergleichen!',
                  code: '''int num = 0;
scanf("%i", &num); // & liefert den Speicherort von num im RAM!
printf("4 Stellen: [%4d] | Hex: %x | Oktal: %o\\n", num, num, num);

// Verzweigung: IMMER == zum Vergleichen und && fuer Bereiche nutzen!
if (num >= 1 && num <= 100) {
    printf("Im Zielbereich!\\n");
}

// Zaehlschleife (KEIN Semikolon direkt hinter der runden Klammer!):
for (int i = 0; i < 5; i++) {
    printf("Durchlauf %d\\n", i);
}''',
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '6 bis 8 · Pointer, Stack vs. Heap (malloc/free), Arrays & Funktionen',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                const CCodeBlock(
                  showLineNumbers: false,
                  caption: 'Speicher-Meisterschaft auf einen Blick',
                  code: '''#include <stdlib.h> // Pflicht fuer malloc() und free()!

// 1. Pointer auf Stack-Variable:
int zahl = 42;
int *ptr = &zahl; // & holt Adresse
*ptr = 99;        // * aendert den Wert am Zielort (zahl ist jetzt 99!)

// 2. Dynamischer Speicher auf dem Heap (inkl. NULL-Check & free!):
int *heap_arr = malloc(10 * sizeof(int)); // Platz fuer 10 ints auf dem Heap
if (heap_arr != NULL) {
    heap_arr[0] = 123; // Zugriff bequem wie bei einem normalen Array!
    free(heap_arr);    // Pflicht: Gibt Speicher frei (verhindert Memory Leak!)
    heap_arr = NULL;   // Schutz gegen Use-After-Free
}

// 3. Strings (immer +1 Byte fuer das Stopp-Nullbyte '\\0'!) & Funktionen:
char wort[6] = "Hallo"; // 5 sichtbare Zeichen + '\\0' = 6 Bytes''',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
