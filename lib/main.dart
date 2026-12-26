import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TokyoBoxApp());
}

class TokyoBoxApp extends StatelessWidget {
  const TokyoBoxApp({super.key});

  static const Color accentColor = Color(0xFFE85D2A);
  static const Color bgColor = Color(0xFFF7F5F2);
  static const Color textPrimary = Color(0xFF1D1D1F);

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bgColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentColor,
        primary: accentColor,
        surface: Colors.white,
      ),
    );

    return MaterialApp(
      title: 'Токио Бокс',
      debugShowCheckedModeBanner: false,
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.interTextTheme(baseTheme.textTheme).apply(
          bodyColor: textPrimary,
          displayColor: textPrimary,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
