import '../models/course_models.dart';

class ArcadeData {
  static const List<Achievement> achievements = [
    Achievement(
      id: 'ach_first_step',
      emoji: '🚀',
      title: 'Hello World!',
      description: 'Deine allererste Aufgabe erfolgreich gelöst.',
    ),
    Achievement(
      id: 'ach_kr_heir',
      emoji: '📘',
      title: 'K&R-Erbe',
      description: 'Kapitel 1 (Axiomatik & Compiler) komplett abgeschlossen.',
    ),
    Achievement(
      id: 'ach_snake_bouncer',
      emoji: '🐍',
      title: 'snake_case_profi',
      description: 'Mindestens 8 Treffer im Mini-Game „Variablen-Türsteher“ geschafft!',
    ),
    Achievement(
      id: 'ach_format_sniper',
      emoji: '🎯',
      title: 'Formatierer-Ass',
      description: 'Im „Formatierer-Sprint“ mindestens 70 Punkte geknackt!',
    ),
    Achievement(
      id: 'ach_combo_3',
      emoji: '🔥',
      title: 'Heißer Lauf (3x Combo)',
      description: '3 Aufgaben hintereinander im ersten Versuch fehlerfrei gelöst!',
    ),
    Achievement(
      id: 'ach_combo_6',
      emoji: '⚡',
      title: 'Unaufhaltsam (6x Combo)',
      description: '6 Aufgaben am Stück ohne einzigen Fehlversuch gerockt!',
    ),
    Achievement(
      id: 'ach_pointer_tamer',
      emoji: '🧭',
      title: 'Pointer-Bändiger',
      description: 'Kapitel 6 (Pointer – Zeiger) vollständig gemeistert.',
    ),
    Achievement(
      id: 'ach_block_125_legend',
      emoji: '👑',
      title: 'Block-125-Legende',
      description: 'Alle 8 Kapitel der Übersicht zu 100 % abgeschlossen!',
    ),
  ];

  /// Mini-Game 1: Variablen-Türsteher (exakt nach Abschnitt 2.1 der Übersicht!)
  static const List<VariableBouncerItem> bouncerItems = [
    VariableBouncerItem(
      identifier: 'messwert_cm',
      isValidAndClean: true,
      reason: 'Vorbildlich! Buchstaben + Unterstrich im sauberen snake_case.',
    ),
    VariableBouncerItem(
      identifier: 'main-var',
      isValidAndClean: false,
      reason: 'Rauswurf! Der Bindestrich (-) gilt in C als Minus-Rechnung!',
    ),
    VariableBouncerItem(
      identifier: 'num42_return_val',
      isValidAndClean: true,
      reason: 'Reinlassen! Ziffern in der Mitte sind erlaubt und "return" ist hier nur Teilwort.',
    ),
    VariableBouncerItem(
      identifier: '4wall',
      isValidAndClean: false,
      reason: 'Rauswurf! Ein Variablenname darf NIEMALS mit einer Ziffer starten.',
    ),
    VariableBouncerItem(
      identifier: '_call_me_ishmael',
      isValidAndClean: true,
      reason: 'Erlaubt! Start mit Unterstrich + snake_case (Klassiker aus dem Skript!).',
    ),
    VariableBouncerItem(
      identifier: 'too&late',
      isValidAndClean: false,
      reason: 'Rauswurf! Das & ist der reservierte Adress-/Bit-Operator!',
    ),
    VariableBouncerItem(
      identifier: 'EULER_KONSTANTE',
      isValidAndClean: true,
      reason: 'Perfekt für Konstanten: Großbuchstaben mit Unterstrich!',
    ),
    VariableBouncerItem(
      identifier: 'while',
      isValidAndClean: false,
      reason: 'Streng verboten! "while" ist ein reserviertes C-Keyword.',
    ),
    VariableBouncerItem(
      identifier: 'MAX_LENGTH',
      isValidAndClean: true,
      reason: 'Top! Exakte Konstanten-Schreibweise laut Kapitel 2.1.',
    ),
    VariableBouncerItem(
      identifier: 'preis/stueck',
      isValidAndClean: false,
      reason: 'Rauswurf! Der Schrägstrich (/) ist der Divisions-Operator.',
    ),
    VariableBouncerItem(
      identifier: 'return',
      isValidAndClean: false,
      reason: 'Verboten! "return" ist ein reserviertes Schlüsselwort der Sprache C.',
    ),
    VariableBouncerItem(
      identifier: 'sensor_2_aktiv',
      isValidAndClean: true,
      reason: 'Sauber! Startet mit Buchstabe, Ziffer in der Mitte und snake_case.',
    ),
  ];

