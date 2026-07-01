// App-wide theme definitions.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

final ThemeData appTheme = appLightTheme;

final ColorScheme appLightColorScheme = ColorScheme.fromSeed(
  seedColor: AppColors.primary,
  brightness: Brightness.light,
  primary: AppColors.primary,
  secondary: AppColors.secondary,
  background: AppColors.background,
  surface: AppColors.surface,
  error: AppColors.error,
);

final ColorScheme appDarkColorScheme = ColorScheme.fromSeed(
  seedColor: AppColors.primary,
  brightness: Brightness.dark,
  primary: AppColors.primary,
  secondary: AppColors.secondary,
  background: const Color(0xFF101318),
  surface: const Color(0xFF14151C),
  error: AppColors.error,
);

final ThemeData appLightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: appLightColorScheme,
  scaffoldBackgroundColor: AppColors.background,
  appBarTheme: AppBarTheme(
    backgroundColor: appLightColorScheme.surface,
    foregroundColor: appLightColorScheme.onSurface,
    elevation: 0,
    centerTitle: true,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: appLightColorScheme.surface,
    selectedItemColor: appLightColorScheme.primary,
    unselectedItemColor: appLightColorScheme.onSurface.withOpacity(0.7),
    type: BottomNavigationBarType.fixed,
  ),
  cardTheme: CardThemeData(
    color: AppColors.surface,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.primary),
    ),
  ),
  textTheme: GoogleFonts.interTextTheme(
    ThemeData.light().textTheme,
  ).copyWith(
    displayLarge: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    displayMedium: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    titleLarge: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    bodyLarge: const TextStyle(fontSize: 16, height: 1.5),
  ),
);

final ThemeData appDarkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: appDarkColorScheme,
  scaffoldBackgroundColor: appDarkColorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: appDarkColorScheme.surface,
    foregroundColor: appDarkColorScheme.onSurface,
    elevation: 0,
    centerTitle: true,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: appDarkColorScheme.surface,
    selectedItemColor: appDarkColorScheme.primary,
    unselectedItemColor: appDarkColorScheme.onSurface.withOpacity(0.7),
    type: BottomNavigationBarType.fixed,
  ),
  cardTheme: CardThemeData(
    color: appDarkColorScheme.surface,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: appDarkColorScheme.primary,
      foregroundColor: appDarkColorScheme.onPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: appDarkColorScheme.surface,
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: appDarkColorScheme.onSurface.withOpacity(0.2)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: appDarkColorScheme.onSurface.withOpacity(0.2)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: appDarkColorScheme.primary),
    ),
  ),
  textTheme: GoogleFonts.interTextTheme(
    ThemeData.dark().textTheme,
  ).copyWith(
    displayLarge: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    displayMedium: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    titleLarge: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    bodyLarge: const TextStyle(fontSize: 16, height: 1.5),
  ),
);
