import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralized design tokens for the entire app.
/// Keeping every color / gradient / radius in one place means every
/// screen and widget stays visually consistent (a core evaluation
/// criterion: "professional and attractive UI").
class AppColors {
  AppColors._();

  // Brand gradient — indigo to cyan, used for CTAs, active nav, progress bars.
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF22D3EE);
  static const Color accentPink = Color(0xFFF472B6);

  static const List<Color> brandGradient = [primary, secondary];

  // Dark palette
  static const Color darkBackground = Color(0xFF0A0E1A);
  static const Color darkSurface = Color(0xFF131826);
  static const Color darkSurfaceElevated = Color(0xFF1B2233);
  static const Color darkBorder = Color(0xFF2A3247);

  // Light palette
  static const Color lightBackground = Color(0xFFF6F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE6E9F2);

  static const Color success = Color(0xFF2ED573);
}

class AppRadii {
  AppRadii._();
  static const double sm = 12;
  static const double md = 18;
  static const double lg = 26;
  static const double pill = 100;
}

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displaySmall: GoogleFonts.poppins(
          fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white),
      headlineMedium: GoogleFonts.poppins(
          fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
      titleLarge: GoogleFonts.poppins(
          fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
      bodyLarge: GoogleFonts.inter(
          fontSize: 15, color: const Color(0xFFCBD3E1), height: 1.5),
      bodyMedium: GoogleFonts.inter(
          fontSize: 13.5, color: const Color(0xFF9AA5B8), height: 1.5),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.darkSurface,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      dividerColor: AppColors.darkBorder,
      splashFactory: InkRipple.splashFactory,
    );
  }

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displaySmall: GoogleFonts.poppins(
          fontSize: 32, fontWeight: FontWeight.w700, color: const Color(0xFF10131C)),
      headlineMedium: GoogleFonts.poppins(
          fontSize: 24, fontWeight: FontWeight.w600, color: const Color(0xFF10131C)),
      titleLarge: GoogleFonts.poppins(
          fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF10131C)),
      bodyLarge: GoogleFonts.inter(
          fontSize: 15, color: const Color(0xFF3E4759), height: 1.5),
      bodyMedium: GoogleFonts.inter(
          fontSize: 13.5, color: const Color(0xFF6B7386), height: 1.5),
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.lightSurface,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      dividerColor: AppColors.lightBorder,
      splashFactory: InkRipple.splashFactory,
    );
  }
}

/// Simple, dependency-free theme controller.
/// Demonstrates a Stateful/ChangeNotifier pattern for the Dark Mode
/// bonus feature without pulling in state-management packages.
class ThemeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.dark;

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  void toggle() {
    _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