  /// Mini-Game 2: Formatierer-Sprint (alle Formatierer aus Tabelle Kapitel 3.1!)
  static const List<FormatterSprintQuestion> formatterQuestions = [
    FormatterSprintQuestion(
      task: 'Dezimale Ganzzahl mit MINDESTENS 4 Stellen Breite ausgeben:',
      exampleCode: 'printf("[____]", 42); // -> [  42]',
      choices: ['%4d', '%.4d', '%u', '%hd'],
      correctIndex: 0,
      tip: '%4d reserviert mindestens 4 Zeichen Breite (ohne Punkt!).',
    ),
    FormatterSprintQuestion(
      task: 'Kommazahl auf exakt 2 Stellen nach dem Punkt runden:',
      exampleCode: 'printf("Wert: ____", 12.34F); // -> 12.34',
      choices: ['%2f', '%.2f', '%lf2', '%x'],
      correctIndex: 1,
      tip: 'Mit Punkt (%.2f) gibst du die Nachkommastellen an!',
    ),
    FormatterSprintQuestion(
      task: 'Ganzzahl im Hexadezimalsystem (Basis 16) ausgeben:',
      exampleCode: 'printf("Hex: ____", 255); // -> ff',
      choices: ['%o', '%hd', '%x', '%u'],
      correctIndex: 2,
      tip: '%x steht für heXadezimal!',
    ),
    FormatterSprintQuestion(
      task: 'Vorzeichenlose Ganzzahl vom Typ unsigned int ausgeben:',
      exampleCode: 'unsigned int anzahl = 500;\nprintf("____", anzahl);',
      choices: ['%u', '%lu', '%d', '%o'],
      correctIndex: 0,
      tip: '%u = unsigned int!',
    ),
    FormatterSprintQuestion(
      task: 'Große vorzeichenlose Zahl vom Typ unsigned long ausgeben:',
      exampleCode: 'unsigned long bytes = 900000UL;\nprintf("____", bytes);',
      choices: ['%hd', '%lu', '%u', '%.2f'],
      correctIndex: 1,
      tip: '%lu = long unsigned (unsigned long)!',
    ),
    FormatterSprintQuestion(
      task: 'Kleine Ganzzahl vom Typ short ausgeben:',
      exampleCode: 'short kleine_zahl = 12;\nprintf("____", kleine_zahl);',
      choices: ['%s', '%lu', '%hd', '%x'],
      correctIndex: 2,
      tip: '%hd = „half decimal“ (short)!',
    ),
    FormatterSprintQuestion(
      task: 'Ganzzahl im Oktalsystem (Basis 8, z. B. für Linux-Rechte) ausgeben:',
      exampleCode: 'printf("Oktal: ____", 64); // -> 100',
      choices: ['%x', '%o', '%u', '%4d'],
      correctIndex: 1,
      tip: '%o steht für Oktal!',
    ),
    FormatterSprintQuestion(
      task: 'Ganzzahl per scanf an den Speicherort von num einlesen:',
      exampleCode: 'int num;\nscanf("____", &num);',
      choices: ['%f', '%s', '%i', '%p'],
      correctIndex: 2,
      tip: 'Sowohl %i als auch %d lesen eine Ganzzahl mit scanf ein!',
    ),
    FormatterSprintQuestion(
      task: 'Speicheradresse eines Pointers ausgeben:',
      exampleCode: 'printf("RAM-Adresse: ____", (void *)ptr);',
      choices: ['%p', '%x', '%lu', '%s'],
      correctIndex: 0,
      tip: '%p = Pointer-Adresse!',
    ),
    FormatterSprintQuestion(
      task: 'Nullterminierte Zeichenkette (C-String) ausgeben:',
      exampleCode: 'char name[] = "K&R";\nprintf("____", name);',
      choices: ['%c', '%s', '%d', '%hd'],
      correctIndex: 1,
      tip: '%s gibt einen kompletten String bis zum Nullbyte \'\\0\' aus!',
    ),
  ];

