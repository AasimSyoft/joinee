// import 'package:google_fonts/google_fonts.dart';

// import '../../../common_libs.dart';

// class AppTheme {
//   static ThemeData get light => ThemeData(
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.blueAccent,
//     ),
//     useMaterial3: true,
//     textTheme: GoogleFonts.ibmPlexSansTextTheme(),
//     filledButtonTheme: FilledButtonThemeData(
//       style: FilledButton.styleFrom(
//         shape: RoundedSuperellipseBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         elevation: 0,
//       ),
//     ),
//     outlinedButtonTheme: OutlinedButtonThemeData(
//       style: OutlinedButton.styleFrom(
//         shape: RoundedSuperellipseBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     ),
//      inputDecorationTheme: InputDecorationTheme(
//       border: OutlineInputBorder(
//         borderRadius: RoundedSuperellipse(
//           cornerRadius: 12,
//           cornerSmoothing: 1,
//         ),
//         borderSide: BorderSide(color: colorScheme.outline),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: SmoothBorderRadius(
//           cornerRadius: 12,
//           cornerSmoothing: 1,
//         ),
//         borderSide: BorderSide(
//           color: colorScheme.outline.withValues(alpha: 0.1),
//         ),
//       ),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme => _baseTheme(Brightness.light);

  static ThemeData get darkTheme => _baseTheme(Brightness.dark);

  static ThemeData _baseTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    const lightColorScheme = ColorScheme(
      primary: Color(0xFF09090B),
      onPrimary: Color(0xFFF5F5F5),
      secondary: Color(0xFFF5F5F5),
      onSecondary: Color(0xFF09090B),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF262629),
      error: Color(0xFFDC2626),
      onError: Colors.white,
      outlineVariant: Color(0xFFE9E9E9),
      brightness: Brightness.light,
    );

    const darkColorScheme = ColorScheme(
      primary: Colors.white,
      onPrimary: Color(0xFF1E1E1E),
      secondary: Color(0xFF303030),
      onSecondary: Colors.white,
      surface: Color(0xFF111111),
      onSurface: Colors.white,
      error: Color(0xFFEF4444),
      onError: Colors.white,
      outlineVariant: Color.fromARGB(255, 46, 41, 41),
      brightness: Brightness.dark,
    );

    final baseTextTheme = GoogleFonts.interTightTextTheme(
      (isDark ? ThemeData.dark() : ThemeData.light()).textTheme,
    );
    final colorScheme = isDark ? darkColorScheme : lightColorScheme;

    final textTheme = baseTextTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
      decorationColor: colorScheme.onSurface,
    );

    return ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: textTheme,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        centerTitle: false,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      dividerColor: colorScheme.outline.withValues(alpha: 0.1),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withValues(alpha: 0.1),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey.shade400),
        ),
        padding: EdgeInsets.zero,
        backgroundColor: colorScheme.surface,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // minimumSize: const Size(double.infinity, 50),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // minimumSize: const Size(double.infinity, 50),
        ),
      ),
    );
  }
}
