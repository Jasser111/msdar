import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary (emerald green)
  static const primary = Color(0xFF2E7D32);
  static const primaryLight = Color(0xFF60AD5E);
  static const primaryDark = Color(0xFF1B5E20);

  // Accent (gold)
  static const accent = Color(0xFFFFD700);
  static const accentDark = Color(0xFFE0BD00);

  // Backgrounds (slate dark)
  static const bgDeep = Color(0xFF0A0F1E);
  static const bgDark = Color(0xFF0F172A);   // slate-900
  static const bgCard = Color(0xFF1E293B);   // slate-800
  static const bgMid = Color(0xFF334155);    // slate-700

  // Text
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF94A3B8);  // slate-400
  static const textMuted = Color(0xFF64748B);      // slate-500

  // Role colors
  static const clientBlue = Color(0xFF3B82F6);
  static const clientBlueDark = Color(0xFF2563EB);
  static const entrepriseGreen = Color(0xFF10B981);
  static const entrepriseGreenDark = Color(0xFF059669);
  static const technicienAmber = Color(0xFFF59E0B);
  static const technicienAmberDark = Color(0xFFD97706);

  // Borders
  static const borderSubtle = Color(0x26FFFFFF);   // white/15
  static const borderCard = Color(0x1AFFFFFF);     // white/10
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.bgCard,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        const TextTheme(
          displayLarge: TextStyle(color: AppColors.textPrimary),
          displayMedium: TextStyle(color: AppColors.textPrimary),
          headlineLarge: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800),
          headlineMedium: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
          titleLarge: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
          titleMedium: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(color: AppColors.textSecondary),
          bodyMedium: TextStyle(color: AppColors.textSecondary),
          labelLarge: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0x0DFFFFFF),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderCard),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderCard),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
