import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../article/article_details_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/article.dart';
import '../../../shared/widgets/premium_badge.dart';
import 'section_header.dart';

/// Section « Tendances » avec fond noir et style bourse.
///
/// Affiche les articles les plus lus avec un numéro de classement.
class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key, required this.articles});

  final List<Article> articles;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceDark,
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          SectionHeader(
            title: 'Tendances',
            inverted: true,
            onSeeAll: () {},
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Les articles les plus lus cette semaine',
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white38,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(articles.length, (index) {
            return _TrendingItem(
              article: articles[index],
              rank: index + 1,
              isLast: index == articles.length - 1,
            );
          }),
        ],
      ),
    );
  }
}

class _TrendingItem extends StatelessWidget {
  const _TrendingItem({
    required this.article,
    required this.rank,
    required this.isLast,
  });

  final Article article;
  final int rank;
  final bool isLast;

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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : const Border(
                  bottom: BorderSide(color: Colors.white10, width: 0.5),
                ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Numéro de classement ──
            SizedBox(
              width: 36,
              child: Text(
                '$rank',
                style: GoogleFonts.merriweather(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.accent.withValues(alpha: 0.7),
                  height: 1,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // ── Contenu ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.isPremium) ...[
                    const PremiumBadge(),
                    const SizedBox(height: 6),
                  ],
                  Text(
                    article.title,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        article.category.toUpperCase(),
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.accent,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: const BoxDecoration(
                          color: Colors.white24,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        article.readTimeLabel,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white38,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // ── Miniature ──
            const SizedBox(width: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 72,
                height: 72,
                child: Image.network(
                  article.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(color: Colors.white10);
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: Colors.white10);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
