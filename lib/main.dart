import 'package:filmexplore/colors.dart';
import 'package:filmexplore/views/mainpage_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme =
        GoogleFonts.plusJakartaSansTextTheme(ThemeData.dark().textTheme);

    return MaterialApp(
      title: 'Filmexplore',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: ProjectColors.scaffoldBgColor,
        colorScheme: const ColorScheme.dark(
          background: ProjectColors.scaffoldBgColor,
          surface: ProjectColors.surface,
          primary: ProjectColors.primary,
          secondary: ProjectColors.secondary,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: ProjectColors.textPrimary,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: ProjectColors.surfaceHigh,
          elevation: 0,
          foregroundColor: ProjectColors.textPrimary,
          scrolledUnderElevation: 0,
        ),
        cardTheme: CardThemeData(
          color: ProjectColors.surfaceHigh,
          elevation: 4,
          shadowColor: Colors.black.withOpacity(0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: ProjectColors.border),
          ),
        ),
        textTheme: baseTextTheme.apply(
          bodyColor: ProjectColors.textPrimary,
          displayColor: ProjectColors.textPrimary,
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: ProjectColors.surfaceHigh,
          contentTextStyle: TextStyle(color: ProjectColors.textPrimary),
          behavior: SnackBarBehavior.floating,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: ProjectColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: ProjectColors.surfaceHigh,
          hintStyle: const TextStyle(color: ProjectColors.textSecondary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: ProjectColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: ProjectColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: ProjectColors.primary),
          ),
        ),
      ),
      home: const MainpageView(),
    );
  }
}
