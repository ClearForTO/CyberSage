import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF00FFFF);
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color success = Color(0xFF00FF88);
  static const Color warning = Color(0xFFFFAA00);
  static const Color danger = Color(0xFFFF4444);
  
  static const Color backgroundDark = Color(0xFF0F0F23);
  static const Color backgroundMid = Color(0xFF1A1A3E);
  static const Color backgroundLight = Color(0xFF4C1D95);
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundDark, backgroundMid, backgroundLight],
  );
}

class AppStrings {
  static const String appName = 'CyberSage';
  static const String tagline = 'Your Digital Safety Guardian';
  static const String teamCredits = 'Project by Team GIIS Ahmedabad\nBy: Shlok Joshi, Arav Jain and Vedansh Gupta';
}