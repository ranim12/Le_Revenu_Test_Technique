import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/fake/fake_data.dart';
import '../../data/models/category.dart';
import '../../data/models/article.dart';
import '../article/article_details_screen.dart';
import '../article/all_articles_screen.dart';
import '../../shared/widgets/empty_state.dart';

import 'widgets/article_card.dart';
import 'widgets/article_list_tile.dart';
import 'widgets/breaking_news_banner.dart';
import 'widgets/category_chips.dart';
import 'widgets/featured_article.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/market_ticker.dart';
import 'widgets/newsletter_section.dart';
import 'widgets/section_header.dart';
import 'widgets/top_articles_section.dart';
import 'widgets/trending_section.dart';

/// Écran d'accueil de l'application Le Revenu.
///
/// Assemble toutes les sections dans un [CustomScrollView] pour
/// un défilement fluide et performant (slivers).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final filteredArticles = _selectedCategory == null
        ? FakeData.articles
        : FakeData.articles
              .where((a) => a.category == _selectedCategory!.name)
              .toList();

    final immoArticles = FakeData.articles
        .where((a) => a.category == 'Immobilier' || a.category == 'Placements')
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const HomeAppBar(),
      body: Column(
        children: [
          MarketTicker(indices: FakeData.marketIndices),
          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: BreakingNewsBanner(articles: FakeData.breakingNews),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                SliverToBoxAdapter(
                  child: FeaturedArticle(article: FakeData.featuredArticle),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final article = FakeData.secondaryHeadlines[index];
                    return Column(
                      children: [
                        ArticleListTile(article: article),
                        if (index < FakeData.secondaryHeadlines.length - 1)
                          const Divider(indent: 16, endIndent: 16, height: 0.5),
                      ],
                    );
                  }, childCount: FakeData.secondaryHeadlines.length),
                ),

                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(indent: 16, endIndent: 16, height: 0.5),
                  ),
                ),

                SliverToBoxAdapter(
                  child: TopArticlesSection(
                    articles: FakeData.trendingArticles,
                  ),
                ),
                const SliverToBoxAdapter(child: NewsletterSection()),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                SliverToBoxAdapter(
                  child: CategoryChips(
                    categories: FakeData.categories,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (category) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: 'Derniers articles',
                    onSeeAll: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AllArticlesScreen(
                            title: 'Derniers articles',
                            articles: filteredArticles,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 8)),

                if (filteredArticles.isEmpty)
                  const SliverToBoxAdapter(
                    child: EmptyState(
                      icon: Icons.article_outlined,
                      title: 'Aucun article',
                      subtitle:
                          'Il n\'y a pas encore d\'article dans cette rubrique pour le moment.',
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final article = filteredArticles[index];
                      return Column(
                        children: [
                          ArticleCard(article: article),
                          if (index < filteredArticles.length - 1)
                            const Divider(
                              indent: 16,
                              endIndent: 16,
                              height: 0.5,
                            ),
                        ],
                      );
                    }, childCount: filteredArticles.length),
                  ),

                const SliverToBoxAdapter(child: SizedBox(height: 24)),

                SliverToBoxAdapter(
                  child: TrendingSection(articles: FakeData.trendingArticles),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: 'Immobilier',
                    onSeeAll: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AllArticlesScreen(
                            title: 'Immobilier',
                            articles: immoArticles,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 8)),

                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 220,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: 3,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final article =
                            immoArticles[index % immoArticles.length];
                        return _HorizontalArticleCard(article: article);
                      },
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    alignment: Alignment.center,
                    child: Text(
                      '© Le Revenu 2026 — Tous droits réservés',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalArticleCard extends StatelessWidget {
  const _HorizontalArticleCard({required this.article});

  final Article article;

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
        width: 200,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image ──
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: SizedBox(
                height: 120,
                width: double.infinity,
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
            ),
            // ── Contenu ──
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.category.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.categoryImmobilier,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    article.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                      height: 1.3,
                    ),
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
