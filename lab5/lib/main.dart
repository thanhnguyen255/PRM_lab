import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CineVaultApp());
}

/// Root widget of the CineVault Movie App.
class CineVaultApp extends StatelessWidget {
  const CineVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CineVault',
      debugShowCheckedModeBanner: false,

      // Dark cinematic theme
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF11111B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF89B4FA),
          brightness: Brightness.dark,
          surface: const Color(0xFF1E1E2E),
        ),
        // Use Outfit-style typography through Google Fonts fallback
        fontFamily: 'Roboto',
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF181825),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xFF89B4FA).withValues(alpha: 0.15),
          labelStyle: const TextStyle(color: Color(0xFF89B4FA)),
          side: BorderSide(
              color: const Color(0xFF89B4FA).withValues(alpha: 0.3)),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: const Color(0xFF313244),
          contentTextStyle: const TextStyle(color: Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          behavior: SnackBarBehavior.floating,
        ),
      ),

      // Home screen is the starting point
      home: const HomeScreen(),
    );
  }
}
