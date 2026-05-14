import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Surfaces — warm off-white
  static const bg0 = Color(0xFFF7F6F1);
  static const bg1 = Color(0xFFFFFFFF);
  static const bg2 = Color(0xFFFAFAF6);
  static const bg3 = Color(0xFFEFEEE8);
  static const bg4 = Color(0xFF1A1A1A); // dramatic dark (workout flow)

  // Borders
  static const borderSubtle  = Color(0x0F000000); // rgba(0,0,0,0.06)
  static const borderDefault = Color(0x1A000000); // rgba(0,0,0,0.10)
  static const borderStrong  = Color(0x2E000000); // rgba(0,0,0,0.18)

  // Text
  static const textPrimary    = Color(0xFF0A0A0A);
  static const textSecondary  = Color(0xFF4D4D4D);
  static const textTertiary   = Color(0xFF8A8A85);
  static const textQuaternary = Color(0xFFBBBBB5);
  static const textInverse    = Color(0xFFFFFFFF);

  // Accent — vivid lime
  static const accent       = Color(0xFFA3E635);
  static const accentDark   = Color(0xFF84CC16);
  static const accentSoft   = Color(0x2EA3E635); // rgba(163,230,53,0.18)
  static const accentBorder = Color(0x8CA3E635); // rgba(163,230,53,0.55)
  static const accentText   = Color(0xFF4D7C0F);

  // Semantic
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger  = Color(0xFFEF4444);
  static const info    = Color(0xFF3B82F6);
}

class AppTheme {
  static ThemeData pt() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg0,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.textPrimary,
        secondary: AppColors.accent,
        surface: AppColors.bg1,
        onPrimary: AppColors.textInverse,
        onSurface: AppColors.textPrimary,
        error: AppColors.danger,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bg1,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textPrimary, width: 1.5),
        ),
        hintStyle: const TextStyle(color: AppColors.textTertiary, fontSize: 15),
        labelStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.textPrimary,
          foregroundColor: AppColors.textInverse,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: -0.1),
          elevation: 0,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.bg1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borderSubtle),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderSubtle,
        space: 0,
        thickness: 1,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg0,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.bg1,
        selectedItemColor: AppColors.textPrimary,
        unselectedItemColor: AppColors.textTertiary,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
