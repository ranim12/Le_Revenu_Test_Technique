import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// En-tête de section réutilisable avec carré rouge iconique Le Revenu.
///
/// Affiche un titre serif bold et un bouton "Voir tout".
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
    this.inverted = false,
  });

  /// Titre de la section.
  final String title;

  /// Callback "Voir tout". Si `null`, le bouton n'est pas affiché.
  final VoidCallback? onSeeAll;

  /// Si `true`, affiche en mode clair sur fond sombre.
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // ── Carré iconique ──
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: inverted ? AppColors.accent : AppColors.secondary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          // ── Titre ──
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.merriweather(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: inverted ? AppColors.accent : AppColors.primary,
              ),
            ),
          ),
          // ── Voir tout ──
          if (onSeeAll != null)
            GestureDetector(
              onTap: onSeeAll,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Voir tout',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: inverted ? Colors.white60 : AppColors.secondary,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: inverted ? Colors.white60 : AppColors.secondary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
