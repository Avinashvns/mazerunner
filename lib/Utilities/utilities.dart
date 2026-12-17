import 'package:flutter/material.dart';

/// Shared brand palette and formatting helpers used across all screens.
class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFFFF5A3D);
  static const Color surfaceDark = Color(0xFF0F172A);
  static const Color cardDark = Color(0xFF1E293B);
  static const Color gold = Color(0xFFFBBF24);

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF17153B), Color(0xFF2E236C), Color(0xFF0F172A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF6B4A), Color(0xFFEF4444)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient desiGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEA580C)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

/// Formats seconds into compact MM:SS clock notation.
String formatElapsedSeconds(int totalSeconds) {
  final int safe = totalSeconds < 0 ? 0 : totalSeconds;
  final String minutes = (safe ~/ 60).toString().padLeft(2, '0');
  final String seconds = (safe % 60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}
