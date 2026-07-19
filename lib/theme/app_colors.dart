import 'package:flutter/material.dart';

/// EngineeringOS design-spec color palette.
///
/// All widgets must reference these constants — never hard-code hex values.
class AppColors {
  AppColors._();

  // ── Brand ─────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF00D4FF); // Cyan
  static const Color secondary = Color(0xFF7C4DFF); // Purple

  // ── Backgrounds ───────────────────────────────────────────────────────────
  static const Color background = Color(0xFF070B14);
  static const Color surface = Color(0xFF101A2A);
  static const Color surfaceSecondary = Color(0xFF111D30);
  static const Color surfaceDeep = Color(0xFF080D18);

  // ── Borders ───────────────────────────────────────────────────────────────
  static const Color border = Color(0xFF1E3C5B);
  static const Color borderSubtle = Color(0xFF16324A);

  // ── Status ────────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFFB020);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // ── Text ──────────────────────────────────────────────────────────────────
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0BEC5); // white70 approx
  static const Color textMuted = Color(0xFF607080); // white38 approx

  // ── Accent gradients ──────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00D4FF), Color(0xFF2563EB)],
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF7C4DFF), Color(0xFF5325C4)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF101A2B), Color(0xFF0B1422)],
  );

  // ── Tool colours (dashboard quick-tool cards) ─────────────────────────────
  static const Color toolAI = Color(0xFF00D4FF);
  static const Color toolCalc = Color(0xFF3B82F6);
  static const Color toolFormula = Color(0xFFFFB020);
  static const Color toolSim = Color(0xFF8B5CF6);
  static const Color toolComponents = Color(0xFF22C55E);
  static const Color toolProjects = Color(0xFFFFC928);

  // ── Light-theme surfaces (for optional light theme) ───────────────────────
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color(0xFF0F172A);
  static const Color lightBorder = Color(0xFFE2E8F0);
}