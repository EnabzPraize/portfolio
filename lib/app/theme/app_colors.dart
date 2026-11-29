import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette
  static const Color primary = Color(0xFF12355B); // Deep Navy
  static const Color primaryLight = Color(0xFF1D4A7A);
  static const Color primaryDark = Color(0xFF0A1F36);

  // Secondary Palette
  static const Color secondary = Color(0xFF0F9D8A); // Teal
  static const Color secondaryLight = Color(0xFF13C2AA);
  static const Color secondaryDark = Color(0xFF0A6F62);

  // Accent
  static const Color accent = Color(0xFFF59E0B); // Warm Orange
  static const Color accentLight = Color(0xFFFDE68A);

  // Background & Surface (Light)
  static const Color background = Color(0xFFF8FAFC); // Off-White
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceVariant = Color(0xFFF1F5F9);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkSurfaceVariant = Color(0xFF334155);
  static const Color darkBorder = Color(0xFF334155);

  // Typography & Text
  static const Color textPrimary = Color(0xFF172033); // Dark Navy
  static const Color textSecondary = Color(0xFF64748B); // Slate
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textLight = Color(0xFFFFFFFF);

  // Borders & Dividers
  static const Color border = Color(0xFFE2E8F0); // Light Slate
  static const Color divider = Color(0xFFEEF2F6);

  // Status & Feedback
  static const Color success = Color(0xFF16A34A); // Green
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color error = Color(0xFFDC2626); // Red
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color info = Color(0xFF0284C7);
  static const Color infoLight = Color(0xFFE0F2FE);

  // Seat Status Colors
  static const Color seatAvailable = Color(0xFFE2E8F0);
  static const Color seatAvailableBorder = Color(0xFF94A3B8);
  static const Color seatSelected = Color(0xFF0F9D8A);
  static const Color seatOccupied = Color(0xFF334155);
  static const Color seatDriver = Color(0xFFCBD5E1);

  // Shadows
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: const Color(0xFF12355B).withValues(alpha: 0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];
}
