import 'package:flutter/material.dart';
import '../../article/article_details_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/fake/fake_data.dart';
import '../../../data/models/article.dart';
import '../../../shared/widgets/category_tag.dart';
import '../../../shared/widgets/premium_badge.dart';

/// Carte article horizontale avec miniature à gauche et contenu à droite.
///
/// Réutilisable pour les listes d'articles de toutes les sections.
class ArticleCard extends StatelessWidget {
  const ArticleCard({super.key, required this.article});

  final Article article;

  Color _categoryColor(String categoryName) {
    final match = FakeData.categories.where((c) => c.name == categoryName);
    return match.isNotEmpty ? match.first.color : AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ArticleDetailsScreen(article: article),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Miniature ──
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  SizedBox(
                    width: 120,
                    height: 90,
                    child: Image.network(
                      article.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(color: AppColors.surfaceLight);
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.surfaceLight,
                          child: Icon(
                            Icons.image_outlined,
                            color: AppColors.textTertiary,
                          ),
                        );
                      },
                    ),
                  ),
                  if (article.isPremium)
                    const Positioned(top: 4, left: 4, child: PremiumBadge()),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // ── Contenu ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryTag(
                    name: article.category,
                    color: _categoryColor(article.category),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    article.title,
                    style: AppTextStyles.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          article.author,
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        article.readTimeLabel,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
