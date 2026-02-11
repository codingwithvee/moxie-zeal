import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// **Moxie Zeal Color Palette**
/// Derived from handwritten notes:
/// - Background: #011640 (Deep Navy)
/// - Primary: #0064FF (Electric Blue)
/// - Accent/Gold: #BF8F54 (Warm Gold)
class AppColors {
  // Core Colors
  static const Color background = Color(0xFF011640);
  static const Color surface = Color(0xFF011640); // Matches background per note
  static const Color primary = Color(0xFF0064FF);
  static const Color gold = Color(0xFFBF8F54);

  // Text Colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B0B0); // Light Grey for subtitles

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50); // Green for "Accepted"
  static const Color error = Color(0xFFE53935);   // Red for "Declined"
  static const Color warning = Color(0xFFBF8F54); // Gold for "Stand-in" alerts
}

/// **Moxie Zeal Theme Configuration**
/// Uses strictly Dark Mode with Blue dominance.
class AppTheme {
  static ThemeData get darkTheme {
    // 1. Define the base dark text theme
    final baseTextTheme = ThemeData.dark().textTheme;

    // 2. Create the composite TextTheme (Poppins for Headings, Roboto for Body)
    final TextTheme compositeTextTheme = GoogleFonts.robotoTextTheme(baseTextTheme).copyWith(
      // Overwrite headings with Poppins
      displayLarge: GoogleFonts.poppins(textStyle: baseTextTheme.displayLarge),
      displayMedium: GoogleFonts.poppins(textStyle: baseTextTheme.displayMedium),
      displaySmall: GoogleFonts.poppins(textStyle: baseTextTheme.displaySmall),
      headlineLarge: GoogleFonts.poppins(textStyle: baseTextTheme.headlineLarge),
      headlineMedium: GoogleFonts.poppins(textStyle: baseTextTheme.headlineMedium),
      headlineSmall: GoogleFonts.poppins(textStyle: baseTextTheme.headlineSmall),
      titleLarge: GoogleFonts.poppins(textStyle: baseTextTheme.titleLarge),
      titleMedium: GoogleFonts.poppins(textStyle: baseTextTheme.titleMedium),
      titleSmall: GoogleFonts.poppins(textStyle: baseTextTheme.titleSmall),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      
      // 3. Color Scheme (The Soul of the App)
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.gold,
        onSecondary: AppColors.background,
        tertiary: AppColors.primary, // Using Blue for tertiary as requested
        onTertiary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),

      // 4. Text Theme (Applied composite)
      textTheme: compositeTextTheme.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),

      // 5. AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      // 6. Card Theme (Used for Ritual Slots)
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: AppColors.primary.withAlpha(50), // Subtle blue border
            width: 1,
          ),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      ),

      // 7. Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: GoogleFonts.poppins( // Buttons usually look better with the Heading font
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.gold,
          side: const BorderSide(color: AppColors.gold, width: 2),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: GoogleFonts.poppins(
             fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // 8. Input Decoration (For Forms)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.primary.withAlpha(25), // Very faint blue fill
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.primary.withAlpha(50)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        labelStyle: TextStyle(color: AppColors.textSecondary),
        hintStyle: TextStyle(color: AppColors.textSecondary.withAlpha(150)),
      ),

      // 9. Divider Theme
      dividerTheme: DividerThemeData(
        color: AppColors.primary.withAlpha(30),
        thickness: 1,
        space: 24,
      ),
    );
  }
}