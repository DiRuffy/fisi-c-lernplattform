import '../../models/course_models.dart';

final CourseDay chapter04 = CourseDay(
  dayNumber: 4,
  emoji: '🔀',
  title: '4. Kontrollstrukturen I: Verzweigungen',
  subtitle: 'Programme treffen eigene Entscheidungen: if, else if, else & switch / case',
  fisiFocus: 'Grenzwerte prüfen, logische Bedingungen (&&, ||, !) kombinieren & Menü-/Statuscodes schalten',
  estimatedMinutes: 35,
  learningGoals: [
    'Vergleichsoperatoren (==, !=, <, >, <=, >=) und Logik-Operatoren (&&, ||, !) fehlerfrei formulieren.',
    'Ein- und mehrstufige Verzweigungen mit if, else if und else aufbauen.',
    'Den Klassiker-Bug if (x = 5) (Zuweisung) vs. if (x == 5) (Vergleich) im Schlaf erkennen.',
    'Mehrfachverzweigungen mit switch, case, break und default übersichtlich strukturieren.',
  ],
  theorySections: [
    TheorySection(
      title: '4.1 Wenn-Dann-Logik mit if, else if & Logik-Operatoren',
      paragraphs: [
        'Mit Verzweigungen reagiert dein C-Programm dynamisch auf Messwerte und Benutzereingaben. Jede Bedingung in C liefert entweder 1 (wahr) oder 0 (falsch).',
        'Mehrere Teilbedingungen verknüpfst du mit && (Logisches UND – beide Seiten müssen wahr sein), || (Logisches ODER – mindestens eine Seite ist wahr) und ! (Logisches NICHT – dreht wahr/falsch um).',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int cpu_temp = 78; // Aktuelle Prozessortemperatur in Grad Celsius

    // Strengste Bedingung zuerst pruefen (>= 85 Grad):
    if (cpu_temp >= 85) {
        printf("[ALARM] Server sofort kuehlen!\\n");
    }
    // Zweite Stufe: Zwischen 70 und unter 85 Grad (beide Seiten mit && verknuepft!):
    else if (cpu_temp >= 70 && cpu_temp < 85) {
        printf("[WARNUNG] Luefter hochdrehen (%d Grad).\\n", cpu_temp);
    }
    // Auffangblock fuer alle anderen Faelle (< 70 Grad):
    else {
        printf("[OK] Alles im gruenen Bereich.\\n");
    }

    return 0;
}''',
      codeCaption: 'Dreistufige Verzweigung mit ausführlichen Kommentaren',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle Nr. 1 in C: = ist KEIN Vergleich!',
      calloutText:
          'Schreibst du if (cpu_temp = 100), überschreibst du cpu_temp mit 100! Und weil 100 ungleich 0 ist, gilt die Bedingung auch noch IMMER als wahr! Für Vergleiche gilt ausnahmslos: doppeltes Gleichheitszeichen ==!',
    ),
    TheorySection(
      title: '4.2 Der elegante Schalter für feste Ganzzahlen: switch / case',
      paragraphs: [
        'Prüfst du eine einzelne Ganzzahl- oder char-Variable auf mehrere feste Konstanten (z. B. Menüwahl 1, 2, 3 oder HTTP-Statuscodes 200, 404, 500), macht switch deinen Code viel aufgeräumter als lange else-if-Ketten.',
        'Wichtig: Beende jeden case-Block mit break; – sonst rutscht die Ausführung direkt in den nächsten case darunter („Fall-Through“)!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int menue_wahl = 2; // Benutzerauswahl (nur Ganzzahlen / char in switch erlaubt!)

    switch (menue_wahl) {
        case 1: // Fall menue_wahl == 1
            printf("Starte Backup...\\n");
            break; // Verlaesst den switch-Block sofort!

        case 2: // Fall menue_wahl == 2
            printf("Pruefe Netzwerk-Status...\\n");
            break; // Verhindert Fall-Through in den default-Zweig!

        default: // Greift automatisch bei allen anderen Zahlen (z.B. 99)
            printf("Unbekannte Auswahl: %d\\n", menue_wahl);
            break;
    }

    return 0;
}''',
      codeCaption: 'Auswahlmenü mit switch, case, break und default',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Niemals 10 < x < 20 in C schreiben!',
      calloutText:
          'Mathematische Kettenvergleiche wie 10 < x < 20 rechnet C von links nach rechts als (10 < x) < 20 -> also 0 < 20 oder 1 < 20 (IMMER wahr!). Schreibe immer sauber: x > 10 && x < 20.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c4_mc1',
      dayNumber: 4,
      title: 'Bereichsprüfung in C richtig formulieren',
      question:
          'Du möchtest prüfen, ob int port_nr im gültigen Bereich von einschließlich 1 bis einschließlich 65535 liegt. Welche Bedingung ist in C korrekt?',
      options: [
        McOption(
          text: 'if (1 <= port_nr <= 65535)',
          explanation:
              'Böse C-Falle! 1 <= port_nr ergibt 0 oder 1, und 0 bzw. 1 ist IMMER <= 65535 – selbst für port_nr = -999 wäre das wahr!',
        ),
        McOption(
          text: 'if (port_nr >= 1 && port_nr <= 65535)',
          explanation:
              'Genau richtig! Beide Teilbedingungen müssen gleichzeitig gelten und werden deshalb mit dem logischen UND (&&) verbunden.',
        ),
        McOption(
          text: 'if (port_nr >= 1 || port_nr <= 65535)',
          explanation:
              'Falsch: Mit ODER (||) wäre jede beliebige Zahl wahr!',
        ),
        McOption(
          text: 'if (port_nr = 1 && port_nr = 65535)',
          explanation:
              'Falsch: Einzelnes = ist eine Zuweisung und kein Vergleich.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c4_mc2',
      dayNumber: 4,
      title: 'Fall-Through im switch-Block durchschauen',
      question:
          'Was gibt dieser switch-Ausschnitt für int code = 1; auf der Konsole aus?',
      codeSnippet: '''int code = 1; // Startwert ist 1
switch (code) {
    case 1:
        printf("A"); // ACHTUNG: Hier steht kein break;!
    case 2:
        printf("B");
        break;       // Erst hier wird gestoppt!
    default:
        printf("C");
}''',
      options: [
        McOption(
          text: 'A',
          explanation:
              'Schau genau hin: Hinter printf("A"); fehlt das break;!',
        ),
        McOption(
          text: 'AB',
          explanation:
              'Richtig! Ohne break in case 1 rutscht die Ausführung direkt in case 2 („Fall-Through“), gibt auch noch B aus und stoppt erst beim break; von case 2.',
        ),
        McOption(
          text: 'ABC',
          explanation:
              'Falsch: Am Ende von case 2 steht ein break;, daher wird default nicht mehr betreten.',
        ),
        McOption(
          text: 'C',
          explanation:
              'Falsch: Da code == 1 auf case 1 passt, springt switch nicht zu default.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c4_input1',
      dayNumber: 4,
      title: 'Logik-Rätsel: UND, ODER & NICHT',
      prompt:
          'Was gibt das folgende Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int fehler_code = 0;   // 0 = kein Fehler
    int wartung_aktiv = 1; // 1 = Wartungsmodus ist eingeschaltet (wahr)

    // !wartung_aktiv dreht 1 (wahr) um zu 0 (falsch):
    if (fehler_code == 0 && !wartung_aktiv) {
        printf("ONLINE");
    } else if (fehler_code == 0 && wartung_aktiv) {
        printf("WARTUNG");
    } else {
        printf("STOERUNG");
    }
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        'WARTUNG',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: wartung_aktiv ist 1 (wahr). Damit ist !wartung_aktiv gleich 0 (falsch) -> das erste if scheitert!',
        'Tipp 2: Im else if sind sowohl fehler_code == 0 als auch wartung_aktiv wahr.',
      ],
      sampleSolution: 'WARTUNG',
      explanation:
          'Da wartung_aktiv gleich 1 ist, ergibt !wartung_aktiv falsch. Im zweiten Zweig (else if) sind beide Seiten von && wahr, daher wird exakt WARTUNG ausgegeben.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c4_bug1',
      dayNumber: 4,
      title: 'Finde den Bug: Alarm schlägt trotz 0 Fehlern immer an!',
      instructions:
          'Obwohl anzahl_fehler sauber auf 0 steht, meldet dieses Programm jedes Mal „ALARM: 1 Fehler entdeckt!“! Klicke auf die schuldige Zeile und repariere sie.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int anzahl_fehler = 0; // Aktuell liegen null Fehler vor',
        '    if (anzahl_fehler = 1) { // Pruefen, ob genau 1 Fehler vorliegt',
        '        printf("ALARM: %d Fehler entdeckt!\\n", anzahl_fehler);',
        '    } else {',
        '        printf("System fehlerfrei.\\n");',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'if (anzahl_fehler == 1) {',
        'if (1 == anzahl_fehler) {',
        'if (anzahl_fehler == 1) { // Pruefen, ob genau 1 Fehler vorliegt',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int anzahl_fehler = 0; // Aktuell liegen null Fehler vor
    if (anzahl_fehler == 1) { // Richtig: == vergleicht ohne zu ueberschreiben!
        printf("ALARM: %d Fehler entdeckt!\\n", anzahl_fehler);
    } else {
        printf("System fehlerfrei.\\n");
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Schau in die Bedingung in Zeile 5 – warum hat sich anzahl_fehler plötzlich von 0 auf 1 verändert?',
        'Tipp 2: Statt = (Zuweisung) brauchst du == für den Vergleich: if (anzahl_fehler == 1) {',
      ],
      explanation:
          'In Zeile 5 überschrieb anzahl_fehler = 1 die Variable mit 1 und wertete den Ausdruck zu 1 (wahr) aus. Mit == bleibt anzahl_fehler unangetastet auf 0!',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c4_lab1',
      dayNumber: 4,
      title: 'Code-Labor: HTTP-Status-Wächter mit if & switch/case',
      scenario:
          'Programmiere direkt im Editor einen HTTP-Status-Prüfer: Fange ungültige Zahlen außerhalb von 100..599 mit if und || ab und werte danach mindestens die Codes 200 und 404 in einem switch-Block mit break und default aus!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'Ungültigen Bereich mit if (status_code < 100 || status_code > 599) abfangen.',
          regExpPattern: r'if\s*\(\s*status_code\s*<\s*100\s*\|\|\s*status_code\s*>\s*599\s*\)',
          hintIfMissing: 'Nutze das logische ODER: if (status_code < 100 || status_code > 599)',
        ),
        CodeCheckRule(
          requirementLabel: 'Einen switch (status_code)-Block mit mindestens case 200: und case 404: anlegen.',
          regExpPattern: r'switch\s*\(\s*status_code\s*\)[\s\S]*case\s+200\s*:[\s\S]*case\s+404\s*:',
          hintIfMissing: 'Baue switch (status_code) { case 200: ... case 404: ... } auf.',
        ),
        CodeCheckRule(
          requirementLabel: 'break; und einen default:-Zweig im switch-Block verwenden.',
          regExpPattern: r'break\s*;[\s\S]*default\s*:',
          hintIfMissing: 'Beende deine case-Zweige mit break; und ergänze unten default:.',
        ),
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int status_code = 200; // Zum Testen vorbelegt

    // TODO 1: Pruefe mit if (status_code < 100 || status_code > 599)
    //         auf ungueltige Eingaben und gib eine Warnung aus!


    // TODO 2: Baue einen switch (status_code) Block mit:
    //         - case 200: (OK + break;)
    //         - case 404: (Nicht gefunden + break;)
    //         - default:  (Sonstiger Code + break;)


    return 0;
}''',
      simulatedTerminalOutput: '''200 OK -> Webseite antwortet fehlerfrei!

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int status_code = 200; // Gepruefter HTTP-Statuscode

    // Schritt 1: Zahlen ausserhalb von 100..599 vorab abfangen (Guard Clause)
    if (status_code < 100 || status_code > 599) {
        printf("Ungueltiger HTTP-Code: %d\\n", status_code);
        return 1; // Mit Fehlercode 1 abbrechen
    }

    // Schritt 2: Bekannte Statuscodes per switch/case klassifizieren
    switch (status_code) {
        case 200: // Anfrage erfolgreich
            printf("200 OK -> Webseite antwortet fehlerfrei!\\n");
            break; // Wichtig: Verhindert Fall-Through!

        case 404: // Ressource nicht vorhanden
            printf("404 Not Found -> Seite nicht gefunden!\\n");
            break;

        default: // Alle anderen gueltigen HTTP-Codes
            printf("HTTP-Status %d erhalten.\\n", status_code);
            break;
    }

    return 0;
}''',
      solutionExplanation:
          'Die Kombination aus if mit || (für Zahlenbereiche) und switch/case mit break (für exakte Einzelwerte) macht deinen Entscheidungscode übersichtlich und wasserdicht.',
      xp: 50,
    ),
  ],
);
