import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const List<String> sansFallback = [
    'Inter',
    '-apple-system',
    'BlinkMacSystemFont',
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];

  static const List<String> monoFallback = [
    'JetBrains Mono',
    'SF Mono',
    'Menlo',
    'Consolas',
    'Liberation Mono',
    'monospace',
  ];

  // Semantic colors
  static const Color successDark = Color(0xFF34D399);
  static const Color successLight = Color(0xFF059669);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color warningLight = Color(0xFFD97706);
  static const Color errorDark = Color(0xFFF87171);
  static const Color errorLight = Color(0xFFDC2626);
  static const Color infoDark = Color(0xFF38BDF8);
  static const Color infoLight = Color(0xFF0284C7);

  static TextStyle monoStyle({
    double fontSize = 13.5,
    FontWeight fontWeight = FontWeight.w500,
    Color? color,
    double height = 1.55,
  }) {
    return TextStyle(
      fontFamily: 'JetBrains Mono',
      fontFamilyFallback: monoFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static ThemeData get darkTheme {
    const bg = Color(0xFF0B1120);
    const surface = Color(0xFF131C31);
    const surfaceContainer = Color(0xFF1B2640);
    const primary = Color(0xFF38BDF8);
    const secondary = Color(0xFF818CF8);
    const onSurface = Color(0xFFF1F5F9);
    const onSurfaceVariant = Color(0xFF94A3B8);

    final colorScheme = const ColorScheme.dark(
      primary: primary,
      onPrimary: Color(0xFF082F49),
      primaryContainer: Color(0xFF0C4A6E),
      onPrimaryContainer: Color(0xFFE0F2FE),
      secondary: secondary,
      onSecondary: Color(0xFF1E1B4B),
      secondaryContainer: Color(0xFF312E81),
      onSecondaryContainer: Color(0xFFE0E7FF),
      tertiary: Color(0xFF34D399),
      onTertiary: Color(0xFF064E3B),
      surface: surface,
      onSurface: onSurface,
      onSurfaceVariant: onSurfaceVariant,
      surfaceContainerHighest: surfaceContainer,
      outline: Color(0xFF334155),
      outlineVariant: Color(0xFF1E293B),
      error: errorDark,
      onError: Color(0xFF450A0A),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      fontFamily: 'Inter',
      fontFamilyFallback: sansFallback,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0F172A),
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 2,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Color(0xFF1E293B), width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF0F172A),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF334155)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF334155)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF1E293B),
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E293B),
        contentTextStyle: const TextStyle(color: onSurface, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  static ThemeData get lightTheme {
    const bg = Color(0xFFF1F5F9);
    const surface = Color(0xFFFFFFFF);
    const surfaceContainer = Color(0xFFE2E8F0);
    const primary = Color(0xFF0284C7);
    const secondary = Color(0xFF4F46E5);
    const onSurface = Color(0xFF0F172A);
    const onSurfaceVariant = Color(0xFF475569);

    final colorScheme = const ColorScheme.light(
      primary: primary,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFE0F2FE),
      onPrimaryContainer: Color(0xFF0C4A6E),
      secondary: secondary,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFE0E7FF),
      onSecondaryContainer: Color(0xFF1E1B4B),
      tertiary: Color(0xFF059669),
      onTertiary: Colors.white,
      surface: surface,
      onSurface: onSurface,
      onSurfaceVariant: onSurfaceVariant,
      surfaceContainerHighest: surfaceContainer,
      outline: Color(0xFFCBD5E1),
      outlineVariant: Color(0xFFE2E8F0),
      error: errorLight,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      fontFamily: 'Inter',
      fontFamilyFallback: sansFallback,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 2,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE2E8F0),
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF0F172A),
        contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
