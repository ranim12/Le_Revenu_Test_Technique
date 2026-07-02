import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/models/article.dart';
import '../../shared/widgets/category_tag.dart';

class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0x80000000),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              color: Colors.white,
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmark_outline_rounded),
                color: Colors.white,
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.share_rounded),
                color: Colors.white,
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryTag(
                    name: article.category,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    article.title,
                    style: AppTextStyles.displayMedium,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: AppColors.surfaceLight,
                        child: Text(
                          article.author.isNotEmpty ? article.author[0] : '?',
                          style: AppTextStyles.titleSmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.author,
                            style: AppTextStyles.labelMedium,
                          ),
                          Text(
                            '${article.formattedDate} • ${article.readTimeLabel}',
                            style: AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    article.excerpt,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
                    'Sed non risus. Suspendisse lectus tortor, dignissim sit '
                    'amet, adipiscing nec, ultricies sed, dolor. Cras elementum '
                    'ultrices diam. Maecenas ligula massa, varius a, semper '
                    'congue, euismod non, mi. Proin porttitor, orci nec '
                    'nonummy molestie, enim est eleifend mi, non fermentum '
                    'diam nisl sit amet erat. Duis semper. Duis arcu massa, '
                    'scelerisque vitae, consequat in, pretium a, enim. '
                    'Pellentesque congue.\n\n'
                    'Ut in risus volutpat libero pharetra tempor. Cras '
                    'vestibulum bibendum augue. Praesent egestas leo in pede. '
                    'Praesent blandit odio eu enim. Pellentesque sed dui ut '
                    'augue blandit rutrum. Cras dictum. Pellentesque habitant '
                    'morbi tristique senectus et netus et malesuada fames ac '
                    'turpis egestas. Mauris turpis nunc, blandit et, volutpat '
                    'molestie, porta ut, ligula.',
                    style: AppTextStyles.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
