import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Modern color palette
const Color neonPurple = Color(0xFF9B5CFE);
const Color neonCyan = Color(0xFF7AF0FF);
const Color neonPink = Color(0xFFFF6B9D);
const Color darkBgStart = Color(0xFF0A0A0F);
const Color darkBgEnd = Color(0xFF1A1A2E);

// Enhanced gradient backgrounds
final darkBg = LinearGradient(
  colors: [darkBgStart, darkBgEnd, Color(0xFF16213E)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  stops: [0.0, 0.5, 1.0],
);

final accentGradient = LinearGradient(
  colors: [neonCyan, neonPurple, neonPink],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  stops: [0.0, 0.5, 1.0],
);

final neonBorder = BoxShadow(
  color: neonPurple.withOpacity(0.3),
  blurRadius: 24,
  spreadRadius: 1,
  offset: Offset(0, 8),
);

ThemeData appTheme() => ThemeData(
      brightness: Brightness.dark,
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      scaffoldBackgroundColor: darkBgStart,
      primaryColor: neonPurple,
      colorScheme: ColorScheme.dark(
        primary: neonCyan,
        secondary: neonPurple,
        surface: Colors.white.withOpacity(0.1),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonPurple.withOpacity(0.2),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );

// Enhanced text styles
final TextStyle highlightedTitleStyle = TextStyle(
  color: neonCyan,
  fontSize: 32,
  fontWeight: FontWeight.w900,
  letterSpacing: -0.5,
  shadows: [
    Shadow(
      color: neonCyan.withOpacity(0.5),
      blurRadius: 20,
      offset: Offset(0, 8),
    ),
    Shadow(
      color: neonPurple.withOpacity(0.3),
      blurRadius: 30,
      offset: Offset(0, 12),
    ),
  ],
);

final TextStyle mutedSubtitleStyle = TextStyle(
  color: Colors.white.withOpacity(0.8),
  fontSize: 16,
  fontWeight: FontWeight.w400,
  letterSpacing: 0.3,
);

final TextStyle sectionTitleStyle = TextStyle(
  color: neonCyan,
  fontSize: 28,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.3,
  shadows: [
    Shadow(
      color: neonCyan.withOpacity(0.4),
      blurRadius: 15,
    ),
  ],
);
