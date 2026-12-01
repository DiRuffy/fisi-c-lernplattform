import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/ide_launcher.dart';

class CSyntaxPalette {
  final Color background;
  final Color headerBackground;
  final Color border;
  final Color baseText;
  final Color lineNumber;
  final Color keyword;
  final Color typeKeyword;
  final Color preprocessor;
  final Color stdFunction;
  final Color stringLiteral;
  final Color numberLiteral;
  final Color comment;
  final Color constant;

  const CSyntaxPalette({
    required this.background,
    required this.headerBackground,
    required this.border,
    required this.baseText,
    required this.lineNumber,
    required this.keyword,
    required this.typeKeyword,
    required this.preprocessor,
    required this.stdFunction,
    required this.stringLiteral,
    required this.numberLiteral,
    required this.comment,
    required this.constant,
  });

  static const dark = CSyntaxPalette(
    background: Color(0xFF090E1A),
    headerBackground: Color(0xFF11192C),
    border: Color(0xFF1E293B),
    baseText: Color(0xFFE2E8F0),
    lineNumber: Color(0xFF64748B),
    keyword: Color(0xFFC084FC),
    typeKeyword: Color(0xFF38BDF8),
    preprocessor: Color(0xFFF472B6),
    stdFunction: Color(0xFFFBBF24),
    stringLiteral: Color(0xFF34D399),
    numberLiteral: Color(0xFFFB923C),
    comment: Color(0xFF64748B),
    constant: Color(0xFFF87171),
  );

  static const light = CSyntaxPalette(
    background: Color(0xFFF8FAFC),
    headerBackground: Color(0xFFEFF6FF),
    border: Color(0xFFCBD5E1),
    baseText: Color(0xFF0F172A),
    lineNumber: Color(0xFF94A3B8),
    keyword: Color(0xFF7E22CE),
    typeKeyword: Color(0xFF0369A1),
    preprocessor: Color(0xFFBE185D),
    stdFunction: Color(0xFFB45309),
    stringLiteral: Color(0xFF047857),
    numberLiteral: Color(0xFFC2410C),
    comment: Color(0xFF64748B),
    constant: Color(0xFFB91C1C),
  );
}

class CSyntaxHighlighter {
  static const Set<String> _controlKeywords = {
    'if',
    'else',
    'switch',
    'case',
    'default',
    'break',
    'continue',
    'for',
    'while',
    'do',
    'return',
    'sizeof',
  };

  static const Set<String> _typeKeywords = {
    'int',
    'long',
    'short',
    'float',
    'double',
    'char',
    'bool',
    'void',
    'const',
    'unsigned',
    'signed',
    'size_t',
    'struct',
    'typedef',
  };

  static const Set<String> _constants = {
    'NULL',
    'true',
    'false',
    'stdin',
    'stdout',
    'stderr',
  };

  static const Set<String> _stdFunctions = {
    'main',
    'printf',
    'scanf',
    'fgets',
    'strlen',
    'strcmp',
    'strcspn',
    'strcpy',
    'strncpy',
    'snprintf',
  };