  /// Mini-Game 3 / Lernkarten: Interaktive Flip-Cards über alle 8 Kapitel
  static const List<FlashcardItem> flashcards = [
    FlashcardItem(
      chapterTag: 'Kap. 1 · Axiomatik',
      frontQuestion: 'Wie sieht die Übersetzungskette vom Quellcode zur fertigen Datei aus?',
      backAnswer: 'hello.c  →  hello.obj  →  hello.exe\n(Quellcode → Objektdatei → ausführbare Binärdatei)',
      codeHint: 'gcc hello.c -Wall -o hello',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 1 · Compiler',
      frontQuestion: 'Sind Compiler-Warnungen (-Wall) Fehler, die das Übersetzen abbrechen?',
      backAnswer: 'Nein! Warnungen sind freundliche Anmerkungen des Compilers auf mögliche Logik-/Typ-Fallen. Man sollte sie aber immer beheben!',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 2 · Variablen',
      frontQuestion: 'Welche Namenskonvention gilt im Kurs für Variablen und Konstanten?',
      backAnswer: 'Variablen immer in kleinem snake_case (z. B. messwert_cm).\nKonstanten komplett GROSS mit Unterstrich (z. B. EULER_KONSTANTE, MAX_LENGTH).',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 2 · Type Conversion',
      frontQuestion: 'Warum ergibt double frac = 22/7; den Wert 3.0000 statt 3.1429?',
      backAnswer: 'Weil 22 und 7 beides Ganzzahlen (int) sind! Erst nach der Ganzzahldivision (= 3) wird implizit in 3.0000 gewandelt.',
      codeHint: 'frac = (double)22 / 7; // -> 3.1429 (explicit cast!)',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 3 · Ein-/Ausgabe',
      frontQuestion: 'Warum braucht scanf("%i", &num); zwingend das Kaufmanns-Und (&)?',
      backAnswer: 'Weil scanf den eingelesenen Wert direkt an den Speicherort von num im RAM legen muss und dafür mit &num die Speicheradresse braucht!',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 4 & 5 · Kontrolle',
      frontQuestion: 'Wann nutzt man do-while statt einer normalen while-Schleife?',
      backAnswer: 'Wenn der Schleifenrumpf garantiert MINDESTENS EINMAL durchlaufen soll (z. B. bei Menüs oder PIN-Abfragen), da erst am Fuß geprüft wird!',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 6 · Pointer',
      frontQuestion: 'Was ist der Unterschied zwischen ptr, &num und *ptr?',
      backAnswer: '&num holt die Adresse von num.\nptr speichert diese Adresse.\n*ptr (Dereferenzierung) greift auf den WERT an dieser Adresse zu!',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 6 · Stack vs. Heap',
      frontQuestion: 'Worin unterscheiden sich Stack und Heap beim Speichermanagement?',
      backAnswer: 'Stack: Klein, superschnell, räumt lokale Variablen am Ende von {...} automatisch ab.\nHeap: Großer dynamischer RAM via malloc() – bleibt bestehen, bis du manuell free(ptr) aufrufst!',
      codeHint: 'int *p = malloc(sizeof(int)); // ... free(p); p = NULL;',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 6 · Memory Leak',
      frontQuestion: 'Was passiert, wenn man nach malloc() den Aufruf von free() vergisst?',
      backAnswer: 'Es entsteht ein Memory Leak: Der reservierte Block bleibt im RAM blockiert, bis der Prozess endet (bei Server-Diensten läuft der RAM voll!).',
    ),
    FlashcardItem(
      chapterTag: 'Kap. 7 & 8 · Arrays & Funktionen',
      frontQuestion: 'Warum braucht ein String mit 5 Buchstaben mindestens ein char-Array der Größe 6?',
      backAnswer: 'Wegen des unsichtbaren Nullbytes \'\\0\' ganz am Ende, das printf und strlen signalisiert, wo der Text aufhört!',
    ),
  ];
}
