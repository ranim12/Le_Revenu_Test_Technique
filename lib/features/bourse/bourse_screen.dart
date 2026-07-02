import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/fake/fake_data.dart';
import '../../shared/widgets/empty_state.dart';
import '../article/all_articles_screen.dart';
import '../home/widgets/article_card.dart';
import '../home/widgets/section_header.dart';

class BourseScreen extends StatelessWidget {
  const BourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // On récupère tous les articles de la rubrique "Bourse" pour les actualités
    final bourseArticles = FakeData.articles
        .where((a) => a.category == 'Bourse')
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Bourse', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Indices en direct',
              onSeeAll: () {},
            ),
          ),
          // ── Grille des indices boursiers ──
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.5, // Changed from 1.8 to prevent overflow
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final marketIndex = FakeData.marketIndices[index];
                  final isPositive = marketIndex.change >= 0;
                  final color =
                      isPositive ? AppColors.positive : AppColors.negative;

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border, width: 0.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          marketIndex.name,
                          style: AppTextStyles.labelLarge.copyWith(
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          marketIndex.value.toStringAsFixed(2),
                          style: AppTextStyles.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              isPositive
                                  ? Icons.arrow_drop_up_rounded
                                  : Icons.arrow_drop_down_rounded,
                              color: color,
                              size: 20,
                            ),
                            Text(
                              '${isPositive ? '+' : ''}${marketIndex.changePercent.toStringAsFixed(2)} %',
                              style: AppTextStyles.labelMedium.copyWith(
                                color: color,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                childCount: FakeData.marketIndices.length,
              ),
            ),
          ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          
          // ── Section des actualités de la Bourse ──
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Actualités des marchés',
              onSeeAll: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AllArticlesScreen(
                      title: 'Marchés Financiers',
                      articles: bourseArticles,
                    ),
                  ),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          
          // ── Liste des articles filtrés ──
          if (bourseArticles.isEmpty)
            const SliverToBoxAdapter(
              child: EmptyState(
                icon: Icons.candlestick_chart_rounded,
                title: 'Aucune actualité',
                subtitle: 'Pas d\'articles de Bourse pour le moment.',
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final article = bourseArticles[index];
                  return Column(
                    children: [
                      ArticleCard(article: article),
                      if (index < bourseArticles.length - 1)
                        const Divider(
                          indent: 16,
                          endIndent: 16,
                          height: 1,
                        ),
                    ],
                  );
                },
                childCount: bourseArticles.length,
              ),
            ),
            
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
