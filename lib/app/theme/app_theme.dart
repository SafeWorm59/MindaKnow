import 'package:flutter/material.dart';

class AppTheme {
  // Color palette
  static const Color primary = Color(0xFF6B1C3A); // Maroon
  static const Color primaryLight = Color(0xFF8B2E52);
  static const Color primaryDark = Color(0xFF4A1128);
  static const Color background = Color(0xFFF0E6DB); // Tan
  static const Color cardBackground = Color(0xFFFBF9F6);
  static const Color foreground = Color(0xFF261410);

  // Moro palette
  static const Color jalapeno = Color(0xFF018575); // Green
  static const Color jalapenoLight = Color(0xFFFAF5ED); // Light foreground
  static const Color gold = Color(0xFFE7B52F);
  static const Color cerulean = Color(0xFF3B7FB5);

  // Lumad palette
  static const Color lumadBright = Color(0xFFEE0505);
  static const Color lumadBlack = Color(0xFF1A140D);
  static const Color lumadYellow = Color(0xFFF5D042);


  // Neutral
  static const Color border = Color(0xFFD4C4B0);
  static const Color muted = Color(0xFFE0D7CC);
  static const Color mutedForeground = Color(0xFF665544);
  static const Color errorColor = Color(0xFFC91C3A);

  static ThemeData get lightTheme {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      cardColor: cardBackground,
      fontFamily: 'Roboto',
    );

    return baseTheme.copyWith(
      // Text theme
      textTheme: baseTheme.textTheme.copyWith(
        displayLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: foreground,
        ),
        displayMedium: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: foreground,
        ),
        displaySmall: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: foreground,
        ),
        headlineLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: foreground,
        ),
        headlineMedium: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
        headlineSmall: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
        titleLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
bodyLarge: TextStyle(
           fontFamily: 'Roboto',
           fontSize: 16,
           fontWeight: FontWeight.w600,
           color: foreground,
           fontFeatures: const [FontFeature.tabularFigures()],
         ),
         bodyMedium: TextStyle(
           fontFamily: 'Roboto',
           fontSize: 14,
           fontWeight: FontWeight.w500,
           color: foreground,
           fontFeatures: const [FontFeature.tabularFigures()],
         ),
         bodySmall: TextStyle(
           fontFamily: 'Roboto',
           fontSize: 12,
           fontWeight: FontWeight.w500,
           color: mutedForeground,
           fontFeatures: const [FontFeature.tabularFigures()],
         ),
labelLarge: TextStyle(
           fontFamily: 'Roboto',
           fontSize: 12,
           fontWeight: FontWeight.w700,
           color: foreground,
           fontFeatures: const [FontFeature.tabularFigures()],
         ),
         labelSmall: TextStyle(
           fontFamily: 'Roboto',
           fontSize: 10,
           fontWeight: FontWeight.w800,
           color: mutedForeground,
           letterSpacing: 0.5,
           fontFeatures: const [FontFeature.tabularFigures()],
         ),
      ),
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardBackground,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        hintStyle: const TextStyle(
          fontFamily: 'Roboto',
          color: mutedForeground,
          fontWeight: FontWeight.w600,
        ),
      ),
      // Button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Roboto',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      // Card theme
      cardTheme: CardThemeData(
        color: cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: border, width: 2),
        ),
      ),
    );
  }

  // Shadow styles
  static BoxShadow get tribalShadow => BoxShadow(
    color: const Color(0xFF4A1128).withValues(alpha: 0.35),
    blurRadius: 28,
    offset: const Offset(0, 12),
    spreadRadius: -10,
  );

  static BoxShadow get softShadow => BoxShadow(
    color: const Color(0xFF4A1128).withValues(alpha: 0.18),
    blurRadius: 14,
    offset: const Offset(0, 4),
    spreadRadius: -4,
  );

  static BoxShadow get cardShadow => BoxShadow(
    color: const Color(0xFF554D3A).withValues(alpha: 0.15),
    blurRadius: 10,
    offset: const Offset(0, 2),
    spreadRadius: -2,
  );

  // Gradient styles
  static Gradient get maroonGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4A1128), Color(0xFF8B2E52)],
  );

  static Gradient get jalapenovGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1B5630), Color(0xFF2E8B52)],
  );

  static Gradient get lumadGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8B2E52), Color(0xFFB22222)],
  );

  static Gradient get goldGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE5B847), Color(0xFFD4A654)],
  );

  static Gradient get tanGradient => const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF2EDEA), Color(0xFFC8B8A0)],
  );

  // Animations
  static const Duration transitionSmooth = Duration(milliseconds: 300);
  static const Curve transitionCurve = Curves.easeInOut;
}
