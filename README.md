# 125 Grundlagen Programmieren mit C – Standalone-Lernplattform

Vollständig eigenständige, interaktive **Flutter Web App** passend zur Kurs-Übersicht **„125 Grundlagen Programmieren mit C“** (Fachinformatiker Systemintegration / FiSi). **100 % des Lernens und Programmierens findet direkt in der Web-App statt** – ohne externe Tools!

- **Live-App:** https://fisi-c-lernplattform.web.app
- **GitHub:** https://github.com/DiRuffy/fisi-c-lernplattform

## Inhalte (Exakt abgestimmt auf Block 125 + Stack/Heap & malloc)
1. **Axiomatik des Programmablaufs:** K&R, Hochsprache vs. Assembler, Undefined Behaviour, `hello.c → hello.obj → hello.exe`, `gcc hello.c -Wall -o hello`
2. **Datentypen, Variablen & Type Conversion:** Deklaration/Initialisierung, `snake_case` & `MAX_LENGTH`, verbotene Bezeichner (`main-var`, `4wall`, `too&late`), `sizeof` & `(double)22/7`
3. **Ein- und Ausgabe (`printf` & `scanf`):** Komplette `%`-Formatierer-Tabelle (`%d`, `%4d`, `%u`, `%lu`, `%hd`, `%x`, `%o`, `%.2f`, `%lf`) & `scanf("%i", &num)`
4. **Kontrollstrukturen I – Verzweigungen:** `if / else if / else`, `&&`, `||`, `!`, `switch / case / break / default`
5. **Kontrollstrukturen II – Iteration:** `for`, `while`, `do-while`, `break`, `continue`, Modulo `%`
6. **Pointer, Stack vs. Heap & `malloc()` / `free()`:** RAM-Adressen (`&`), Dereferenzierung (`*`), Direktvergleich Stack vs. Heap, dynamische Speicherreservierung mit `malloc(sizeof(...))`, `NULL`-Prüfung und `free()` gegen Memory Leaks
7. **Arrays und Strings:** 0-Index, statische Stack-Arrays vs. dynamische Heap-Arrays (`malloc(n * sizeof(int))`), Out-of-Bounds, `char`-Strings mit `'\0'`, `<string.h>`
8. **Funktionen & Boss-Challenge:** Prototypen, `return`, `void`, Call-by-Value vs. Call-by-Reference (Pointer)

## Highlights in der Web-App
- **💻 In-App Code-Labor:** Multiline-C-Editor mit Live-Anforderungs-Checkliste und integriertem Terminal-Output direkt in jedem Kapitel
- **% Große `%`-Formatierer-Kürzel-Übersicht:** Durchsuch- und filterbares Nachschlagewerk für alle Formatierer inkl. `printf` vs. `scanf`-Hinweisen
- **💬 Durchgehend ausführlich kommentierter C-Code:** Jedes Code-Snippet erklärt Zeile für Zeile, was im Speicher passiert
- **🎮 C-Arcade (3 Spielmodi), 📋 Spickzettel, ⚡ Live-Combos & 🏅 8 Trophäen**
