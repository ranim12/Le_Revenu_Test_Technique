/// Constantes de design partagées.
abstract final class AppConstants {
  // ── Spacing ────────────────────────────────────────────────────────────
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 12;
  static const double spacingLg = 16;
  static const double spacingXl = 20;
  static const double spacingXxl = 24;
  static const double spacingXxxl = 32;

  // ── Padding ────────────────────────────────────────────────────────────
  /// Marge horizontale globale du contenu.
  static const double horizontalPadding = 16;

  // ── Radius ─────────────────────────────────────────────────────────────
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusFull = 100;

  // ── Images ─────────────────────────────────────────────────────────────
  /// Ratio de l'image hero.
  static const double heroAspectRatio = 16 / 9;

  /// Hauteur de la miniature article horizontal.
  static const double thumbnailHeight = 96;

  /// Largeur de la miniature article horizontal.
  static const double thumbnailWidth = 128;

  // ── Animations ─────────────────────────────────────────────────────────
  static const Duration animFast = Duration(milliseconds: 200);
  static const Duration animNormal = Duration(milliseconds: 350);
  static const Duration animSlow = Duration(milliseconds: 600);

  // ── Ticker boursier ────────────────────────────────────────────────────
  static const double tickerHeight = 40;
}
