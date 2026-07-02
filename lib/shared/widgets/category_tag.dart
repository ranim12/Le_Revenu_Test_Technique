import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';

/// Tag de catégorie avec pastille colorée.
///
/// Utilisé dans les cartes d'articles et les en-têtes de section.
class CategoryTag extends StatelessWidget {
  const CategoryTag({
    super.key,
    required this.name,
    required this.color,
    this.inverted = false,
  });

  /// Nom de la catégorie.
  final String name;

  /// Couleur de la pastille et du texte.
  final Color color;

  /// Si `true`, affiche en mode clair sur fond sombre.
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: inverted ? Colors.white : color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          name.toUpperCase(),
          style: AppTextStyles.labelSmall.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: inverted ? Colors.white70 : color,
          ),
        ),
      ],
    );
  }
}
