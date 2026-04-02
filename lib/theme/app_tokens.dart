import 'package:flutter/material.dart';

/// Design tokens for the app.
///
/// We keep these as simple constants so UI stays consistent across screens.
class AppTokens {
  // Colors (mono dark + single accent)
  static const Color bg = Color(0xFF0B0D12);
  static const Color surface = Color(0xFF111522);
  static const Color surface2 = Color(0xFF0E1320);

  /// Single accent color for the whole app (mono_accent).
  /// Chosen to read well on dark surfaces without looking neon.
  static const Color accent = Color(0xFF4CC9F0); // cool cyan-blue

  // Layout
  static const double rCard = 20;
  static const double rControl = 14;
  static const double rPill = 999;

  static const double s8 = 8;
  static const double s6 = 6;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s18 = 18;
  static const double s24 = 24;

  static const EdgeInsets pagePadding =
      EdgeInsets.symmetric(horizontal: s16, vertical: s14);

  // Opacities
  static const double oBorder = 0.08;
  static const double oMutedText = 0.72;
  static const double oSubtleIcon = 0.55;
}

