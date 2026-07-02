import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Primaires
  static Color primary = const Color(0xFF1B2A4A);
  static Color secondary = const Color(0xFFC8102E);
  static Color accent = const Color(0xFFF59E0B);

  // ── Surfaces
  static Color background = const Color(0xFFFFFFFF);
  static Color surfaceWarm = const Color(0xFFFAF7F2);
  static Color surfaceLight = const Color(0xFFF5F5F5);
  static Color surfaceDark = const Color(0xFF0A0A0A);

  // ── Textes
  static Color textPrimary = const Color(0xFF1A1A2E);
  static Color textSecondary = const Color(0xFF6B7280);
  static Color textTertiary = const Color(0xFF9CA3AF);
  static Color textOnDark = const Color(0xFFFFFFFF);

  // ── Bordures & Dividers
  static Color border = const Color(0xFFE5E7EB);
  static Color borderDark = const Color(0xFF374151);

  // ── Sémantiques
  static Color positive = const Color(0xFF10B981);
  static Color negative = const Color(0xFFEF4444);

  // ── Catégories (chips & tags)
  static Color categoryBourse = const Color(0xFF1B2A4A);
  static Color categoryImmobilier = const Color(0xFF059669);
  static Color categoryPlacements = const Color(0xFF7C3AED);
  static Color categoryFiscalite = const Color(0xFFD97706);
  static Color categoryAssurance = const Color(0xFF2563EB);
  static Color categoryRetraite = const Color(0xFFDB2777);
  static Color categoryPatrimoine = const Color(0xFF0891B2);

  // ── Theme Switcher
  static void setLightTheme() {
    primary = const Color(0xFF1B2A4A);
    secondary = const Color(0xFFC8102E);
    accent = const Color(0xFFF59E0B);
    background = const Color(0xFFFFFFFF);
    surfaceWarm = const Color(0xFFFAF7F2);
    surfaceLight = const Color(0xFFF5F5F5);
    surfaceDark = const Color(0xFF0A0A0A);
    textPrimary = const Color(0xFF1A1A2E);
    textSecondary = const Color(0xFF6B7280);
    textTertiary = const Color(0xFF9CA3AF);
    textOnDark = const Color(0xFFFFFFFF);
    border = const Color(0xFFE5E7EB);
    borderDark = const Color(0xFF374151);
    positive = const Color(0xFF10B981);
    negative = const Color(0xFFEF4444);
    categoryBourse = const Color(0xFF1B2A4A);
    categoryImmobilier = const Color(0xFF059669);
    categoryPlacements = const Color(0xFF7C3AED);
    categoryFiscalite = const Color(0xFFD97706);
    categoryAssurance = const Color(0xFF2563EB);
    categoryRetraite = const Color(0xFFDB2777);
    categoryPatrimoine = const Color(0xFF0891B2);
  }

  static void setDarkTheme() {
    primary = const Color(0xFFE2E8F0);
    secondary = const Color(0xFFEF4444);
    accent = const Color(0xFFFBBF24);
    background = const Color(0xFF0F172A);
    surfaceWarm = const Color(0xFF1E293B);
    surfaceLight = const Color(0xFF1E293B);
    surfaceDark = const Color(0xFF020617);
    textPrimary = const Color(0xFFF8FAFC);
    textSecondary = const Color(0xFF94A3B8);
    textTertiary = const Color(0xFF64748B);
    textOnDark = const Color(0xFFFFFFFF);
    border = const Color(0xFF334155);
    borderDark = const Color(0xFF1E293B);
    positive = const Color(0xFF34D399);
    negative = const Color(0xFFF87171);
    categoryBourse = const Color(0xFF3B82F6);
    categoryImmobilier = const Color(0xFF10B981);
    categoryPlacements = const Color(0xFF8B5CF6);
    categoryFiscalite = const Color(0xFFF59E0B);
    categoryAssurance = const Color(0xFF60A5FA);
    categoryRetraite = const Color(0xFFF472B6);
    categoryPatrimoine = const Color(0xFF06B6D4);
  }
}
