import '../models/course_models.dart';

class FormatSpecifiersData {
  static const List<String> categories = [
    'Alle',
    'Ganzzahlen',
    'Kommazahlen',
    'Hex & Oktal',
    'Zeichen & Strings',
    'Pointer & Spezial',
  ];

  static const List<FormatSpecifierInfo> entries = [
    FormatSpecifierInfo(
      specifier: '%d',
      category: 'Ganzzahlen',
      dataType: 'int (mit Vorzeichen)',
      meaning: 'Standard-Kürzel für vorzeichenbehaftete dezimale Ganzzahlen.',
      codeExample: '''int fehler_anzahl = -3; // Ganze Zahl mit Vorzeichen
printf("Fehler: %d\\n", fehler_anzahl);''',
      exampleOutput: 'Fehler: -3',
      importantNote: 'Funktioniert identisch in printf("%d", x) und scanf("%d", &x).',
    ),
    FormatSpecifierInfo(
      specifier: '%i',
      category: 'Ganzzahlen',
      dataType: 'int (mit Vorzeichen)',
      meaning: 'In printf identisch zu %d. In scanf erkennt %i zusätzlich automatisch Hex- (0xff) und Oktalzahlen (077)!',
      codeExample: '''int num = 0; // Speicherplatz reservieren
scanf("%i", &num); // Liest z.B. 42 oder 0x2A korrekt ein!
printf("Wert: %i\\n", num);''',
      exampleOutput: 'Wert: 42',
      importantNote: 'Aus Kapitel 3.2 bekannt: Vergiss bei scanf("%i", &num) niemals das &!',
    ),
    FormatSpecifierInfo(
      specifier: '%4d / %04d',
      category: 'Ganzzahlen',
      dataType: 'int (formatiert auf Mindestbreite)',
      meaning: '%4d reserviert mindestens 4 Zeichen Breite (rechtsbündig mit Leerzeichen). %04d füllt stattdessen links mit Nullen auf!',
      codeExample: '''int tag = 7; // Einstellige Zahl
printf("[%4d] vs. [%04d]\\n", tag, tag);''',
      exampleOutput: '[   7] vs. [0007]',
      importantNote: 'Perfekt für saubere Spaltentabellen und Uhrzeiten/Datumsangaben!',
    ),
    FormatSpecifierInfo(
      specifier: '%u',
      category: 'Ganzzahlen',
      dataType: 'unsigned int (vorzeichenlos >= 0)',
      meaning: 'Gibt eine vorzeichenlose Ganzzahl (nur 0 und positive Werte) dezimal aus.',
      codeExample: '''unsigned int pakete = 42000U; // Kein Minus moeglich
printf("Pakete: %u\\n", pakete);''',
      exampleOutput: 'Pakete: 42000',
      importantNote: 'Übergibst du eine negative Zahl an %u, entsteht durch Zweierkomplement eine riesige Zahl!',
    ),
    FormatSpecifierInfo(
      specifier: '%hd',
      category: 'Ganzzahlen',
      dataType: 'short (kurze Ganzzahl, meist 2 Byte)',
      meaning: 'Das „h“ steht für „half“: Gibt einen kleinen short-Ganzzahlwert aus bzw. liest ihn mit scanf("%hd", &s) ein.',
      codeExample: '''short vlan_id = 120; // Spart Speicher (nur 2 Byte)
printf("VLAN: %hd\\n", vlan_id);''',
      exampleOutput: 'VLAN: 120',
    ),
    FormatSpecifierInfo(
      specifier: '%lu / %ld',
      category: 'Ganzzahlen',
      dataType: 'unsigned long (%lu) / long (%ld)',
      meaning: 'Für große Ganzzahlen vom Typ unsigned long (%lu) bzw. vorzeichenbehaftetes long (%ld).',
      codeExample: '''unsigned long speicher_bytes = 1048576UL; // 1 MiB
printf("Frei: %lu Bytes\\n", speicher_bytes);''',
      exampleOutput: 'Frei: 1048576 Bytes',
    ),
    FormatSpecifierInfo(
      specifier: '%zu',
      category: 'Pointer & Spezial',
      dataType: 'size_t (Rückgabetyp von sizeof & strlen)',
      meaning: 'Der maßgeschneiderte Formatierer für Größenangaben aus sizeof(...) und strlen(...) ohne Cast!',
      codeExample: '''// Alternativ zu (int)sizeof(int) mit %d:
printf("int hat %zu Bytes\\n", sizeof(int));''',
      exampleOutput: 'int hat 4 Bytes',
      importantNote: 'Im Skript nutzen wir oft (int)sizeof(int) mit %d – %zu schafft es sogar ganz ohne Typecast!',
    ),
    FormatSpecifierInfo(
      specifier: '%f',
      category: 'Kommazahlen',
      dataType: 'float / double (in printf)',
      meaning: 'Gibt eine Kommazahl standardmäßig mit 6 Nachkommastellen nach dem Punkt aus.',
      codeExample: '''double spannung = 5.1; // Gleitkommazahl
printf("Spannung: %f V\\n", spannung);''',
      exampleOutput: 'Spannung: 5.100000 V',
      importantNote: 'ACHTUNG bei scanf: Für float nutzt scanf "%f", für double aber zwingend "%lf"!',
    ),
    FormatSpecifierInfo(
      specifier: '%.2f / %.4f',
      category: 'Kommazahlen',
      dataType: 'float / double (gerundet)',
      meaning: 'Der Punkt + Zahl (z. B. .2) legt exakt fest, wie viele Stellen NACH dem Dezimalpunkt angezeigt werden.',
      codeExample: '''double messwert = 12.346F; // Wird kaufmaennisch gerundet
printf("Gerundet: %.2f\\n", messwert);''',
      exampleOutput: 'Gerundet: 12.35',
      importantNote: 'Nicht mit %2f (ohne Punkt = Mindestbreite!) verwechseln!',
    ),
    FormatSpecifierInfo(
      specifier: '%lf',
      category: 'Kommazahlen',
      dataType: 'double (Pflicht bei scanf!)',
      meaning: 'Steht für „long float“ (= double, 8 Byte). Beim Einlesen in eine double-Variable mit scanf unverzichtbar!',
      codeExample: '''double temp = 0.0; // 8-Byte Kommazahl
scanf("%lf", &temp); // %lf schreibt volle 8 Bytes!''',
      exampleOutput: '(Liest z. B. 36.65 sauber in temp ein)',
      importantNote: 'Schreibst du bei double versehentlich scanf("%f", &temp), werden nur 4 statt 8 Bytes beschrieben -> Müllwert!',
    ),
    FormatSpecifierInfo(
      specifier: '%x / %X',
      category: 'Hex & Oktal',
      dataType: 'unsigned int (Hexadezimal, Basis 16)',
      meaning: '%x gibt Ziffern a–f klein aus, %X gibt A–F groß aus (ideal für Farbwerte, MAC-Adressen, Register).',
      codeExample: '''int byte_wert = 255; // 15*16 + 15
printf("klein: %x | GROSS: 0x%X\\n", byte_wert, byte_wert);''',
      exampleOutput: 'klein: ff | GROSS: 0xFF',
    ),
    FormatSpecifierInfo(
      specifier: '%o',
      category: 'Hex & Oktal',
      dataType: 'unsigned int (Oktal, Basis 8)',
      meaning: 'Stellt eine Zahl im Oktalsystem (Ziffern 0 bis 7) dar – bekannt von Linux-Dateirechten wie chmod 755.',
      codeExample: '''int dezimal = 64; // 1 * 8^2
printf("64 in Oktal ist: %o\\n", dezimal);''',
      exampleOutput: '64 in Oktal ist: 100',
    ),
    FormatSpecifierInfo(
      specifier: '%c',
      category: 'Zeichen & Strings',
      dataType: 'char (1 einzelnes Zeichen)',
      meaning: 'Gibt genau ein einzelnes ASCII-Zeichen aus (in einfachen Hochkommas wie \'A\').',
      codeExample: '''char note = 'A'; // Einzelnes Zeichen (1 Byte)
printf("Klasse: %c\\n", note);''',
      exampleOutput: 'Klasse: A',
      importantNote: 'Bei scanf(" %c", &ch) frisst ein führendes Leerzeichen vor %c alte Enter-Tasten (\\n) weg!',
    ),
    FormatSpecifierInfo(
      specifier: '%s',
      category: 'Zeichen & Strings',
      dataType: 'char[] / char* (Nullterminierter String)',
      meaning: 'Gibt alle Zeichen eines char-Arrays ab der Startadresse bis zum Stopp-Nullbyte \'\\0\' aus.',
      codeExample: '''char sprache[] = "C von K&R"; // Automatisch mit '\\0' am Ende
printf("Kurs: %s\\n", sprache);''',
      exampleOutput: 'Kurs: C von K&R',
      importantNote: 'Bei scanf("%19s", puffer) immer maximale Zeichenzahl angeben (1 Platz für \'\\0\' lassen)!',
    ),
    FormatSpecifierInfo(
      specifier: '%p',
      category: 'Pointer & Spezial',
      dataType: 'void * (Pointer / Speicheradresse)',
      meaning: 'Gibt eine RAM-Speicheradresse (Stack oder Heap aus malloc!) in Hexadezimalform aus.',
      codeExample: '''int num = 5;
int *ptr = &num; // Adresse von num speichern
printf("RAM-Adresse: %p\\n", (void *)ptr);''',
      exampleOutput: 'RAM-Adresse: 0x7ffee4b2a8fc',
    ),
    FormatSpecifierInfo(
      specifier: '%%',
      category: 'Pointer & Spezial',
      dataType: '(Kein Argument nötig)',
      meaning: 'Da ein einzelnes % einen Formatierer einleitet, schreibst du %%, um ein echtes Prozentzeichen auf dem Bildschirm auszugeben!',
      codeExample: '''int auslastung = 85;
printf("CPU-Last: %d %%\\n", auslastung);''',
      exampleOutput: 'CPU-Last: 85 %',
    ),
  ];
}
