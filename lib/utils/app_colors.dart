import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors (Original names from your theme)
  static const Color primaryOrange = Color(0xFFFF6B35);
  static const Color secondaryBlue = Color(0xFF004E89);
  static const Color accentYellow = Color(0xFFF7B801);
  
  // Alias names (for new screens compatibility)
  static const Color primary = primaryOrange;
  static const Color secondary = secondaryBlue;
  static const Color accent = accentYellow;
  
  // Gray Colors
  static const Color darkGray = Color(0xFF2D3436);
  static const Color lightGray = Color(0xFFF8F9FA);
  static const Color borderGray = Color(0xFFE1E8ED);
  
  // Text Colors (Aliases)
  static const Color textPrimary = darkGray;
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textLight = Color(0xFFB2BEC3);
  
  // Status Colors
  static const Color success = Color(0xFF06D6A0);
  static const Color error = Color(0xFFEF476F);
  static const Color warning = Color(0xFFFFC43D);
  static const Color info = Color(0xFF118AB2);
  
  // Background Colors
  static const Color background = lightGray;
  static const Color surface = Colors.white;
  static const Color divider = borderGray;
}