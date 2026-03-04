import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Sistema de diseño Minimalista 2026
class AppColors {
  // Paleta principal
  static const Color primary = Color(0xFF667eea);
  static const Color primaryDark = Color(0xFF5a67d8);
  static const Color secondary = Color(0xFFf093fb);

  // Neutros
  static const Color gray900 = Color(0xFF111827);
  static const Color gray800 = Color(0xFF1f2937);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray600 = Color(0xFF4b5563);
  static const Color gray500 = Color(0xFF6b7280);
  static const Color gray400 = Color(0xFF9ca3af);
  static const Color gray300 = Color(0xFFd1d5db);
  static const Color gray200 = Color(0xFFe5e7eb);
  static const Color gray100 = Color(0xFFf3f4f6);
  static const Color gray50  = Color(0xFFf9fafb);
  static const Color white   = Color(0xFFffffff);

  // Semánticos
  static const Color success     = Color(0xFF059669);
  static const Color successBg   = Color(0xFFd1fae5);
  static const Color warning     = Color(0xFFd97706);
  static const Color warningBg   = Color(0xFFfef3c7);
  static const Color danger      = Color(0xFFdc2626);
  static const Color dangerBg    = Color(0xFFfee2e2);
  static const Color info        = Color(0xFF3b82f6);
  static const Color infoBg      = Color(0xFFdbeafe);

  // Gradientes populares
  static const Gradient purpleBlue = LinearGradient(
    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
  );
  static const Gradient pinkPurple = LinearGradient(
    colors: [Color(0xFFf093fb), Color(0xFFf5576c)],
  );
  static const Gradient greenTeal = LinearGradient(
    colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
  );
  static const Gradient orangeRed = LinearGradient(
    colors: [Color(0xFFfa709a), Color(0xFFfee140)],
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.gray50,
      ),
      scaffoldBackgroundColor: AppColors.gray50,
      textTheme: GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.gray900,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.gray900,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.gray800,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.gray800,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.gray800,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.gray700,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.gray700,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.gray600,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.gray500,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.gray700,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.gray200),
        ),
        color: AppColors.white,
        margin: const EdgeInsets.all(0),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.gray300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.gray300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: AppColors.gray200,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.gray900,
        ),
        iconTheme: const IconThemeData(color: AppColors.gray700),
      ),
    );
  }
}