  static List<TextSpan> highlightLine(String line, CSyntaxPalette palette) {
    final trimmed = line.trimLeft();
    if (trimmed.startsWith('//')) {
      return [
        TextSpan(
          text: line,
          style: AppTheme.monoStyle(color: palette.comment).copyWith(
            fontStyle: FontStyle.italic,
          ),
        ),
      ];
    }

    if (trimmed.startsWith('#')) {
      final commentIdx = line.indexOf('//');
      if (commentIdx != -1) {
        return [
          TextSpan(
            text: line.substring(0, commentIdx),
            style: AppTheme.monoStyle(
              color: palette.preprocessor,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: line.substring(commentIdx),
            style: AppTheme.monoStyle(color: palette.comment).copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        ];
      }
      return [
        TextSpan(
          text: line,
          style: AppTheme.monoStyle(
            color: palette.preprocessor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ];
    }

    final spans = <TextSpan>[];
    int i = 0;
    final len = line.length;

    while (i < len) {
      // Inline-Kommentar //
      if (i + 1 < len && line[i] == '/' && line[i + 1] == '/') {
        spans.add(
          TextSpan(
            text: line.substring(i),
            style: AppTheme.monoStyle(color: palette.comment).copyWith(
              fontStyle: FontStyle.italic,
            ),
          ),
        );
        break;
      }

      // String-Literal "..." oder Char-Literal '...'
      if (line[i] == '"' || line[i] == "'") {
        final quote = line[i];
        int end = i + 1;
        while (end < len) {
          if (line[end] == r'\' && end + 1 < len) {
            end += 2;
            continue;
          }
          if (line[end] == quote) {
            end++;
            break;
          }
          end++;
        }
        spans.add(
          TextSpan(
            text: line.substring(i, end),
            style: AppTheme.monoStyle(color: palette.stringLiteral),
          ),
        );
        i = end;
        continue;
      }

      // Zahlen-Literale
      if (_isDigit(line[i]) && (i == 0 || !_isIdentChar(line[i - 1]))) {
        int end = i + 1;
        while (end < len && (_isDigit(line[end]) || line[end] == '.' || _isAlpha(line[end]))) {
          end++;
        }
        spans.add(
          TextSpan(
            text: line.substring(i, end),
            style: AppTheme.monoStyle(color: palette.numberLiteral),
          ),
        );
        i = end;
        continue;
      }

      // Bezeichner / Schlüsselwörter
      if (_isIdentStart(line[i])) {
        int end = i + 1;
        while (end < len && _isIdentChar(line[end])) {
          end++;
        }
        final word = line.substring(i, end);
        Color color = palette.baseText;
        FontWeight weight = FontWeight.w500;

        if (_controlKeywords.contains(word)) {
          color = palette.keyword;
          weight = FontWeight.w600;
        } else if (_typeKeywords.contains(word)) {
          color = palette.typeKeyword;
          weight = FontWeight.w600;
        } else if (_constants.contains(word)) {
          color = palette.constant;
          weight = FontWeight.w600;
        } else if (_stdFunctions.contains(word)) {
          color = palette.stdFunction;
        }

        spans.add(
          TextSpan(
            text: word,
            style: AppTheme.monoStyle(color: color, fontWeight: weight),
          ),
        );
        i = end;
        continue;
      }

      // Sonstige Zeichen (Operatoren, Klammern, Leerzeichen)
      int end = i + 1;
      while (end < len &&
          !_isIdentStart(line[end]) &&
          !_isDigit(line[end]) &&
          line[end] != '"' &&
          line[end] != "'" &&
          !(end + 1 < len && line[end] == '/' && line[end + 1] == '/')) {
        end++;
      }
      spans.add(
        TextSpan(
          text: line.substring(i, end),
          style: AppTheme.monoStyle(color: palette.baseText),
        ),
      );
      i = end;
    }

    return spans;
  }

  static bool _isDigit(String c) {
    final u = c.codeUnitAt(0);
    return u >= 48 && u <= 57;
  }

  static bool _isAlpha(String c) {
    final u = c.codeUnitAt(0);
    return (u >= 65 && u <= 90) || (u >= 97 && u <= 122);
  }

  static bool _isIdentStart(String c) => _isAlpha(c) || c == '_';

  static bool _isIdentChar(String c) => _isIdentStart(c) || _isDigit(c);
}

class CCodeBlock extends StatelessWidget {
  final String code;
  final String? caption;
  final bool showLineNumbers;
  final bool showIdeTestButton;
  final ValueChanged<int>? onLineTap;
  final int? selectedLineNumber;
  final int? highlightedSuccessLine;
  final int? highlightedErrorLine;

  const CCodeBlock({
    super.key,
    required this.code,
    this.caption,
    this.showLineNumbers = true,
    this.showIdeTestButton = false,
    this.onLineTap,
    this.selectedLineNumber,
    this.highlightedSuccessLine,
    this.highlightedErrorLine,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = isDark ? CSyntaxPalette.dark : CSyntaxPalette.light;
    final lines = code.split('\n');
    final interactive = onLineTap != null;

    return Container(
      decoration: BoxDecoration(
        color: palette.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Code-Block-Kopfzeile
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: palette.headerBackground,
              border: Border(bottom: BorderSide(color: palette.border)),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: palette.typeKeyword.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'C99 / GCC',
                        style: AppTheme.monoStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: palette.typeKeyword,
                        ),
                      ),
                    ),
                    if (caption != null) ...[
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          caption!,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: palette.lineNumber,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton.icon(
                      onPressed: () => IdeLauncher.copyCode(context, code),
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      ),
                      icon: const Icon(Icons.copy_rounded, size: 15),
                      label: const Text(
                        'Code kopieren',
                        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (showIdeTestButton) ...[
                      const SizedBox(width: 4),
                      FilledButton.tonalIcon(
                        onPressed: () => IdeLauncher.copyAndOpenIde(context, code),
                        style: FilledButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 15),
                        label: const Text(
                          'Im Browser testen',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          // Code-Zeilen
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 520),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(lines.length, (idx) {
                    final lineNum = idx + 1;
                    final isSelected = selectedLineNumber == lineNum;
                    final isSuccess = highlightedSuccessLine == lineNum;
                    final isError = highlightedErrorLine == lineNum;

                    Color? rowBg;
                    if (isSuccess) {
                      rowBg = const Color(0xFF10B981).withValues(alpha: 0.20);
                    } else if (isError) {
                      rowBg = const Color(0xFFEF4444).withValues(alpha: 0.22);
                    } else if (isSelected) {
                      rowBg = palette.typeKeyword.withValues(alpha: 0.18);
                    }

                    final rowContent = Container(
                      color: rowBg,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2.5),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showLineNumbers)
                            SizedBox(
                              width: 34,
                              child: Text(
                                lineNum.toString().padLeft(2, ' '),
                                style: AppTheme.monoStyle(
                                  fontSize: 12.5,
                                  color: isSelected || isSuccess || isError
                                      ? palette.typeKeyword
                                      : palette.lineNumber,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                                ),
                              ),
                            ),
                          if (interactive)
                            Padding(
                              padding: const EdgeInsets.only(right: 8, top: 2),
                              child: Icon(
                                isSelected
                                    ? Icons.bug_report_rounded
                                    : Icons.ads_click_rounded,
                                size: 15,
                                color: isSelected
                                    ? const Color(0xFFFBBF24)
                                    : palette.lineNumber.withValues(alpha: 0.45),
                              ),
                            ),
                          RichText(
                            text: TextSpan(
                              children: lines[idx].isEmpty
                                  ? [TextSpan(text: ' ', style: AppTheme.monoStyle())]
                                  : CSyntaxHighlighter.highlightLine(lines[idx], palette),
                            ),
                          ),
                        ],
                      ),
                    );

                    if (!interactive) {
                      return SelectionArea(child: rowContent);
                    }

                    return InkWell(
                      onTap: () => onLineTap!(lineNum),
                      hoverColor: palette.typeKeyword.withValues(alpha: 0.08),
                      child: rowContent,
                    );
                  }),
                ),
              ),
            ),
          ),

          if (showIdeTestButton)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: palette.headerBackground.withValues(alpha: 0.65),
                border: Border(top: BorderSide(color: palette.border)),
              ),
              child: Row(
                children: [
                  Icon(Icons.terminal_rounded, size: 15, color: palette.typeKeyword),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tipp: Code kopieren und direkt im Browser unter online-ide.com testen!',
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.lineNumber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
