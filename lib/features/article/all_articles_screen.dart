import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/fake/fake_data.dart';
import '../../data/models/article.dart';
import '../../data/models/category.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/search_bar_widget.dart';
import '../home/widgets/article_card.dart';
import '../home/widgets/category_chips.dart';

class AllArticlesScreen extends StatefulWidget {
  const AllArticlesScreen({
    super.key,
    required this.title,
    required this.articles,
  });

  final String title;
  final List<Article> articles;

  @override
  State<AllArticlesScreen> createState() => _AllArticlesScreenState();
}

class _AllArticlesScreenState extends State<AllArticlesScreen> {
  Category? _selectedCategory;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredArticles = widget.articles.where((a) {
      final matchesCategory =
          _selectedCategory == null || a.category == _selectedCategory!.name;
      final matchesSearch =
          _searchQuery.isEmpty ||
          a.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          a.excerpt.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.title, style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SearchBarWidget(
              hintText: 'Rechercher un article...',
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 8),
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

          Expanded(
            child: filteredArticles.isEmpty
                ? const EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'Aucun résultat',
                    subtitle:
                        'Aucun article ne correspond à votre recherche ou à vos filtres.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: filteredArticles.length,
                    separatorBuilder: (context, index) =>
                        const Divider(indent: 16, endIndent: 16, height: 1),
                    itemBuilder: (context, index) {
                      return ArticleCard(article: filteredArticles[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
